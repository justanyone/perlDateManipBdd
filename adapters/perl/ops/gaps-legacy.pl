use strict;
use warnings;
use File::Temp ();
use File::Path ();

# One request is one legacy session: load, configure once, make the calls.
# Neutral operation names are mapped to the public one-call functions.

my @base = (
    'IgnoreGlobalCnf=1', 'PersonalCnf=', 'PersonalCnfPath=',
    'ForceDate=2040-02-28-10:20:30', 'TZ=GMT', 'Language=English', 'DateFormat=US',
    'Internal=0', 'FirstDay=1', 'Jan1Week1=0', 'WorkWeekBeg=1', 'WorkWeekEnd=5',
    'WorkDayBeg=09:00', 'WorkDayEnd=17:00', 'WorkDay24Hr=0', 'TodayIsMidnight=0',
    'EraseHolidays=1',
);

sub f { return \&{"Date::Manip::DM5::$_[0]"} }

# Arguments arrive as JSON values; numbers are passed on as text or numbers as sent.
my %call = (
    'parse'            => sub { f('ParseDate')->(@_) },
    'parse-words'      => sub {
        my @words = @{ $_[0] };
        my $date = f('ParseDate')->(\@words);
        return [ $date, \@words ];
    },
    'parse-text-ref'   => sub { my $t = $_[0]; f('ParseDate')->(\$t) },
    'parse-string'     => sub { f('ParseDateString')->(@_) },
    'parse-bad-ref'    => sub { f('ParseDate')->({}) },
    'parse-code-ref'   => sub { f('ParseDateDelta')->({}) },
    'duration'         => sub { f('ParseDateDelta')->(@_) },
    'duration-words'   => sub {
        my @words = @{ $_[0] };
        my $delta = f('ParseDateDelta')->(\@words);
        return [ $delta, \@words ];
    },
    'duration-text-ref' => sub { my $t = $_[0]; f('ParseDateDelta')->(\$t) },
    'format'           => sub { scalar f('UnixDate')->(@_) },
    'format-list'      => sub { [ f('UnixDate')->(@_) ] },
    'duration-format'  => sub { scalar f('Delta_Format')->(@_) },
    'duration-format-list' => sub { [ f('Delta_Format')->(@_) ] },
    'recurrence'       => sub { [ f('ParseRecur')->(@_) ] },
    'recurrence-text'  => sub { scalar f('ParseRecur')->(@_) },
    'compare'          => sub { f('Date_Cmp')->(@_) },
    'calculate'        => sub { scalar f('DateCalc')->(@_) },
    'calculate-status' => sub {
        my ($first, $second, @mode) = @_;
        my $status;
        my $value = f('DateCalc')->($first, $second, \$status, @mode);
        return [ $value, $status ];
    },
    'previous'         => sub { f('Date_GetPrev')->(@_) },
    'next'             => sub { f('Date_GetNext')->(@_) },
    'holiday'          => sub { scalar f('Date_IsHoliday')->(@_) },
    'events'           => sub { scalar f('Events_List')->(@_) },
    'erase-holidays'   => sub { f('EraseHolidays')->(); 'erased' },
    'set-time'         => sub { f('Date_SetTime')->(@_) },
    'set-field'        => sub { f('Date_SetDateField')->(@_) },
    'days-in-month'    => sub { f('Date_DaysInMonth')->(@_) },
    'weekday'          => sub { f('Date_DayOfWeek')->(@_) },
    'epoch-local'      => sub { f('Date_SecsSince1970')->(@_) },
    'epoch-utc'        => sub { f('Date_SecsSince1970GMT')->(@_) },
    'day-count'        => sub { f('Date_DaysSince1BC')->(@_) },
    'day-of-year'      => sub { f('Date_DayOfYear')->(@_) },
    'days-in-year'     => sub { f('Date_DaysInYear')->(@_) },
    'week'             => sub { f('Date_WeekOfYear')->(@_) },
    'leap-year'        => sub { f('Date_LeapYear')->(@_) },
    'suffix'           => sub { f('Date_DaySuffix')->(@_) },
    'convert-zone'     => sub { f('Date_ConvTZ')->(@_) },
    'local-zone'       => sub { f('Date_TimeZone')->() },
    'workday'          => sub { f('Date_IsWorkDay')->(@_) },
    'next-workday'     => sub { f('Date_NextWorkDay')->(@_) },
    'previous-workday' => sub { f('Date_PrevWorkDay')->(@_) },
    'nearest-workday'  => sub { f('Date_NearestWorkDay')->(@_) },
    'nth-day'          => sub { [ f('Date_NthDayOfYear')->(@_) ] },
    'version'          => sub { f('DateManipVersion')->() },
    'configure'        => sub { f('Date_Init')->(@_); 'configured' },
    'settings'         => sub {
        my %wanted = map { $_ => 1 } @_;
        my @all = f('Date_Init')->();
        return [ sort grep { /\A([^=]+)=/ && $wanted{$1} } @all ];
    },
);

sub write_files {
    my ($dir, $files) = @_;
    for my $name (keys %$files) {
        my $path = "$dir/$name";
        (my $parent = $path) =~ s{/[^/]*\z}{};
        File::Path::make_path($parent);
        open my $out, '>', $path or die "$path: $!";
        print {$out} $files->{$name};
        close $out or die "$path: $!";
    }
    return;
}

# Run the calls with STDOUT collected, so that printed lines are a result.
sub printed {
    my ($work) = @_;
    my $text = '';
    my $value;
    {
        local *STDOUT;
        open STDOUT, '>', \$text or die $!;
        $value = $work->();
    }
    return ($value, $text);
}

sub session {
    my ($request) = @_;
    my $world = $request->{world} || {};
    my $dir = File::Temp->newdir;
    write_files("$dir", $world->{files} || {});
    my $expand = sub { my $t = shift; $t =~ s/\{dir\}/$dir/g if defined $t && !ref $t; return $t };

    # Process surroundings; only the Perl carriers send these.
    local %ENV = %ENV;
    for my $name (keys %{ $world->{env} || {} }) {
        my $value = $world->{env}{$name};
        defined $value ? ($ENV{$name} = $expand->($value)) : delete $ENV{$name};
    }
    if (my $fake = $world->{date_command}) {
        write_files("$dir", { 'bin/date' => "#!/bin/sh\n$fake\n" });
        chmod 0755, "$dir/bin/date" or die $!;
        $ENV{PATH} = "$dir/bin:$ENV{PATH}";
    }
    no warnings 'once';
    local $main::TZ = $world->{main_tz};
    {
        local $^O = $world->{system} // $^O;
        require Date::Manip::DM5;
    }

    my @extra = map { $expand->($_) } @{ $world->{set} || [] };
    my @init = ($world->{bare} ? () : @base, @extra);
    my @answers;
    my $run = sub {
        my $ok = eval { f('Date_Init')->(@init) unless $world->{no_init}; 1 };
        return [ { refused => JSON::PP::true() } ] unless $ok;
        for my $step (@{ $request->{calls} }) {
            my ($name, @args) = @$step;
            my $handler = $call{$name} or die "unknown call $name\n";
            @args = map { $expand->($_) } @args;
            my $value;
            if (eval { $value = $handler->(@args); 1 }) {
                push @answers, $value;
            } else {
                push @answers, { refused => JSON::PP::true() };
            }
        }
        return \@answers;
    };
    return $run->() unless $request->{capture};
    my ($value, $text) = printed($run);
    return { answers => $value, printed => [ split /\n/, $text ] };
}

return { 'legacy.session' => \&session };
