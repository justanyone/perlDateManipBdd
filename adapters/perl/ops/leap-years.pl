use strict;
use warnings;
use Date::Manip::Date;

return {
    'calendar.is-leap-year' => sub {
        my ($request) = @_;
        my $profile = $request->{profile};
        if ($profile eq 'base') {
            my $base = Date::Manip::Date->new->base;
            return $base->leapyear($request->{year});
        }
        my $module = { dm6 => 'Date::Manip::DM6', dm5 => 'Date::Manip::DM5' }->{$profile}
            or die "unknown profile $profile\n";
        (my $path = "$module.pm") =~ s{::}{/}g;
        require $path;
        return $module->can('Date_LeapYear')->($request->{year});
    },
};
