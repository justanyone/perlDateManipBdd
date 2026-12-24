# Interval and date arithmetic over public Date::Manip calls. One request holds
# a configuration and an ordered action list, so state lives in one process.
use strict;
use warnings;
use File::Temp ();

my %FIELD = (year => 'y', month => 'M', week => 'w', day => 'd',
             hour => 'h', minute => 'm', second => 's');
my %DAY = (Monday => 1, Tuesday => 2, Wednesday => 3, Thursday => 4,
           Friday => 5, Saturday => 6, Sunday => 7);
my %SUBTRACT = (no => 0, yes => 1, inverse => 2);

sub iso {
    my ($v) = @_;
    return $v unless defined $v;
    return "$1-$2-$3 $4" if $v =~ /\A(\d{4})(\d\d)(\d\d)(\d\d:\d\d:\d\d)\z/;
    return $v;
}

sub civil {    # "YYYY-MM-DD[ HH:MM:SS]" to a field list
    return [ map { $_ + 0 } split /[- :]+/, $_[0] ];
}

sub civil_text {
    my ($f) = @_;
    return undef unless $f;
    my @f = @$f;
    my $t = sprintf '%04d-%02d-%02d', @f[0 .. 2];
    $t .= sprintf ' %02d:%02d:%02d', @f[3 .. 5] if @f > 3;
    return $t;
}

sub numbers { return [ map { $_ + 0 } split /:/, $_[0] ] }

sub config_pairs {
    my ($c) = @_;
    my %c = %$c;
    my @p = ('Defaults', 1);
    push @p, 'ForceDate', do { (my $n = $c{now}) =~ s/ /-/; "$n,$c{zone}" };
    push @p, 'Language', $c{language}, 'Encoding', 'ASCII', 'Printable', 0;
    push @p, 'DateFormat', $c{'date order'} eq 'month-day' ? 'US' : 'non-US';
    push @p, 'FirstDay', $DAY{ $c{'first weekday'} }, 'Week1ofYear', 'jan4';
    push @p, 'DefaultTime', $c{'omitted time'};
    my @week = split /-/, $c{'work week'};
    push @p, 'WorkWeekBeg', $DAY{ $week[0] }, 'WorkWeekEnd', $DAY{ $week[1] };
    my @hours = split /-/, $c{'work hours'};
    push @p, 'WorkDayBeg', $hours[0], 'WorkDayEnd', $hours[1];
    push @p, 'WorkDay24Hr', $c{'all-day work'} eq 'yes' ? 1 : 0;
    push @p, 'TomorrowFirst', $c{'tomorrow first'} eq 'yes' ? 1 : 0
        if exists $c{'tomorrow first'};
    push @p, 'EraseHolidays', 1, 'EraseEvents', 1;
    return @p;
}

