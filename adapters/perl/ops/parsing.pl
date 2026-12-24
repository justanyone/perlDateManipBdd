use strict;
use warnings;
use Encode ();
use File::Temp ();
use Date::Manip::Date;

# One "session" request carries an ordered action list; every action reports
# what it returned, the receiver's error text before and after, and the
# warnings, process output and exception it produced.  The other parsing
# families load this file and reuse the same operation.

my %objects;
my @holiday_files;

sub settings {
    my ($c) = @_;
    $c ||= {};
    my $zone  = $c->{zone}  // 'Etc/UTC';
    my $clock = $c->{clock} // '2040-02-28 10:20:30';
    (my $stamp = $clock) =~ s/ /-/;
    my %order = ('month-day' => 'US', 'day-month' => 'non-US');
    my @out = (
        Defaults => 1,
        ForceDate => "$stamp,$zone",
        Language => $c->{language} // 'English',
        Encoding => $c->{encoding} // 'ASCII',
        DateFormat => $order{ $c->{date_order} // 'month-day' },
        Printable => 0, FirstDay => 1, Week1ofYear => 'jan4',
        DefaultTime => $c->{default_time} // 'midnight',
        WorkWeekBeg => 1, WorkWeekEnd => 5,
        WorkDayBeg => '09:00', WorkDayEnd => '17:00', WorkDay24Hr => 0,
        EraseHolidays => 1, EraseEvents => 1,
    );
    push @out, Format_MMMYYYY => $c->{month_year}
        if ($c->{month_year} // 'default') ne 'default';
    push @out, YYtoYYYY => $c->{two_digit_year} if defined $c->{two_digit_year};
    push @out, PeriodTimeSep => $c->{period_time_separator}
        if defined $c->{period_time_separator};
    if ($c->{holidays}) {
        my $file = File::Temp->new(SUFFIX => '.conf');
        binmode $file, ':utf8';
        print {$file} "*Holidays\n", map({ "$_\n" } @{ $c->{holidays} });
        close $file;
        push @holiday_files, $file;
        push @out, ConfigFile => $file->filename;
    }
    return @out;
}

sub legacy_settings {
    my ($c) = @_;
    $c ||= {};
    (my $stamp = $c->{clock} // '2040-02-28 10:20:30') =~ s/ /-/;
    return (
        'IgnoreGlobalCnf=1', 'PersonalCnf=', 'PersonalCnfPath=',
        "ForceDate=$stamp", 'TZ=' . ($c->{zone} // 'Etc/UTC'),
        'Language=' . ($c->{language} // 'English'),
        'DateFormat=' . (($c->{date_order} // 'month-day') eq 'month-day' ? 'US' : 'non-US'),
        'Internal=0', 'FirstDay=1', 'Jan1Week1=0',
        'WorkWeekBeg=1', 'WorkWeekEnd=5', 'WorkDayBeg=09:00', 'WorkDayEnd=17:00',
        'WorkDay24Hr=0', 'TodayIsMidnight=1', 'EraseHolidays=1',
    );
}

my %functional;

sub functional {
    my ($profile, $config) = @_;
    my $module = { 'current-text' => 'Date::Manip::DM6',
                   'legacy-text'  => 'Date::Manip::DM5' }->{$profile}
        or die "unknown profile $profile\n";
    if (!$functional{$profile}) {
        (my $path = "$module.pm") =~ s{::}{/}g;
        require $path;
        my $init = $module->can('Date_Init');
        $init->($profile eq 'current-text'
            ? do { my @s = settings($config); my @a;
                   push @a, "$s[2*$_]=$s[2*$_+1]" for 0 .. @s / 2 - 1; @a }
            : legacy_settings($config));
        $functional{$profile} = $module;
    }
    return $module;
}

sub new_date {
    my ($config, @text) = @_;
    my $date = Date::Manip::Date->new;
    {
        # A rejected setting only warns; a scenario must not run without it.
        my @refused;
        local $SIG{__WARN__} = sub { push @refused, $_[0] =~ /config_var/ ? $_[0] : () };
        $date->config(settings($config));
        die "configuration refused: @refused" if @refused;
    }
    die "configuration failed: " . $date->err . "\n" if $date->err;
    if (@text) {
        # Construction with text: the new object inherits this context.
        my $made = $date->new_date(@text);
        return $made;
    }
    return $date;
}

sub stamp {
    my ($text) = @_;
    return $text unless defined $text && !ref $text;
    $text =~ s/\A(\d{4})(\d\d)(\d\d)(\d\d:\d\d:\d\d)\z/$1-$2-$3 $4/;
    return $text;
}

my %zone_name = ('parsed' => '', 'local' => 'local', 'utc' => 'gmt');

# Error texts become neutral codes "<stage>/<reason>"; the native text is kept
# beside each code for the Perl-only scenarios.
my %stage_name = (parse => 'parse', parse_date => 'date-only',
    parse_time => 'time-only', parse_format => 'pattern', value => 'value',
    convert => 'convert', set => 'set');
my %reason_name = (
    'Empty date string' => 'empty', 'Empty time string' => 'empty',
    'Invalid date string' => 'unrecognized',
    'Invalid time string' => 'unrecognized',
    'Invalid date' => 'invalid-date',
    'Invalid date in timezone' => 'invalid-in-zone',
    'Day of week invalid' => 'wrong-weekday',
    'Day of week not allowed' => 'weekday-not-allowed',
    'Two times entered or implied' => 'two-times',
    'Delta too large' => 'offset-too-large',
    'Object does not contain a date' => 'no-value',
    'Unable to determine timezone' => 'unknown-zone',
);
my %pattern_name = (
    'Year specified multiple times' => 'year-twice',
    'Month specified multiple times' => 'month-twice',
    'Day specified multiple times' => 'day-twice',
    'Hour specified multiple times' => 'hour-twice',
    'Minutes specified multiple times' => 'minute-twice',
    'Seconds specified multiple times' => 'second-twice',
    'Day-of-week specified multiple times' => 'weekday-twice',
    'AM/PM specified multiple times' => 'meridiem-twice',
    'Zone specified multiple times' => 'zone-twice',
    'G specified multiple times' => 'iso-year-twice',
    'W specified multiple times' => 'iso-week-twice',
    'L specified multiple times' => 'sunday-year-twice',
    'U specified multiple times' => 'sunday-week-twice',
    'Date not fully specified' => 'date-incomplete',
    'Time not fully specified' => 'time-incomplete',
    'G/W must both be specified' => 'iso-week-incomplete',
    'L/U must both be specified' => 'sunday-week-incomplete',
    'Invalid zone' => 'unknown-zone',
);

sub code {
    my ($text) = @_;
    return $text unless defined $text && length $text;
    if ($text =~ /\A\[(\w+)\] (.*?)\s*\z/s) {
        my ($stage, $reason) = ($stage_name{$1}, $reason_name{$2});
        return "$stage/$reason" if $stage && $reason;
    }
    return "unmapped: $text";
}

sub status_code {
    my ($status) = @_;
    return $status if !defined $status || $status =~ /\A[01]\z/;
    return 'pattern-error/' . ($pattern_name{$status} // "unmapped: $status");
}

sub perform {
    my ($a, $config) = @_;
    my $do = $a->{do};
    my @opts = @{ $a->{options} || [] };
    if ($do eq 'new') {
        $objects{ $a->{on} } = new_date($a->{config} || $config,
            exists $a->{text} ? ($a->{text}) : ());
        return undef;
    }
    if ($do eq 'date-from-text') {
        my $profile = $a->{profile};
        if ($profile eq 'current-value') {
            my $date = new_date($a->{config} || $config);
            my $status = $date->parse($a->{text}, @opts);
            my $error = $date->err;
            return { value => undef, zone => undef, error => code($error),
                     raw_error => $error } if $status;
            return { value => stamp(scalar $date->value('local')),
                     zone => scalar $date->tz->zone, error => code($error),
                     raw_error => $error };
        }
        my $module = functional($profile, $a->{config} || $config);
        my $value = $module->can('ParseDateString')->($a->{text}, @opts);
        return { value => (defined $value && length $value) ? stamp($value) : undef,
                 zone => 'Etc/UTC', error => undef };
    }
    if ($do eq 'date-from-pattern') {
        my $module = functional('current-text', $a->{config} || $config);
        return stamp($module->can('ParseDateFormat')->($a->{pattern}, $a->{text}));
    }
    if ($do eq 'reconfigure-text') {
        my $module = functional($a->{profile}, $config);
        $module->can('Date_Init')->(@{ $a->{settings} });
        return undef;
    }
    if ($do eq 'prefix') {
        my $module = functional($a->{profile}, $a->{config} || $config);
        my $carrier = $a->{carrier};
        my ($holder, @tokens, %mapping, $arg);
        if ($carrier eq 'plain') { $arg = $a->{value} }
        elsif ($carrier eq 'holder') { $holder = $a->{value}; $arg = \$holder }
        elsif ($carrier eq 'tokens') { @tokens = @{ $a->{value} }; $arg = \@tokens }
        elsif ($carrier eq 'mapping') { %mapping = %{ $a->{value} }; $arg = \%mapping }
        else { die "unknown carrier $carrier\n" }
        my $result = $module->can('ParseDate')->($arg, @opts);
        return { result => stamp($result),
                 carrier => $carrier eq 'plain' ? $arg
                     : $carrier eq 'holder' ? $holder
                     : $carrier eq 'tokens' ? [@tokens] : {%mapping} };
    }
    my $date = $objects{ $a->{on} } or die "no receiver $a->{on}\n";
    if ($do eq 'configure') {
        $date->config(%{ $a->{settings} });
        return undef;
    }
    my @text = exists $a->{text} ? ($a->{text}) : ();
    return $date->parse(@text, @opts)      if $do eq 'parse';
    return $date->parse_date(@text, @opts) if $do eq 'parse-date';
    return $date->parse_time(@text, @opts) if $do eq 'parse-time';
    if ($do eq 'parse-pattern') {
        if ($a->{captures}) {
            my ($status, %captures) = $date->parse_format($a->{pattern}, $a->{text});
            return { status => status_code($status), captures => \%captures };
        }
        return status_code(scalar $date->parse_format($a->{pattern}, $a->{text}));
    }
    if ($do eq 'read') {
        my $zone = $zone_name{ $a->{zone} // 'parsed' } // die "bad zone\n";
        if (($a->{form} // 'text') eq 'fields') {
            my @fields = $date->value($zone);
            return [ map { 0 + $_ } @fields ];
        }
        return stamp(scalar $date->value($zone));
    }
    if ($do eq 'source') {
        if (($a->{form} // 'text') eq 'list') {
            my @list = $date->input;
            return \@list;
        }
        return scalar $date->input;
    }
    return code(scalar $date->err) if $do eq 'error';
    return scalar $date->err(1)  if $do eq 'clear-error';
    return scalar $date->complete(exists $a->{selector} ? ($a->{selector}) : ())
        if $do eq 'complete';
    return scalar $date->convert($a->{zone}) if $do eq 'convert';
    return scalar $date->set($a->{field}, $a->{value}) if $do eq 'set-field';
    return scalar $date->printf($a->{pattern} // '%Z|%z') if $do eq 'render';
    die "unknown action $do\n";
}

return {
    'session' => sub {
        my ($request) = @_;
        %objects = ();
        my @records;
        for my $a (@{ $request->{actions} }) {
            my %record;
            my @warnings;
            my $stdout = '';
            {
                local $SIG{__WARN__} = sub { push @warnings, "$_[0]" };
                local *STDOUT;
                open STDOUT, '>', \$stdout or die $!;
                my $target = defined $a->{on} && $objects{ $a->{on} };
                $record{raw_error_before} = scalar $target->err if $target;
                my $ok = eval { $record{ret} = perform($a, $request->{config}); 1 };
                $record{exception} = "$@" unless $ok;
                $target = defined $a->{on} && $objects{ $a->{on} };
                $record{raw_error_after} = scalar $target->err if $target;
            }
            for my $key (qw(error_before error_after)) {
                $record{$key} = code($record{"raw_$key"})
                    if exists $record{"raw_$key"};
            }
            $record{warnings} = \@warnings;
            $record{stdout} = $stdout;
            push @records, \%record;
        }
        return \@records;
    },
};
