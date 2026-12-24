use strict;
use warnings;
use Date::Manip::Date;

my @profile = (
    defaults => 1, forcedate => '2040-02-28-10:20:30,Etc/UTC', language => 'English',
    encoding => 'ASCII', dateformat => 'non-US', printable => 0,
);

sub receiver {
    my ($spec) = @_;
    my $date = Date::Manip::Date->new;
    $date->config(@profile);
    if ($spec->{state} ne 'unset') {
        die "setup parse failed\n" if $date->parse($spec->{text});
    }
    if ($spec->{state} eq 'error') {
        die "setup error expected\n" unless $date->parse('not a valid date phrase');
    } elsif ($spec->{state} eq 'valid') {
        my $stored = $date->value;
        my @fields = $date->value;
    }
    return $date;
}

sub argument {
    my ($arg) = @_;
    my $type = $arg->{type};
    return undef if $type eq 'undefined';
    return [ map { argument($_) } @{ $arg->{value} } ] if $type eq 'list';
    return $type eq 'number' ? 0 + $arg->{value} : "$arg->{value}";
}

sub replace {
    my ($request) = @_;
    my $date = receiver($request->{receiver});
    my @args = map { argument($_) } @{ $request->{arguments} };
    unshift @args, $request->{selector} if defined $request->{selector};
    my %out = (error_before => $date->err);
    my $status;
    if (eval { $status = $date->set(@args); 1 }) {
        $out{status} = $status;
    } else {
        $out{status} = undef;
        $out{exception} = "$@";
    }
    $out{error} = $date->err;
    # A value broken by the request can make a later reading raise.
    if (!eval {
        $out{stored} = $date->value;
        $out{error_stored} = $date->err;
        $out{fields} = [ $date->value ];
        $out{local_text} = $date->value('local');
        $out{local} = [ $date->value('local') ];
        $out{utc_text} = $date->value('gmt');
        $out{utc} = [ $date->value('gmt') ];
        $out{error_after} = $date->err;
        1;
    }) {
        $out{read_exception} = "$@";
    }
    return \%out;
}

return {
    'date.replace' => \&replace,

    # The older one-call field replacement on date text.
    'date.replace-field' => sub {
        my ($request) = @_;
        my $module = { current => 'Date::Manip::DM6', legacy => 'Date::Manip::DM5' }->{ $request->{profile} }
            or die "unknown profile\n";
        (my $path = "$module.pm") =~ s{::}{/}g;
        require $path;
        my @config = ('Language=English', 'DateFormat=US');
        if ($request->{profile} eq 'current') {
            push @config, 'ForceDate=2040-02-28-10:20:30,Etc/UTC';
        } else {
            unshift @config, 'IgnoreGlobalCnf=1', 'PersonalCnf=', 'PersonalCnfPath=';
            push @config, 'ForceDate=2040-02-28-10:20:30', 'TZ=Etc/UTC';
        }
        $module->can('Date_Init')->(@config);
        my @args = ($request->{date}, $request->{field}, $request->{value});
        push @args, $request->{flag} if exists $request->{flag};
        return scalar $module->can('Date_SetDateField')->(@args);
    },
};
