use strict;
use warnings;

my %backend = (current => 'Date::Manip::DM6', legacy => 'Date::Manip::DM5');

sub functions {
    my ($request) = @_;
    my $module = $backend{ $request->{profile} } or die "unknown profile\n";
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
    return $module;
}

return {
    'date.replace-time' => sub {
        my ($request) = @_;
        my $set = functions($request)->can('Date_SetTime');
        my @time = exists $request->{fields} ? @{ $request->{fields} } : ($request->{text});
        if (($request->{context} || 'scalar') eq 'list') {
            my @list = $set->($request->{date}, @time);
            return \@list;
        }
        return scalar $set->($request->{date}, @time);
    },
};
