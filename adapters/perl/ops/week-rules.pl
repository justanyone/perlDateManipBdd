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
    'calendar.week-pairs' => sub {
        my ($request) = @_;
        my $base = $base_for->($request);
        return [ map {
            my $year = $_;
            [ $year, [ map { [ map { 0 + $_ } $base->week_of_year([ $year, @$_ ]) ] }
                       @{ $request->{dates} } ] ]
        } @{ $request->{years} } ];
    },
    'calendar.week-starts' => sub {
        my ($request) = @_;
        my $base = $base_for->($request);
        return [ map {
            my $year = $_;
            [ $year, [ map { [ $_, map { 0 + $_ } @{ $base->week_of_year($year, $_) } ] }
                       @{ $request->{weeks} } ] ]
        } @{ $request->{years} } ];
    },
};
