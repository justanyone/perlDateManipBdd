# Neutral calendar function names bound to each profile's public entry point.
use strict;
use warnings;
use FindBin ();

my $lib = do "$FindBin::Bin/ops/calendar-lib.pl" or die "calendar-lib: $@ $!";
my %name = (
    'leap-year'      => [qw(leapyear Date_LeapYear)],
    'days-in-year'   => [qw(days_in_year Date_DaysInYear)],
    'days-in-month'  => [qw(days_in_month Date_DaysInMonth)],
    'weekday'        => [qw(day_of_week Date_DayOfWeek)],
    'day-of-year'    => [qw(day_of_year Date_DayOfYear)],
    'date-of-ordinal' => [qw(day_of_year Date_NthDayOfYear)],
    'days-since-epoch-origin' => [qw(days_since_1BC Date_DaysSince1BC)],
    'nth-weekday'    => ['nth_day_of_week'],
    'validate-date'  => ['check'],
    'validate-time'  => ['check_time'],
    'week-year-start' => ['week1_day1'],
    'weeks-in-year'  => ['weeks_in_year'],
    'epoch-seconds'  => [qw(secs_since_1970 Date_SecsSince1970)],
    'epoch-seconds-utc' => [undef, 'Date_SecsSince1970GMT'],
    'ordinal-suffix' => [undef, 'Date_DaySuffix'],
);

return {
    'calendar.call' => sub {
        my ($r) = @_;
        my $entry = $name{ $r->{function} } or die "unknown function $r->{function}\n";
        my $at = $r->{profile} eq 'service' ? 0 : 1;
        my $method = $entry->[$at] or die "$r->{function} not in $r->{profile}\n";
        my %key = (week_one_rule => 'Week1ofYear', first_weekday => 'FirstDay',
                   conversion_zone => 'ConvTZ');
        my @extra = map { "$key{$_}=$r->{$_}" } grep { defined $r->{$_} } sort keys %key;
        my $ctx = $lib->{open}->($r->{profile}, language => $r->{language},
                                 short_year => $r->{short_year}, extra => \@extra,
                                 without_setup => $r->{without_setup});
        my $call = $at == 0
            ? sub { $ctx->{object}->$method(@{ $r->{args} }) }
            : sub { $ctx->{module}->can($method)->(@{ $r->{args} }) };
        $call->() if $r->{repeat};    # a second call answers from the library cache
        return $lib->{plain}->([ $call->() ]) if ($r->{context} || '') eq 'list';
        return $lib->{plain}->(scalar $call->());
    },
};
