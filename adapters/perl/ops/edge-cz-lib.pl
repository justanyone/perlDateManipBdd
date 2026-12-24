# Shared by the edge-calendar, edge-zones, edge-arithmetic, edge-recurrence and
# edge-business families: one request holds settings, holidays, events and an
# ordered action list over named values, all run in one process. Each action
# answers { value => ... } or { refused => reason }. Every action has a time
# limit, so that an input on which the library does not return is a refusal.
use strict;
use warnings;
use File::Temp ();
use Date::Manip::Date;

my $LIMIT = 20;    # seconds per action

my %DAY = (Monday => 1, Tuesday => 2, Wednesday => 3, Thursday => 4,
           Friday => 5, Saturday => 6, Sunday => 7);
my %DAY_NAME = reverse %DAY;
my %HOW = (add => 0, subtract => 1, inverse => 2);
my %YES = (yes => 1, no => 0);
my %FIELD = (year => 'y', month => 'm', day => 'd', hour => 'h',
             minute => 'mn', second => 's', time => 'time', date => 'date',
             zone => 'zone', 'zone and date' => 'zdate');

# Neutral setting names and the way their values are handed to the library.
my %SETTING = (
    'first weekday'     => sub { FirstDay => $DAY{ $_[0] } || $_[0] },
    'week-one rule'     => sub { Week1ofYear => $_[0] },
    'work week'         => sub {
        my ($first, $last) = split /-/, $_[0];
        # The library checks each end against the other, so widen first.
        return (WorkWeekBeg => 1, WorkWeekEnd => 7,
                WorkWeekBeg => $DAY{$first}, WorkWeekEnd => $DAY{$last});
    },
    'work hours'        => sub {
        my ($open, $close) = split /-/, $_[0];
        return (WorkDayBeg => '00:00', WorkDayEnd => '23:59',
                WorkDayEnd => $close, WorkDayBeg => $open);
    },
    'all-day work'      => sub { WorkDay24Hr => $YES{ $_[0] } },
    'prefer later day'  => sub { TomorrowFirst => $YES{ $_[0] } },
    'recurrence range'  => sub { RecurRange => $_[0] },
    'maximum attempts'  => sub { MaxRecurAttempts => $_[0] },
    'number order'      => sub { DateFormat => $_[0] eq 'month-day' ? 'US' : 'non-US' },
    'omitted time'      => sub { DefaultTime => $_[0] },
    'clock'             => sub { (my $n = $_[0]) =~ s/(\d) (\d)/$1-$2/; $n =~ s/ /,/;
                                 ForceDate => $n },
    'forget holidays'   => sub { EraseHolidays => 1 },
    'forget events'     => sub { EraseEvents => 1 },
);

sub ez_settings {
    my (@pairs) = @_;
    my @out;
    while (my ($name, $value) = splice @pairs, 0, 2) {
        my $code = $SETTING{$name} or die "unknown setting $name\n";
        push @out, $code->($value);
    }
    return @out;
}

sub ez_civil {
    my ($text) = @_;
    return [ map { $_ + 0 } split /[- :]+/, $text ];
}

sub ez_text {
    my ($f) = @_;
    return undef unless $f && @$f;
    my $t = sprintf '%04d-%02d-%02d', @$f[0 .. 2];
    $t .= sprintf ' %02d:%02d:%02d', @$f[3 .. 5] if @$f > 3;
    return $t;
}

sub ez_offset {
    my ($parts) = @_;
    my $sign = (grep { $_ < 0 } @$parts) ? '-' : '+';
    my $t = sprintf '%s%02d:%02d', $sign, map { abs } @$parts[0, 1];
    $t .= sprintf ':%02d', abs $parts->[2] if $parts->[2];
    return $t;
}

sub refuse { die { reason => $_[0] } }

sub ez_date {    # a date object as civil text; an unusable one is a refusal
    my ($date) = @_;
    refuse('no result') unless defined $date;
    refuse('reported: ' . $date->err) if $date->err;
    my @f = $date->value;
    refuse('no value') unless @f;
    return ez_text(\@f);
}