sub session {
    my ($request) = @_;
    require Date::Manip::Date;
    require Date::Manip::Delta;
    require Date::Manip::Base;
    my $root = Date::Manip::Date->new;
    $root->config(config_pairs($request->{config}));
    my $holiday_file;
    if (@{ $request->{holidays} || [] }) {
        $holiday_file = File::Temp->new(SUFFIX => '.cnf');
        print {$holiday_file} "*Holidays\n",
            map { "$_->[0] = $_->[1]\n" } @{ $request->{holidays} };
        close $holiday_file;
        $root->config('ConfigFile', $holiday_file->filename);
    }
    my %object;
    my $base;
    my %legacy_ready;

    my $snapshot = sub {
        my ($o) = @_;
        return { kind => 'none' } unless $o;
        if ($o->is_delta) {
            my $error = $o->err;
            my $text = $o->value;
            my @list = $o->value;
            my %type = map { $_ => ($o->type($_) ? \1 : \0) }
                qw(exact semi approx estimated standard business);
            my ($mode) = grep { $o->type($_) } qw(standard business);
            my ($kind) = grep { $o->type($_) } qw(exact semi approx estimated);
            return { kind => 'interval', ok => ($error ? \0 : \1),
                     error => $error, value => $text,
                     fields => join(':', @list), input => $o->input,
                     mode => $mode, type => $kind, is => \%type };
        }
        my $error = $o->err;
        # Reading a failed date replaces its error, so do not read one.
        my $value = $error ? '' : $o->value;
        return { kind => 'date', ok => ($error ? \0 : \1), error => $error,
                 value => iso($value) };
    };
    my $make = sub {
        my ($kind) = @_;
        return $kind eq 'interval' ? $root->new_delta : $root->new_date;
    };

    my %do = (
        date => sub {
            my ($a) = @_;
            my $o = $object{ $a->{name} } = $root->new_date;
            my $status = $o->parse($a->{text});
            return { status => $status, %{ $snapshot->($o) } };
        },
        interval => sub {
            my ($a) = @_;
            my $o = $object{ $a->{name} } = $root->new_delta;
            my $status = 0;
            $status = $o->parse($a->{text}, @{ $a->{args} || [] })
                if defined $a->{text};
            return { status => $status, %{ $snapshot->($o) } };
        },
        construct => sub {
            my ($a) = @_;
            my $o = $object{ $a->{name} } = $root->new_delta(@{ $a->{args} });
            return $snapshot->($o);
        },
        reconfigure => sub {
            my ($a) = @_;
            my $o = $object{ $a->{name} };
            $o->config(@{ $a->{args} });
            return $snapshot->($o);
        },
        read => sub { return $snapshot->($object{ $_[0]{name} }) },
        read_value => sub {
            my ($a) = @_;
            my $o = $object{ $a->{name} };
            my $text = $o->value;
            my @list = $o->value;
            return { value => iso($text), count => scalar @list,
                     fields => join(':', @list), error => $o->err };
        },
        set => sub {
            my ($a) = @_;
            my $o = $object{ $a->{name} };
            my @args = @{ $a->{args} };
            if (ref $args[0] eq 'HASH') {
                my %opt = map { ($FIELD{$_} || $_) => $args[0]{$_} }
                    keys %{ $args[0] };
                @args = (\%opt);
            } else {
                $args[0] = $FIELD{ $args[0] } || $args[0];
            }
            my $status = $o->set(@args);
            return { status => $status, %{ $snapshot->($o) } };
        },
        convert => sub {
            my ($a) = @_;
            my $o = $object{ $a->{name} };
            $o->convert($a->{to});
            return $snapshot->($o);
        },
        compare => sub {
            my ($a) = @_;
            my $right = $a->{raw_right} ? $a->{right} : $object{ $a->{right} };
            my $r = $object{ $a->{left} }->cmp($right);
            return { result => $r };
        },
        render => sub {
            my ($a) = @_;
            my $o = $object{ $a->{name} };
            my @list = $o->printf(@{ $a->{patterns} });
            my $scalar = $o->printf(@{ $a->{patterns} });
            return { list => \@list, scalar => $scalar };
        },
        calculate => sub {
            my ($a) = @_;
            my @tail = @{ $a->{args} || [] };
            my $left = $object{ $a->{left} };
            my $right = $a->{raw_right} ? $a->{right} : $object{ $a->{right} };
            my $answer = $left->calc($right, @tail);
            $object{ $a->{name} } = $answer if $answer;
            my $out = $snapshot->($answer);
            $out->{left_error} = $left->err;
            return $out;
        },
        business_check => sub {
            my ($a) = @_;
            my $o = $object{ $a->{name} };
            my $r = $o->is_business_day($a->{check_time} ? 1 : 0);
            return { answer => (defined $r ? ($r ? 'yes' : 'no') : undef),
                     error => $o->err };
        },
        business_move => sub {
            my ($a) = @_;
            my $o = $object{ $a->{name} };
            my $method = { next => 'next_business_day',
                           previous => 'prev_business_day',
                           nearest => 'nearest_business_day' }->{ $a->{way} };
            my @r = $o->$method(@{ $a->{args} });
            my $out = $snapshot->($o);
            $out->{returned} = scalar(grep { defined } @r);
            return $out;
        },
        civil => sub {
            my ($a) = @_;
            $base ||= $root->base;
            my @x = @{ $a->{operands} };
            my $sub = $SUBTRACT{ $a->{subtract} || 'no' };
            my $fn = $a->{function};
            if ($fn eq 'difference') {
                my $r = $base->calc_date_date(civil($x[0]), civil($x[1]));
                return { value => join(':', @$r) };
            }
            if ($fn eq 'combine') {
                my $r = $base->calc_time_time(numbers($x[0]), numbers($x[1]), $sub);
                return { value => join(':', @$r) };
            }
            if ($fn eq 'add days') {
                return { value => civil_text($base->calc_date_days(
                    civil($x[0]), $x[1] + 0, $sub)) };
            }
            if ($fn eq 'add interval') {
                return { value => civil_text($base->calc_date_delta(
                    civil($x[0]), numbers($x[1]), $sub)) };
            }
            if ($fn eq 'add clock') {
                return { value => civil_text($base->calc_date_time(
                    civil($x[0]), numbers($x[1]), $sub)) };
            }
            die "unknown civil function $fn\n";
        },
        function => sub {
            my ($a) = @_;
            my $legacy = $a->{profile} eq 'legacy';
            my $module = $legacy ? 'Date::Manip::DM5' : 'Date::Manip::DM6';
            (my $path = "$module.pm") =~ s{::}{/}g;
            require $path;
            if (!$legacy_ready{$module}++) {
                my @p = config_pairs($request->{config});
                if ($legacy) {
                    my %p = @p;
                    my ($now) = split /,/, $p{ForceDate};
                    my @dm5 = (IgnoreGlobalCnf => 1, PersonalCnf => '',
                        PersonalCnfPath => '', ForceDate => $now,
                        TZ => $request->{config}{zone}, Language => $p{Language},
                        DateFormat => $p{DateFormat}, Internal => 0,
                        FirstDay => $p{FirstDay}, Jan1Week1 => 0,
                        WorkWeekBeg => $p{WorkWeekBeg}, WorkWeekEnd => $p{WorkWeekEnd},
                        WorkDayBeg => $p{WorkDayBeg}, WorkDayEnd => $p{WorkDayEnd},
                        WorkDay24Hr => $p{WorkDay24Hr}, TodayIsMidnight => 1,
                        EraseHolidays => 1);
                    my @init;
                    while (my ($k, $v) = splice @dm5, 0, 2) { push @init, "$k=$v" }
                    $module->can('Date_Init')->(@init);
                } else {
                    my @init;
                    while (my ($k, $v) = splice @p, 0, 2) { push @init, "$k=$v" }
                    $module->can('Date_Init')->(@init);
                }
            }
            my @args = @{ $a->{args} };
            my $call = sub { return $module->can($_[0]) };
            if ($a->{function} eq 'calculate') {
                my $errref = $a->{want_status};
                my $status = '';
                splice @args, 2, 0, \$status if $errref;
                my $value = $call->('DateCalc')->(@args);
                return { value => iso($value), status => "$status" };
            }
            if ($a->{function} eq 'parse interval') {
                my $first = $args[0];
                if ($a->{carrier} && $a->{carrier} eq 'word list') {
                    $first = [ split / /, $args[0] ];
                    $args[0] = $first;
                } elsif ($a->{carrier} && $a->{carrier} eq 'text reference') {
                    my $copy = $args[0];
                    $args[0] = \$copy;
                } elsif ($a->{carrier} && $a->{carrier} eq 'record') {
                    $args[0] = {};
                }
                my $value = $call->('ParseDateDelta')->(@args);
                return { value => $value,
                         rest => ref $args[0] eq 'ARRAY' ? join(' ', @{ $args[0] }) : undef };
            }
            if ($a->{function} eq 'format interval') {
                my @each = $call->('Delta_Format')->(@args);
                my $joined = $call->('Delta_Format')->(@args);
                return { list => \@each, scalar => $joined };
            }
            die "unknown function $a->{function}\n";
        },
    );

    my @out;
    for my $action (@{ $request->{actions} }) {
        my $handler = $do{ $action->{do} } or die "unknown action $action->{do}\n";
        my @warned;
        my $result;
        {
            my $outer = $SIG{__WARN__};
            local $SIG{__WARN__} = sub { push @warned, "$_[0]"; };
            my $stdout = '';
            # Some compatibility routes print their complaint.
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

return { 'arithmetic.session' => \&session };
