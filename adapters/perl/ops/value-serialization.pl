use strict;
use warnings;
use Date::Manip::Base;
use Date::Manip::Date;
use Date::Manip::Delta;

my @profile = (
    defaults => 1, forcedate => '2040-02-28-10:20:30,Etc/UTC', language => 'English',
    encoding => 'ASCII', dateformat => 'US', printable => 0, firstday => 1,
    workweekbeg => 1, workweekend => 5, workdaybeg => '09:00', workdayend => '17:00',
);

sub service {
    my ($request) = @_;
    my $base = Date::Manip::Base->new;
    # The calendar service has no time zone module, so it cannot take a fixed clock.
    my @settings = @profile;
    for (my $i = 0; $i < @settings; $i += 2) {
        next unless $settings[$i] eq 'forcedate';
        splice @settings, $i, 2;
        last;
    }
    $base->config(@settings, map { @$_ } @{ $request->{settings} || [] });
    return $base;
}

# Arguments of one split or join call, as the caller would write them.
sub arguments {
    my ($request) = @_;
    my @args = ($request->{kind}, $request->{input});
    if (exists $request->{legacy_flag}) {
        push @args, $request->{legacy_flag};
    } elsif (exists $request->{options}) {
        push @args, { %{ $request->{options} } };
    }
    return @args;
}

sub serialize {
    my ($method, $request) = @_;
    my $base = service($request);
    return plain(scalar $base->$method(arguments($request)));
}

# A false Perl value is empty text, not a JSON boolean.
sub plain {
    my ($value) = @_;
    return defined $value && !ref $value && $value eq '' ? '' : $value;
}

# Carrier details of one call in one calling context (Perl binding only).
sub binding {
    my ($method, $request) = @_;
    my $base = service($request);
    my @args = arguments($request);
    if (($request->{context} || 'scalar') eq 'list') {
        my @list = map { plain($_) } $base->$method(@args);
        return { list => \@list, error => $base->err };
    }
    my $value = plain(scalar $base->$method(@args));
    return { carrier => !defined $value ? 'undefined' : ref($value) || 'text',
             value => $value, error => $base->err };
}

sub read_value {
    my ($obj, @selector) = @_;
    my $text = $obj->value(@selector);
    my @fields = $obj->value(@selector);
    return (text => $text, fields => \@fields, error => $obj->err);
}

return {
    'value.split-fields' => sub { return serialize('split', $_[0]) },
    'value.join-fields' => sub { return serialize('join', $_[0]) },
    'value.split-binding' => sub { return binding('split', $_[0]) },
    'value.join-binding' => sub { return binding('join', $_[0]) },

    # Parse one date or duration and read it back through the value reader.
    'value.read' => sub {
        my ($request) = @_;
        my $obj = $request->{kind} eq 'duration' ? Date::Manip::Delta->new : Date::Manip::Date->new;
        $obj->config(@profile, map { @$_ } @{ $request->{settings} || [] });
        my $status = defined $request->{text} ? $obj->parse($request->{text}) : undef;
        my @selector = exists $request->{selector} ? ($request->{selector}) : ();
        my $input = $obj->input;
        my %read = read_value($obj, @selector);
        return { %read, status => $status, input => $input };
    },
};
