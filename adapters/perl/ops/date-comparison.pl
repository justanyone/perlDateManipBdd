use strict;
use warnings;
use Date::Manip::Base;
use Date::Manip::Date;
use Date::Manip::Delta;

my @profile = (
    defaults => 1, forcedate => '2040-02-28-10:20:30,Etc/UTC', language => 'English',
    encoding => 'ASCII', dateformat => 'US',
);

return {
    'date.compare-values' => sub {
        my ($request) = @_;
        my $first = Date::Manip::Date->new;
        $first->config(@profile);
        my $second = $first->new_date;
        my @status;
        # An omitted text leaves the value unset.
        for my $pair ([$first, 'left'], [$second, 'right']) {
            my ($date, $side) = @$pair;
            push @status, exists $request->{$side} ? $date->parse($request->{$side}) : undef;
        }
        my @errors = ($first->err, $second->err);
        my $other = ($request->{other} || '') eq 'text' ? '2040-02-29 12:00:00'
                  : ($request->{other} || '') eq 'duration' ? Date::Manip::Delta->new
                  : $second;
        my $result = $first->cmp($other);
        return { status => \@status, errors => \@errors, result => $result,
                 errors_after => [ $first->err, $second->err ] };
    },

    'date.compare-texts' => sub {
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
        return scalar $module->can('Date_Cmp')->($request->{left}, $request->{right});
    },

    'date.compare-fields' => sub {
        my ($request) = @_;
        my $base = Date::Manip::Base->new;
        my $before = $base->err;
        my $result = $base->cmp($request->{left}, $request->{right});
        return { result => $result, error_before => $before, error_after => $base->err };
    },

    'duration.compare' => sub {
        my ($request) = @_;
        my $first = Date::Manip::Delta->new;
        $first->config(@profile);
        my $second = $first->new_delta;
        my @status = ($first->parse($request->{left}),
                      $second->parse($request->{right} . ($request->{right_business} ? ' business' : '')));
        my $other = $request->{other_date} ? $first->new_date : $second;
        return { status => \@status, result => scalar $first->cmp($other) };
    },
};