sub ez_interval {
    my ($delta) = @_;
    refuse('no result') unless defined $delta;
    refuse('reported: ' . $delta->err) if $delta->err;
    return scalar $delta->value;
}

sub ez_period {
    my ($p) = @_;
    return undef unless $p;
    return { offset => ez_offset($p->[3]), abbreviation => $p->[4],
             daylight => $p->[5] ? 'yes' : 'no',
             begins => ez_text($p->[0]), ends => ez_text($p->[6]) };
}

sub ez_event {    # one looked-up occurrence and its lookup error
    my ($date, $error) = @_;
    refuse("reported: $error") if $error;
    return defined $date ? ez_date($date) : undef;
}

sub ez_session {
    my ($request) = @_;
    my $root = Date::Manip::Date->new;
    $root->config(
        Defaults => 1, ForceDate => '2040-02-28-10:20:30,Etc/UTC',
        Language => 'English', Encoding => 'ASCII', Printable => 0,
        DateFormat => 'US', FirstDay => 1, Week1ofYear => 'jan4',
        DefaultTime => 'midnight', WorkWeekBeg => 1, WorkWeekEnd => 5,
        WorkDayBeg => '09:00', WorkDayEnd => '17:00', WorkDay24Hr => 0,
        TomorrowFirst => 0, EraseHolidays => 1, EraseEvents => 1);
    my @settings = map { @$_ } @{ $request->{settings} || [] };
    $root->config(ez_settings(@settings)) if @settings;

    my @files;
    my $define = sub {
        my ($holidays, $events) = @_;
        my $file = File::Temp->new(SUFFIX => '.cnf');
        print {$file} "*Holidays\n", map { "$_->[0] = $_->[1]\n" } @{ $holidays || [] };
        print {$file} "*Events\n",   map { "$_->[0] = $_->[1]\n" } @{ $events   || [] };
        close $file;
        push @files, $file;
        $root->config(ConfigFile => $file->filename);
    };
    $define->($request->{holidays}, $request->{events})
        if @{ $request->{holidays} || [] } || @{ $request->{events} || [] };

    my $base = $root->base;
    my $tz   = $root->tz;
    my %object;
    my $get = sub { $object{ $_[0] } || die "no value named $_[0]\n" };

    my %do = (
        # ---- plain calendar questions
        'weekday' => sub { $DAY_NAME{ $base->day_of_week(ez_civil($_[0]{date})) } },
        'ordinal' => sub { $base->day_of_year(ez_civil($_[0]{date})) },
        'ordinal date' => sub {
            my $r = $base->day_of_year($_[0]{year}, $_[0]{day});
            refuse('no result') unless ref $r;
            my @r = @$r;
            $r[5] = int($r[5]) if @r > 3;
            return ez_text(\@r);
        },
        'day number' => sub { $base->days_since_1BC(ez_civil($_[0]{date})) },
        'numbered day' => sub { ez_text($base->days_since_1BC($_[0]{number})) },
        'nth weekday' => sub {
            my ($a) = @_;
            return ez_text($base->nth_day_of_week(
                $a->{year}, $a->{occurrence}, $DAY{ $a->{weekday} },
                $a->{month} ? $a->{month} : ()));
        },
        'weeks in year' => sub { $base->weeks_in_year($_[0]{year}) },
        'week of' => sub {
            my ($y, $w) = $base->week_of_year(ez_civil($_[0]{date}));
            return "$y week $w";
        },
        'week start' => sub { ez_text($base->week_of_year($_[0]{year}, $_[0]{week})) },
        'valid date' => sub { $base->check(ez_civil($_[0]{date})) ? 'yes' : 'no' },
        'days in month' => sub { $base->days_in_month($_[0]{year}, $_[0]{month}) },

        # ---- date values
        'read' => sub {
            my ($a) = @_;
            my $d = $object{ $a->{name} } ||= $root->new_date;
            my $status = $d->parse($a->{text});
            refuse('reported: ' . $d->err) if $status;
            return ez_date($d);
        },
        'show' => sub {
            my ($a) = @_;
            my $d = $get->($a->{name});
            refuse('reported: ' . $d->err) if $d->err;
            my @f = $d->value({ own => '', local => 'local', universal => 'gmt' }->{ $a->{as} || 'own' });
            return ez_text(\@f);
        },
        'describe' => sub {    # civil time, abbreviation and offset
            my $d = $get->($_[0]{name});
            my $civil = ez_date($d);
            return join ' ', $civil, $d->printf('%Z'), $d->printf('%z');
        },
        'usable' => sub {
            my $o = $get->($_[0]{name});
            return $o->err ? 'no' : 'yes';
        },
        'change zone' => sub {
            my ($a) = @_;
            my $d = $get->($a->{name});
            my $status = $d->convert($a->{zone});
            refuse('reported: ' . ($d->err || $status)) if $status;
            return ez_date($d);
        },
        'update' => sub {
            my ($a) = @_;
            my $d = $get->($a->{name});
            my $field = $FIELD{ $a->{field} } or die "unknown field $a->{field}\n";
            my @v = @{ $a->{values} };
            my @dst = defined $a->{daylight} ? ($YES{ $a->{daylight} }) : ();
            my $status = $d->set($field, @v, @dst);
            refuse('reported: ' . ($d->err || $status)) if $status;
            return ez_date($d);
        },
        'seek' => sub {    # to a weekday or a clock pattern, forward or back
            my ($a) = @_;
            my $d = $get->($a->{name});
            my $day = defined $a->{weekday} ? $DAY{ $a->{weekday} } : undef;
            my $rule = { strict => 0, inclusive => 1, 'by time' => 2 }->{ $a->{rule} };
            my @args = ($day, $rule);
            if (defined $a->{time}) {
                my @time = @{ $a->{time} };
                # Without a weekday the library wants all three clock fields.
                push @time, undef while !defined $day && @time < 3;
                push @args, \@time;
            }
            my $method = $a->{direction} eq 'forward' ? 'next' : 'prev';
            my $status = $d->$method(@args);
            refuse('reported: ' . ($d->err || $status)) if $status;
            return ez_date($d);
        },
        'compare' => sub {
            my ($a) = @_;
            my $r = $get->($a->{name})->cmp($get->($a->{other}));
            refuse('no result') unless defined $r;
            return { -1 => 'earlier', 0 => 'equal', 1 => 'later' }->{$r};
        },
        'epoch seconds' => sub {
            my $d = $get->($_[0]{name});
            refuse('reported: ' . $d->err) if $d->err;
            return $d->secs_since_1970_GMT + 0;
        },
        'from epoch' => sub {
            my ($a) = @_;
            my $d = $object{ $a->{name} } = $root->new_date;
            my $status = $d->secs_since_1970_GMT($a->{seconds});
            refuse('reported: ' . $d->err) if $status;
            return ez_date($d);
        },

        # ---- zones
        'zone name' => sub {
            my $r = $tz->zone(map { /\A\d{4}-\d\d-\d\d / ? ez_civil($_) : $_ } @{ $_[0]{hints} });
            refuse('no zone') unless $r;
            return $r;
        },
        'convert' => sub {
            my ($a) = @_;
            my @r = $tz->convert(ez_civil($a->{at}), $a->{from}, $a->{to},
                                 defined $a->{daylight} ? $YES{ $a->{daylight} } : ());
            refuse("reported: $r[0]") if $r[0];
            return ez_text($r[1]) . " $r[4] " . ez_offset($r[2]);
        },
        'period' => sub {    # rules in force at a wall-clock or universal time
            my ($a) = @_;
            my @r = $tz->date_period(ez_civil($a->{at}), $a->{zone},
                $a->{clock} eq 'wall' ? 1 : 0,
                defined $a->{daylight} ? $YES{ $a->{daylight} } : ());
            my $p = ez_period($r[0]) or refuse('no period');
            return "$p->{abbreviation} $p->{offset} daylight $p->{daylight}";
        },
        'changes' => sub {    # universal times at which a zone changes in a year
            my ($a) = @_;
            return [ map { my $p = ez_period($_); "$p->{begins} $p->{abbreviation} $p->{offset}" }
                     $tz->periods($a->{zone}, $a->{year}) ];
        },

        # ---- intervals
        'interval' => sub {
            my ($a) = @_;
            my $d = $object{ $a->{name} } ||= $root->new_delta;
            my $status = $d->parse($a->{text}, ($a->{plain} ? ('nonormalize') : ()));
            refuse('reported: ' . $d->err) if $status;
            return ez_interval($d);
        },
        'interval kind' => sub {
            my $d = $get->($_[0]{name});
            refuse('reported: ' . $d->err) if $d->err;
            my ($mode) = grep { $d->type($_) } qw(business standard);
            my ($type) = grep { $d->type($_) } qw(exact semi approx estimated);
            return "$mode $type";
        },
        'show interval' => sub { ez_interval($get->($_[0]{name})) },
        'change interval kind' => sub {
            my ($a) = @_;
            my $d = $get->($a->{name});
            $d->convert($a->{kind});
            return ez_interval($d);
        },
        'combine intervals' => sub {
            my ($a) = @_;
            my $r = $get->($a->{name})->calc($get->($a->{other}), $HOW{ $a->{how} || 'add' });
            my $v = ez_interval($r);
            $object{ $a->{into} } = $r if $a->{into};
            return $v;
        },
        'render interval' => sub {
            my ($a) = @_;
            my $d = $get->($a->{name});
            refuse('reported: ' . $d->err) if $d->err;
            return scalar $d->printf($a->{pattern});
        },
        'compare intervals' => sub {
            my ($a) = @_;
            my $r = $get->($a->{name})->cmp($get->($a->{other}));
            refuse('no result') unless defined $r;
            return { -1 => 'less', 0 => 'equal', 1 => 'greater' }->{$r};
        },

        # ---- date arithmetic
        'move' => sub {
            my ($a) = @_;
            my $r = $get->($a->{name})->calc($get->($a->{interval}), $HOW{ $a->{how} || 'add' });
            my $v = ez_date($r);
            $object{ $a->{into} } = $r if $a->{into};
            return $a->{zoned} ? join(' ', $v, $r->printf('%Z')) : $v;
        },
        'difference' => sub {
            my ($a) = @_;
            my $r = $get->($a->{name})->calc($get->($a->{other}),
                $HOW{ $a->{how} || 'add' }, $a->{mode} || 'exact');
            my $v = ez_interval($r);
            $object{ $a->{into} } = $r if $a->{into};
            return $v;
        },

        # ---- working days
        'working' => sub {
            my ($a) = @_;
            my $d = $get->($a->{name});
            refuse('reported: ' . $d->err) if $d->err;
            return $d->is_business_day($a->{clock} ? 1 : 0) ? 'yes' : 'no';
        },
        'step workdays' => sub {
            my ($a) = @_;
            my $d = $get->($a->{name});
            refuse('reported: ' . $d->err) if $d->err;
            my $method = $a->{direction} eq 'forward' ? 'next_business_day' : 'prev_business_day';
            $d->$method($a->{count}, $a->{clock} ? 1 : 0);
            return ez_date($d);
        },
        'nearest workday' => sub {
            my ($a) = @_;
            my $d = $get->($a->{name});
            refuse('reported: ' . $d->err) if $d->err;
            $d->nearest_business_day(defined $a->{prefer} ? ($a->{prefer} eq 'later' ? 1 : 0) : ());
            return ez_date($d);
        },
        'holiday names' => sub {
            my $d = $get->($_[0]{name});
            refuse('reported: ' . $d->err) if $d->err;
            my $first = $d->holiday;
            return [] unless defined $first;
            return [ $d->holiday ];
        },
        'holidays of' => sub {
            my ($a) = @_;
            my $d = $root->new_date;
            return [ map { substr(ez_date($_), 0, 10) . ' ' . join('+', $_->holiday) }
                     $d->list_holidays($a->{year}) ];
        },
        'events' => sub {    # at an instant, during a day, or between two dates
            my ($a) = @_;
            my $d = $get->($a->{name});
            my @scope = $a->{scope} eq 'instant' ? ()
                      : $a->{scope} eq 'day' ? (0) : ($get->($a->{other}));
            return [ map { ez_date($_->[0]) . ' to ' . ez_date($_->[1]) . " $_->[2]" }
                     $d->list_events(@scope) ];
        },
        'event changes' => sub {
            my ($a) = @_;
            my $d = $get->($a->{name});
            my @scope = $a->{scope} eq 'instant' ? ()
                      : $a->{scope} eq 'day' ? (0) : ($get->($a->{other}));
            return [ map { my ($at, @n) = @$_; join ' ', ez_date($at), join('+', @n) || '-' }
                     $d->list_events(@scope, 'dates') ];
        },

        # ---- recurrences
        'recurrence' => sub {
            my ($a) = @_;
            my $r = $object{ $a->{name} } = $root->new_recur;
            my $try = sub {
                my ($status) = @_;
                refuse('reported: ' . ($r->err || $status)) if $status;
            };
            $try->($r->frequency($a->{rule}));
            $try->($r->modifiers($a->{adjust})) if defined $a->{adjust};
            $try->($r->start($a->{from}, ($a->{early} ? 1 : ()))) if defined $a->{from};
            $try->($r->end($a->{to})) if defined $a->{to};
            $try->($r->basedate($a->{anchor})) if defined $a->{anchor};
            return scalar $r->frequency;
        },
        'change recurrence' => sub {
            my ($a) = @_;
            my $r = $get->($a->{name});
            my $method = { rule => 'frequency', adjust => 'modifiers', from => 'start',
                           to => 'end', anchor => 'basedate' }->{ $a->{part} };
            my $status = $r->$method($a->{value});
            refuse('reported: ' . ($r->err || $status)) if $status;
            return 'accepted';
        },
        'occurrences' => sub {
            my ($a) = @_;
            my $r = $get->($a->{name});
            my @limits = defined $a->{from} || defined $a->{to}
                ? map { my $x = $_; if (defined $x) { my $d = $root->new_date; $d->parse($x); $x = $d } $x }
                      @$a{qw(from to)}
                : ();
            push @limits, 1 if $a->{early};
            my @d = $r->dates(@limits);
            refuse('reported: ' . $r->err) if $r->err;
            return [ map { defined $_ ? ez_date($_) : 'absent' } @d ];
        },
        'occurrence' => sub {
            my ($a) = @_;
            return ez_event($get->($a->{name})->nth($a->{number}));
        },
        'following' => sub { ez_event($get->($_[0]{name})->next) },
        'preceding' => sub { ez_event($get->($_[0]{name})->prev) },

        # ---- shared settings
        'configure' => sub {
            my ($a) = @_;
            my $o = $a->{name} ? $get->($a->{name}) : $root;
            $o->config(ez_settings(map { @$_ } @{ $a->{settings} }));
            return 'accepted';
        },
        'define' => sub { $define->($_[0]{holidays}, $_[0]{events}); return 'accepted' },
    );

    my @out;
    for my $action (@{ $request->{actions} }) {
        my $handler = $do{ $action->{do} } or die "unknown action $action->{do}\n";
        my ($value, $ok, $died);
        {
            my $printed = '';
            local *STDOUT;
            open STDOUT, '>', \$printed or die $!;
            local $SIG{ALRM} = sub { die { reason => 'time limit' } };
            alarm $LIMIT;
            $ok = eval { $value = $handler->($action); 1 };
            $died = $@ unless $ok;
            alarm 0;
        }
        push @out, $ok ? { value => $value }
            : ref $died ? { refused => $died->{reason} }
            : { refused => "interrupted: $died" };
    }
    return \@out;
}

return { 'edge.session' => \&ez_session };
