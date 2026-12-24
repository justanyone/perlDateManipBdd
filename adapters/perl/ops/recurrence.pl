# Recurrences over public Date::Manip calls. One request holds a configuration
# and an ordered action list, so state lives in one process.
use strict;
use warnings;
use File::Temp ();

my %DAY = (Monday => 1, Tuesday => 2, Wednesday => 3, Thursday => 4,
           Friday => 5, Saturday => 6, Sunday => 7);
my %FIELD = ('lower bound' => 'start', 'upper bound' => 'end',
             'anchor' => 'basedate');

sub iso {
    my ($v) = @_;
    return "$1-$2-$3 $4" if $v =~ /\A(\d{4})(\d\d)(\d\d)(\d\d:\d\d:\d\d)\z/;
    return $v;
}

sub shown {
    my ($date) = @_;
    return undef unless defined $date;
    my $text = scalar $date->value('local');
    return iso($text);
}

sub config_pairs {
    my ($c) = @_;
    my %c = %$c;
    (my $now = $c{now}) =~ s/ /-/;
    my @week = split /-/, $c{'work week'};
    my @hours = split /-/, $c{'work hours'};
    my @p = (Defaults => 1, ForceDate => "$now,$c{zone}",
        Language => $c{language}, Encoding => 'ASCII', Printable => 0,
        DateFormat => ($c{'date order'} eq 'month-day' ? 'US' : 'non-US'),
        FirstDay => $DAY{ $c{'first weekday'} }, Week1ofYear => 'jan4',
        DefaultTime => $c{'omitted time'},
        WorkWeekBeg => $DAY{ $week[0] }, WorkWeekEnd => $DAY{ $week[1] },
        WorkDayBeg => $hours[0], WorkDayEnd => $hours[1], WorkDay24Hr => 0,
        EraseHolidays => 1, EraseEvents => 1);
    push @p, TomorrowFirst => ($c{'tomorrow first'} eq 'yes' ? 1 : 0)
        if exists $c{'tomorrow first'};
    push @p, RecurRange => $c{'recurrence range'} if exists $c{'recurrence range'};
    push @p, MaxRecurAttempts => $c{'maximum attempts'}
        if exists $c{'maximum attempts'};
    return @p;
}

