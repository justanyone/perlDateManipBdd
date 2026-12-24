use strict;
use warnings;

my $civil = sub {
    my ($value) = @_;
    return $value if !defined $value || $value eq '';
    return "$1-$2-$3 $4" if $value =~ /^(\d{4})(\d\d)(\d\d)(\d\d:\d\d:\d\d)$/;
    return $value;
};

# Run a call with standard output captured, returning value and output.
my $quietly = sub {
    my ($call) = @_;
    my $printed = '';
    my $value;
    {
        local *STDOUT;
        open STDOUT, '>', \$printed or die $!;
        $value = $call->();
    }
    return ($value, $printed);
};

my $fresh = sub {
    my (@settings) = @_;
    require Date::Manip::Date;
    my $date = Date::Manip::Date->new;
    $date->config(map { @$_ } @settings);
    return $date;
};

# One action on the current object profile, each with a fresh date value.
my $current = sub {
    my ($settings, $action) = @_;
    my ($verb, @args) = @$action;
    my $date = $fresh->(@$settings);
    if ($verb eq 'setting') {
        return { value => scalar $date->get_config($args[0]) };
    }
    if ($verb eq 'parse') {
        my $status = $date->parse($args[0]);
        return { status => $status, value => undef, error => $date->err } if $status;
        return { status => $status, value => $civil->(scalar $date->value),
                 error => $date->err };
    }
    if ($verb eq 'format') {
        $date->parse($args[0]) and die "cannot parse $args[0]\n";
        return { texts => [ map { scalar $date->printf($_) } @args[ 1 .. $#args ] ] };
    }
    if ($verb eq 'complete') {
        my $status = $date->parse($args[0]);
        return { rejected => 1 } if $status;
        return { value => $civil->(scalar $date->value), zone => 1 };
    }
    if ($verb eq 'parse-date' || $verb eq 'parse-time') {
        my $method = $verb eq 'parse-date' ? 'parse_date' : 'parse_time';
        $date->parse('2040-02-28 10:20:30') and die "cannot set base\n";
        return { rejected => 1 } if $date->$method($args[0]);
        return { value => $civil->(scalar $date->value) };
    }
    if ($verb eq 'duration') {
        my $delta = $date->new_delta;
        return { rejected => 1 } if $delta->parse($args[0]);
        return { value => scalar $delta->value };
    }
    if ($verb eq 'frequency') {
        my $recur = $date->new_recur;
        return { rejected => 1 }
            if $recur->parse($args[0], undef, '2040-01-01', '2040-12-31');
        my @dates = $recur->dates;
        return { rejected => 1 } if $recur->err;
        return { values => [ map { $civil->(scalar $_->value) } @dates ] };
    }
    die "unknown action $verb\n";
};

return {
    'language.current' => sub {
        my ($request) = @_;
        my @results;
        my (undef, $printed) = $quietly->(sub {
            @results = map { $current->($request->{settings}, $_) } @{ $request->{actions} };
        });
        return { results => \@results, printed => $printed };
    },
    # The older backend keeps global state: replay the whole session.
    'language.legacy' => sub {
        my ($request) = @_;
        require Date::Manip::DM5;
        my $initialised = eval {
            Date::Manip::DM5::Date_Init(@{ $request->{settings} });
            1;
        };
        return { initialised => JSON::PP::false, exception => "$@" } unless $initialised;
        my @results = map {
            my ($verb, @args) = @$_;
            $verb eq 'format'
                ? Date::Manip::DM5::UnixDate(@args)
                : $civil->(Date::Manip::DM5::ParseDate($args[0]));
        } @{ $request->{actions} };
        return { initialised => JSON::PP::true, results => \@results };
    },
    'language.legacy-native' => sub {
        my ($request) = @_;
        require Date::Manip::DM5;
        my ($status, @calls);
        my $initialised = eval {
            $status = Date::Manip::DM5::Date_Init(@{ $request->{settings} });
            1;
        };
        my $exception = $initialised ? '' : "$@";
        if ($initialised) {
            for my $action (@{ $request->{actions} }) {
                my ($verb, @args) = @$action;
                if ($verb eq 'format') { Date::Manip::DM5::UnixDate(@args) }
                else                   { Date::Manip::DM5::ParseDate($args[0]) }
                push @calls, $action;
            }
        }
        return { initialised => $initialised ? 1 : 0, exception => $exception,
                 status => $status, calls => \@calls };
    },
};
