use strict;
use warnings;
use Date::Manip::Date;
use Date::Manip::Delta;
use Date::Manip::Recur;

# Runs one action list on named values. Portable names map to public methods here.
my %class = (date => 'Date::Manip::Date', duration => 'Date::Manip::Delta',
             recurrence => 'Date::Manip::Recur');
my %kind = reverse %class;
my %shortcut = (date => 'new_date', duration => 'new_delta', recurrence => 'new_recur');

sub profile {
    return (defaults => 1, forcedate => '2040-02-28-10:20:30,Etc/UTC', language => 'English',
            encoding => 'ASCII', dateformat => 'non-US', printable => 0);
}

sub create {
    my ($values, $a) = @_;
    my @text = exists $a->{text} ? ($a->{text}) : ();
    my @settings = $a->{settings} ? ([ map { @$_ } @{ $a->{settings} } ]) : ();
    my $from = defined $a->{from} ? $values->{ $a->{from} } : undef;
    my $via = $a->{via};
    my $new;
    my %service = ('calendar-service' => 'Date::Manip::Base', 'zone-service' => 'Date::Manip::TZ');
    if ($via eq 'constructor') {
        $new = $class{ $a->{kind} }->new($from ? ($from) : (), @text, @settings);
    } elsif ($via eq 'service') {
        # The calendar or zone service that a value works with.
        $new = $a->{kind} eq 'calendar-service' ? $from->base : $from->tz;
    } elsif ($via eq 'service-constructor') {
        my $name = $service{ $a->{kind} } || $class{ $a->{kind} };
        require Date::Manip::TZ;
        $new = $name->new($from ? ($from) : (), @text, @settings);
    } elsif ($via eq 'receiver') {
        $new = $from->new(@text, @settings);
    } elsif ($via eq 'shortcut') {
        my $method = $shortcut{ $a->{kind} };
        $new = $from->$method(@text, @settings);
    } elsif ($via eq 'independent') {
        $new = $from->new_config(@text, @settings);
    } else {
        die "unknown construction $via\n";
    }
    return $new;
}

sub date_text {
    my ($date) = @_;
    return undef unless defined $date;
    my @fields = $date->value;
    return @fields ? sprintf('%04d-%02d-%02d %02d:%02d:%02d', @fields) : '';
}

my %call = (
    'kind'            => sub { $kind{ ref $_[0] } },
    'read-serialized' => sub { my ($o, @a) = @_; scalar $o->value(@a) },
    'read-fields'     => sub { my ($o, @a) = @_; [ $o->value(@a) ] },
    'read-input'      => sub { $_[0]->input },
    'read-error'      => sub { $_[0]->err },
    'clear-error'     => sub { my ($o, @a) = @_; my $r = $o->err(@a); $r },
    'parse'           => sub { my ($o, @a) = @_; $o->parse(@a) },
    'set'             => sub { my ($o, @a) = @_; $o->set(@a) },
    'configure'       => sub { my ($o, @a) = @_; $o->config(@a); undef },
    'read-setting'    => sub { my ($o, @a) = @_; scalar $o->get_config(@a) },
    'read-settings'   => sub { my ($o, @a) = @_; [ $o->get_config(@a) ] },
    'setting-names'   => sub { [ $_[0]->get_config ] },
    'predicates'      => sub { my $o = shift; [ map { $o->$_ ? 1 : 0 } qw(is_date is_delta is_recur) ] },
    'services'        => sub {
        my $o = shift;
        return { calendar => ref($o->base) eq 'Date::Manip::Base' ? 1 : 0,
                 zones => ref($o->tz) eq 'Date::Manip::TZ' ? 1 : 0 };
    },
    'service-kind'    => sub {
        my %name = ('Date::Manip::Base' => 'calendar-service', 'Date::Manip::TZ' => 'zone-service');
        return $name{ ref $_[0] } || $kind{ ref $_[0] };
    },
    'has-services'    => sub {
        my $o = shift;
        return [ defined($o->base) ? 1 : 0, defined($o->tz) ? 1 : 0 ];
    },
    'library-version' => sub { my ($o, @a) = @_; $o->version(@a) },
    'frequency'       => sub { scalar $_[0]->frequency },
    'frequency-list'  => sub { [ $_[0]->frequency ] },
    'set-frequency'   => sub { my ($o, @a) = @_; $o->frequency(@a) },
    'start'           => sub { date_text($_[0]->start) },
    'end'             => sub { date_text($_[0]->end) },
    'set-start'       => sub { my ($o, @a) = @_; $o->start(@a) },
    'set-end'         => sub { my ($o, @a) = @_; $o->end(@a) },
    'base-dates'      => sub { [ map { date_text($_) } $_[0]->basedate ] },
    'set-base'        => sub { my ($o, @a) = @_; my @r = $o->basedate(@a); $r[0] },
    'modifiers'       => sub { [ $_[0]->modifiers ] },
    'set-modifiers'   => sub { my ($o, @a) = @_; $o->modifiers(@a) },
    'offers'          => sub {
        my ($o) = @_;
        return { map { $_ => ($o->can($_) ? 'yes' : 'no') }
                 qw(new new_config new_date new_delta new_recur value set err config
                    get_config clone clear reset) };
    },
);

return {
    'object.script' => sub {
        my ($request) = @_;
        my (%values, @results);
        # The first value fixes the shared configuration before any text is read.
        my $root = Date::Manip::Date->new;
        $root->config(profile());
        $values{''} = $root;
        for my $a (@{ $request->{actions} }) {
            my %step = (error_before => '');
            if ($a->{do} eq 'create') {
                my %with = %$a;
                $with{from} = '' if !defined $with{from} && $with{via} eq 'constructor';
                $values{ $a->{as} } = create(\%values, \%with);
            } else {
                my $obj = $values{ $a->{on} } or die "no value $a->{on}\n";
                $step{error_before} = $obj->err;
                $step{value} = $call{ $a->{call} }->($obj, @{ $a->{args} || [] });
                $step{error_after} = $obj->err;
            }
            push @results, \%step;
        }
        return \@results;
    },
};