sub session {
    my ($request) = @_;
    require Date::Manip::Recur;
    require Date::Manip::Date;
    my $root = Date::Manip::Recur->new;
    $root->config(config_pairs($request->{config}));
    my $holiday_file;
    if (@{ $request->{holidays} || [] }) {
        $holiday_file = File::Temp->new(SUFFIX => '.cnf');
        print {$holiday_file} "*Holidays\n",
            map { "$_->[0] = $_->[1]\n" } @{ $request->{holidays} };
        close $holiday_file;
        $root->config('ConfigFile', $holiday_file->filename);
    }
    my (%object, %ready);

    my $state = sub {
        my ($r) = @_;
        my ($base, $actual) = $r->basedate;
        return {
            recurrence => ($r->is_recur ? \1 : \0),
            frequency => scalar $r->frequency,
            start => shown(scalar $r->start), end => shown(scalar $r->end),
            anchor => shown($base), effective => shown($actual),
            modifiers => join(', ', $r->modifiers),
            error => scalar $r->err,
        };
    };
    my $event = sub {
        my ($r, $date, $error) = @_;
        return { event => shown($date), lookup => ($error ? "$error" : ''),
                 error => scalar $r->err };
    };
    # A carrier is how a date argument is handed over.
    my $carry = sub {
        my ($r, $value, $carrier) = @_;
        return $value unless $carrier;
        if ($carrier eq 'date value') {
            my $d = $r->new_date;
            $d->parse($value);
            return $d;
        }
        return { text => $value } if $carrier eq 'unusable value';
        die "unknown carrier $carrier\n";
    };

    my %do = (
        create => sub {
            my ($a) = @_;
            my $r = $object{ $a->{name} } = $root->new_recur(@{ $a->{args} || [] });
            return $state->($r);
        },
        derive => sub {
            my ($a) = @_;
            my $date = $root->new_date;
            $date->parse($a->{date});
            my $r = $object{ $a->{name} } = $date->new_recur($a->{text});
            my $out = $state->($r);
            $out->{source} = shown($date);
            return $out;
        },
        frequency => sub {
            my ($a) = @_;
            my $r = $object{ $a->{name} };
            my $status = $r->frequency($a->{text});
            return { status => $status, %{ $state->($r) } };
        },
        field => sub {
            my ($a) = @_;
            my $r = $object{ $a->{name} };
            my $method = $FIELD{ $a->{field} };
            my @args = ($carry->($r, $a->{value}, $a->{carrier}));
            push @args, $a->{unmodified} if defined $a->{unmodified};
            my $status = $r->$method(@args);
            return { status => $status, %{ $state->($r) } };
        },
        modifiers => sub {
            my ($a) = @_;
            my $r = $object{ $a->{name} };
            my $status = $r->modifiers(@{ $a->{values} });
            return { status => $status, %{ $state->($r) } };
        },
        parse => sub {
            my ($a) = @_;
            my $r = $object{ $a->{name} };
            my @args = @{ $a->{args} || [] };
            @args = map { defined $_ && /\Adate:(.*)\z/s
                          ? $carry->($r, $1, 'date value') : $_ } @args;
            my $status = $r->parse($a->{text}, @args);
            return { status => $status, %{ $state->($r) } };
        },
        read => sub { return $state->($object{ $_[0]{name} }) },
        nth => sub {
            my ($a) = @_;
            my $r = $object{ $a->{name} };
            return $event->($r, $r->nth($a->{index}));
        },
        next => sub {
            my $r = $object{ $_[0]{name} };
            return $event->($r, $r->next);
        },
        previous => sub {
            my $r = $object{ $_[0]{name} };
            return $event->($r, $r->prev);
        },
        dates => sub {
            my ($a) = @_;
            my $r = $object{ $a->{name} };
            my @args = @{ $a->{args} || [] };
            if ($a->{carrier}) {
                @args[0, 1] = map { $carry->($r, $_, $a->{carrier}) } @args[0, 1];
            }
            my @dates = $r->dates(@args);
            return { events => [ map { shown($_) } @dates ],
                     error => scalar $r->err };
        },
        function => sub {
            my ($a) = @_;
            my $legacy = $a->{profile} eq 'legacy';
            my $module = $legacy ? 'Date::Manip::DM5' : 'Date::Manip::DM6';
            (my $path = "$module.pm") =~ s{::}{/}g;
            require $path;
            if (!$ready{$module}++) {
                my %p = config_pairs($request->{config});
                if ($legacy) {
                    my ($now) = split /,/, $p{ForceDate};
                    %p = (IgnoreGlobalCnf => 1, PersonalCnf => '',
                        PersonalCnfPath => '', ForceDate => $now,
                        TZ => $request->{config}{zone}, Language => $p{Language},
                        DateFormat => $p{DateFormat}, Internal => 0,
                        FirstDay => $p{FirstDay}, Jan1Week1 => 0,
                        WorkWeekBeg => $p{WorkWeekBeg},
                        WorkWeekEnd => $p{WorkWeekEnd},
                        WorkDayBeg => $p{WorkDayBeg}, WorkDayEnd => $p{WorkDayEnd},
                        WorkDay24Hr => 0, TodayIsMidnight => 1, EraseHolidays => 1);
                }
                $module->can('Date_Init')->(map { "$_=$p{$_}" }
                    ($legacy ? () : ('Defaults')),
                    grep { $_ ne 'Defaults' } sort keys %p);
            }
            my @args = @{ $a->{args} };
            my $call = $module->can('ParseRecur');
            if ($a->{list}) {
                return { events => [ map { iso($_) } $call->(@args) ] };
            }
            return { value => scalar $call->(@args) };
        },
    );

    my @out;
    for my $action (@{ $request->{actions} }) {
        my $handler = $do{ $action->{do} } or die "unknown action $action->{do}\n";
        my @warned;
        my $result;
        {
            local $SIG{__WARN__} = sub { push @warned, "$_[0]"; };
            my $stdout = '';
            local *STDOUT;
            open STDOUT, '>', \$stdout or die $!;
            my $ok = eval { $result = $handler->($action); 1 };
            $result = { failed => \1, exception => "$@" } unless $ok;
            $result->{printed} = $stdout;
        }
        $result->{warned} = \@warned;
        push @out, $result;
    }
    return \@out;
}

return { 'recurrence.session' => \&session };
