use strict;
use warnings;
use Date::Manip::Base;

my $base_for = sub {
    my ($request) = @_;
    my $base = Date::Manip::Base->new;
    $base->config(firstday => $request->{first_day}, week1ofyear => $request->{rule});
    return $base;
};

return {
    # Each year is counted twice before the next year is taken.
    'calendar.week-counts' => sub {
        my ($request) = @_;
        my $base = $base_for->($request);
        my (@first, @repeated);
        for my $year (@{ $request->{years} }) {
            push @first,    0 + $base->weeks_in_year($year);
            push @repeated, 0 + $base->weeks_in_year($year);
        }
        return { first => \@first, repeated => \@repeated };
    },
    # The week number of single dates, from a date value and from the older
    # functional call, including dates that belong to a neighbouring year.
    'calendar.week-of-date' => sub {
        my ($request) = @_;
        require Date::Manip::Date;
        require Date::Manip::DM6;
        my @results = map {
            my ($y, $m, $d) = split /-/;
            my $date = Date::Manip::Date->new;
            $date->parse($_) and die "cannot parse $_\n";
            [ 0 + $date->week_of_year($request->{first_day}),
              0 + Date::Manip::DM6::Date_WeekOfYear($m, $d, $y, $request->{first_day}) ];
        } @{ $request->{dates} };
        local $SIG{__WARN__} = sub { };
        my $unset = Date::Manip::Date->new->week_of_year($request->{first_day});
        return { numbers => \@results, unset => $unset };
    },
    'calendar.week-counts-native' => sub {
        my ($request) = @_;
        my $base = $base_for->($request);
        my (@first, @repeated, @list);
        for my $year (@{ $request->{years} }) {
            push @first,    0 + scalar $base->weeks_in_year($year);
            push @repeated, 0 + scalar $base->weeks_in_year($year);
            my @all = $base->weeks_in_year($year);
            push @list, \@all;
        }
        return { first => \@first, repeated => \@repeated, list => \@list };
    },
};
