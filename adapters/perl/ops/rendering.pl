use strict;
use warnings;
use Date::Manip::Date;
use Date::Manip::Delta;

my @object_profile = (
    defaults => 1, forcedate => '2040-02-28-10:20:30,Etc/UTC', language => 'English',
    encoding => 'ASCII', dateformat => 'US', printable => 0, firstday => 1,
    week1ofyear => 'jan4', defaulttime => 'midnight', workweekbeg => 1, workweekend => 5,
    workdaybeg => '09:00', workdayend => '17:00', workday24hr => 0,
    eraseholidays => 1, eraseevents => 1,
);

# Zone and settings for one request, as ordered name/value pairs.
sub pairs {
    my ($request) = @_;
    my @pairs = @object_profile;
    push @pairs, forcedate => "2040-02-28-10:20:30,$request->{zone}" if $request->{zone};
    push @pairs, @$_ for @{ $request->{settings} || [] };
    return @pairs;
}

sub functional {
    my ($request) = @_;
    my $profile = $request->{profile};
    if ($profile eq 'current') {
        require Date::Manip::DM6;
        Date::Manip::DM6::Date_Init(map { "$_->[0]=$_->[1]" } pair_list(pairs($request)));
        return 'Date::Manip::DM6';
    }
    require Date::Manip::DM5;
    my $zone = $request->{zone} || 'Etc/UTC';
    Date::Manip::DM5::Date_Init(
        'IgnoreGlobalCnf=1', 'PersonalCnf=', 'PersonalCnfPath=',
        'ForceDate=2040-02-28-10:20:30', "TZ=$zone", 'Language=English', 'DateFormat=US',
        'Internal=0', 'FirstDay=1', 'Jan1Week1=0', 'WorkWeekBeg=1', 'WorkWeekEnd=5',
        'WorkDayBeg=09:00', 'WorkDayEnd=17:00', 'WorkDay24Hr=0', 'TodayIsMidnight=1',
        'EraseHolidays=1', map { "$_->[0]=$_->[1]" } @{ $request->{settings} || [] });
    return 'Date::Manip::DM5';
}

sub pair_list {
    my (@flat) = @_;
    my @list;
    push @list, [ splice(@flat, 0, 2) ] while @flat;
    return @list;
}

sub new_date {
    my ($request) = @_;
    my $date = Date::Manip::Date->new;
    $date->config(pairs($request));
    return $date;
}

# Both calling conventions of one rendering call.
sub both {
    my ($call) = @_;
    my $text = $call->(0);
    my @list = $call->(1);
    return (text => $text, list => \@list);
}

return {
    'render.date' => sub {
        my ($request) = @_;
        my @patterns = @{ $request->{patterns} };
        if ($request->{profile} eq 'object') {
            my $date = new_date($request);
            my $status = defined $request->{date} ? $date->parse($request->{date}) : undef;
            my %out = both(sub { $_[0] ? $date->printf(@patterns) : scalar $date->printf(@patterns) });
            return { %out, status => $status, state_error => $date->err };
        }
        my $backend = functional($request);
        my $render = $backend->can('UnixDate');
        return { both(sub { $_[0] ? $render->($request->{date}, @patterns)
                                  : scalar $render->($request->{date}, @patterns) }) };
    },

    # Several renderings of one value, with settings or text changed in between.
    'render.session' => sub {
        my ($request) = @_;
        my $date = new_date($request);
        my @results;
        for my $action (@{ $request->{actions} }) {
            if ($action->{do} eq 'parse') {
                push @results, $date->parse($action->{date});
            } elsif ($action->{do} eq 'settings') {
                $date->config(map { @$_ } @{ $action->{settings} });
                push @results, undef;
            } else {
                my @list = $date->printf(@{ $action->{patterns} });
                push @results, \@list;
            }
        }
        return \@results;
    },

    'render.duration' => sub {
        my ($request) = @_;
        my $delta = Date::Manip::Delta->new;
        $delta->config(pairs($request));
        my $status = $delta->parse($request->{duration});
        my @patterns = @{ $request->{patterns} };
        my %out = both(sub { $_[0] ? $delta->printf(@patterns) : scalar $delta->printf(@patterns) });
        return { %out, status => $status, stored => scalar $delta->value };
    },

    'render.duration-function' => sub {
        my ($request) = @_;
        my $backend = functional($request);
        my $render = $backend->can('Delta_Format');
        my @args = @{ $request->{args} };
        return { both(sub { $_[0] ? $render->($request->{duration}, @args)
                                  : scalar $render->($request->{duration}, @args) }) };
    },
};
