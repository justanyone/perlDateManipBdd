# Zone conversion, holidays, working days and events through all three interfaces.
use strict;
use warnings;
use File::Temp ();

my @zb_settings = (
    'Language = English', 'DateFormat = US', 'WorkWeekBeg = 1', 'WorkWeekEnd = 5',
    'WorkDayBeg = 09:00', 'WorkDayEnd = 17:00', 'WorkDay24Hr = 0',
);
my @zb_current = (
    'Defaults = 1', 'ForceDate = 2040-02-28-10:20:30,Etc/UTC', @zb_settings,
    'Encoding = ASCII', 'Printable = 0', 'FirstDay = 1', 'Week1ofYear = jan4',
    'DefaultTime = midnight', 'TomorrowFirst = 0', 'EraseHolidays = 1', 'EraseEvents = 1',
);
my @zb_legacy = (@zb_settings, 'EraseHolidays = 1');

# Later settings replace earlier ones of the same name.
sub zb_write {
    my ($request) = @_;
    my $legacy = $request->{interface} eq 'legacy-text';
    my @lines = $legacy ? @zb_legacy : @zb_current;
    for my $setting (@{ $request->{settings} || [] }) {
        my ($name, $value) = @$setting;
        @lines = grep { !/^\Q$name\E =/ } @lines;
        push @lines, "$name = $value";
    }
    for my $section (qw(holidays events)) {
        push @lines, '', '*' . ucfirst $section;
        push @lines, map { "$_->[0] = $_->[1]" } @{ $request->{$section} || [] };
    }
    my $file = File::Temp->new(SUFFIX => '.conf');
    print {$file} map { "$_\n" } @lines;
    close $file;
    return $file;
}

sub zb_text {
    my ($value) = @_;
    return $value unless defined $value;
    return "$1-$2-$3 $4" if $value =~ /^(\d{4})-?(\d\d)-?(\d\d)-?(\d\d:\d\d:\d\d)$/;
    return $value;
}
sub zb_fields { return [ map { $_ + 0 } split /\D+/, $_[0] ] }
sub zb_civil { return sprintf '%04d-%02d-%02d %02d:%02d:%02d', @{ $_[0] } }

sub zb_offset {
    my ($parts) = @_;
    return undef unless defined $parts;
    my $sign = (grep { $_ < 0 } @$parts) ? '-' : '+';
    return sprintf '%s%02d:%02d:%02d', $sign, map { abs } @$parts;
}

sub zb_tz_reply {
    my ($status, $date, $offset, $dst, $abbreviation) = @_;
    return { status => $status } if $status;
    return { status => 0, result => zb_civil($date), offset => zb_offset($offset),
             dst => defined $dst ? $dst + 0 : undef, abbreviation => $abbreviation };
}

sub zb_period {
    my ($p) = @_;
    return undef unless defined $p;
    return { abbreviation => $p->[4], offset => zb_offset($p->[3]), dst => $p->[5] + 0 };
}

# ---- current-value interface (date values)

sub zb_value_date {
    my ($s, $at) = @_;
    my $date = $s->{base}->new_date;
    my $status = $date->parse($at);
    return ($date, $status);
}
sub zb_value { my ($date) = @_; return $date->err ? undef : zb_text(scalar $date->value) }

sub zb_event_record {
    my ($row) = @_;
    my ($start, $end, $name) = @$row;
    return [ zb_value($start), zb_value($end), $name ];
}
sub zb_change {
    my ($row) = @_;
    my ($when, @names) = @$row;
    return [ zb_value($when), [@names] ];
}

my %zb_value_op = (
    holiday => sub {
        my ($s, $a) = @_;
        my ($date, $status) = zb_value_date($s, $a->{at});
        my @labels = $date->holiday;
        my $first = $date->holiday;
        return { holiday => defined $first ? JSON::PP::true : JSON::PP::false,
                 labels => defined $first ? \@labels : [], first => $first };
    },
    'working' => sub {
        my ($s, $a) = @_;
        my ($date, $status) = zb_value_date($s, $a->{at});
        my $working = $date->is_business_day($a->{check_time});
        return { parse_status => $status, working => $working, error => scalar $date->err };
    },
    next => sub {
        my ($s, $a) = @_;
        my ($date) = zb_value_date($s, $a->{at});
        $date->next_business_day($a->{offset}, $a->{check_time});
        return zb_value($date);
    },
    previous => sub {
        my ($s, $a) = @_;
        my ($date) = zb_value_date($s, $a->{at});
        $date->prev_business_day($a->{offset}, $a->{check_time});
        return zb_value($date);
    },
    nearest => sub {
        my ($s, $a) = @_;
        my ($date) = zb_value_date($s, $a->{at});
        $date->nearest_business_day($a->{later});
        return zb_value($date);
    },
    'list-holidays' => sub {
        my ($s, $a) = @_;
        my $date = $s->{base}->new_date;
        $date->parse($a->{at}) if defined $a->{at};
        return [ map { { date => zb_value($_), labels => [ $_->holiday ] } }
                 $date->list_holidays(@{ $a->{arguments} || [] }) ];
    },
    'events' => sub {
        my ($s, $a) = @_;
        my ($date) = zb_value_date($s, $a->{at});
        if ($a->{span} eq 'instant') {
            return [ map { zb_change($_) } $date->list_events('dates') ] if $a->{changes};
            return [ map { zb_event_record($_) } $date->list_events ];
        }
        my $other = 0;
        ($other) = zb_value_date($s, $a->{end}) if $a->{span} eq 'interval';
        return [ map { zb_change($_) } $date->list_events($other, 'dates') ] if $a->{changes};
        return [ map { zb_event_record($_) } $date->list_events($other) ];
    },
    'bad-event-request' => sub {
        my ($s, $a) = @_;
        my ($date) = zb_value_date($s, $a->{at});
        my $reply = $date->list_events(@{ $a->{arguments} });
        return $reply;
    },
    'change-zone' => sub {
        my ($s, $a) = @_;
        my ($date) = zb_value_date($s, $a->{at});
        my $status = $date->convert($a->{to});
        return { status => $status, error => scalar $date->err, result => zb_value($date),
                 stored => $status ? undef : zb_text(scalar $date->value) };
    },
    'convert' => sub {
        my ($s, $a) = @_;
        my @args = (zb_fields($a->{at}), $a->{from}, $a->{to});
        push @args, $a->{dst} if defined $a->{dst};
        return zb_tz_reply($s->{base}->tz->convert(@args));
    },
    'convert-wrapper' => sub {
        my ($s, $a) = @_;
        my $method = { 'to-utc' => 'convert_to_gmt', 'from-utc' => 'convert_from_gmt',
                       'to-local' => 'convert_to_local',
                       'from-local' => 'convert_from_local' }->{ $a->{wrapper} };
        my $at = $a->{as_text} ? $a->{at} : zb_fields($a->{at});
        return zb_tz_reply($s->{base}->tz->$method($at, @{ $a->{arguments} }));
    },
    'resolve' => sub {
        my ($s, $a) = @_;
        return scalar $s->{base}->tz->zone($a->{name});
    },
    'alias' => sub {
        my ($s, $a) = @_;
        return $s->{base}->tz->define_alias($a->{name}, $a->{zone});
    },
    'abbrev-preference' => sub {
        my ($s, $a) = @_;
        my @reply = $s->{base}->tz->define_abbrev($a->{name}, $a->{zone});
        return \@reply;
    },
    'offset-preference' => sub {
        my ($s, $a) = @_;
        my @reply = $s->{base}->tz->define_offset($a->{name}, $a->{zone});
        return \@reply;
    },
    'current-zone' => sub {
        my ($s, $a) = @_;
        return $s->{base}->tz->curr_zone($a->{rediscover});
    },
    'discovery' => sub {
        my ($s, $a) = @_;
        $s->{base}->tz->curr_zone_methods(@{ $a->{methods} });
        return 'applied';
    },
    'period' => sub {
        my ($s, $a) = @_;
        my @reply = $s->{base}->tz->date_period(zb_fields($a->{at}), $a->{zone}, 1, $a->{dst});
        return zb_period($reply[0]);
    },
    'period-starts' => sub {
        my ($s, $a) = @_;
        return [ map { [ zb_civil($_->[0]), $_->[4], zb_offset($_->[3]) ] }
                 $s->{base}->tz->periods($a->{zone}, $a->{year}) ];
    },
    'stored-error' => sub {
        my ($s, $a) = @_;
        my ($date, $status) = zb_value_date($s, $a->{at});
        return { parse_status => $status, error => scalar $date->err };
    },
    'parse' => sub {
        my ($s, $a) = @_;
        my ($date, $status) = zb_value_date($s, $a->{at});
        return { status => $status, result => zb_value($date) };
    },
    'configure' => sub {
        my ($s, $a) = @_;
        $s->{base}->config(@{ $a->{arguments} });
        return 'applied';
    },
    'unset-value' => sub {
        my ($s, $a) = @_;
        my $date = $s->{base}->new_date;
        my $method = $a->{method};
        my $reply = $date->$method(@{ $a->{arguments} || [] });
        return $reply;
    },
);

# ---- current-text and legacy-text interfaces (functions on text)

sub zb_call {
    my ($s, $name, @args) = @_;
    no strict 'refs';
    my $code = "Date::Manip::$s->{module}::$name";
    return &$code(@args);
}
sub zb_pairs {
    my ($reply) = @_;
    my @out;
    if (@$reply && ref $reply->[0] eq 'ARRAY') {    # legacy: full records
        return [ map { [ zb_text($_->[0]), zb_text($_->[1]), $_->[2] ] } @$reply ];
    }
    my @copy = @$reply;
    while (@copy) {
        my ($when, $names) = splice @copy, 0, 2;
        push @out, [ zb_text($when), $names ];
    }
    return \@out;
}

my %zb_text_op = (
    holiday => sub {
        my ($s, $a) = @_;
        my @labels = zb_call($s, 'Date_IsHoliday', $a->{at});
        my $first = scalar zb_call($s, 'Date_IsHoliday', $a->{at});
        @labels = () unless defined $first;
        return { holiday => defined $first ? JSON::PP::true : JSON::PP::false,
                 labels => \@labels, first => $first };
    },
    working => sub {
        my ($s, $a) = @_;
        return { working => scalar zb_call($s, 'Date_IsWorkDay', $a->{at}, $a->{check_time}) };
    },
    next => sub {
        my ($s, $a) = @_;
        return zb_text(scalar zb_call($s, 'Date_NextWorkDay', $a->{at}, $a->{offset}, $a->{check_time}));
    },
    previous => sub {
        my ($s, $a) = @_;
        return zb_text(scalar zb_call($s, 'Date_PrevWorkDay', $a->{at}, $a->{offset}, $a->{check_time}));
    },
    nearest => sub {
        my ($s, $a) = @_;
        my @args = ($a->{at});
        push @args, $a->{later} if defined $a->{later};
        return zb_text(scalar zb_call($s, 'Date_NearestWorkDay', @args));
    },
    events => sub {
        my ($s, $a) = @_;
        my @args = ($a->{at});
        if ($a->{span} eq 'day') { push @args, 0 }
        elsif ($a->{span} eq 'interval') { push @args, $a->{end} }
        push @args, $a->{total} if defined $a->{total};
        my $reply = scalar zb_call($s, 'Events_List', @args);
        return undef unless defined $reply;
        if (ref $reply eq 'HASH') {
            return { map { my $k = $_; my $v = $reply->{$k}; ($k => "$v") } keys %$reply };
        }
        return zb_pairs($reply);
    },
    'convert-text' => sub {
        my ($s, $a) = @_;
        my $at = $a->{at};
        $at = zb_call($s, 'ParseDate', $at) if $s->{module} eq 'DM5' && !$a->{raw};
        return zb_text(scalar zb_call($s, 'Date_ConvTZ', $at, $a->{from}, $a->{to},
                                      $s->{module} eq 'DM5' ? (2) : ()));
    },
    'current-zone' => sub { my ($s) = @_; return scalar zb_call($s, 'Date_TimeZone') },
    'configure' => sub {
        my ($s, $a) = @_;
        zb_call($s, 'Date_Init', @{ $a->{arguments} });
        return 'applied';
    },
    'environment' => sub {
        my ($s, $a) = @_;
        my ($name, $value) = @{ $a->{arguments} };
        if (defined $value) { $ENV{$name} = $value } else { delete $ENV{$name} }
        return 'applied';
    },
    'program-zone' => sub {
        my ($s, $a) = @_;
        $main::TZ = $a->{value};
        return 'applied';
    },
    'raw-convert' => sub {
        my ($s, $a) = @_;
        return zb_text(scalar zb_call($s, 'Date_ConvTZ', @{ $a->{arguments} }));
    },
    'raw-events' => sub {
        my ($s, $a) = @_;
        my $reply = scalar zb_call($s, 'Events_List', @{ $a->{arguments} });
        return defined $reply ? zb_pairs($reply) : undef;
    },
    'erase-holidays' => sub {
        my ($s) = @_;
        zb_call($s, 'EraseHolidays');
        return 'applied';
    },
);

return {
    'calendar.session' => sub {
        my ($request) = @_;
        my $interface = $request->{interface};
        my $file = zb_write($request);
        my %s;
        my $table;
        if ($interface eq 'current-value') {
            require Date::Manip::Date;
            $s{base} = Date::Manip::Date->new;
            $s{base}->config(ConfigFile => "$file");
            $table = \%zb_value_op;
        } else {
            $s{module} = $interface eq 'current-text' ? 'DM6' : 'DM5';
            no warnings;
            require "Date/Manip/$s{module}.pm";
            if ($s{module} eq 'DM6') {
                zb_call(\%s, 'Date_Init', 'Defaults=1', "ConfigFile=$file");
            } else {
                zb_call(\%s, 'Date_Init', "GlobalCnf=$file", 'ForceDate=2040-02-28-10:20:30',
                        'TZ=Etc/UTC', 'PersonalCnf=', 'PersonalCnfPath=');
            }
            $table = \%zb_text_op;
        }
        my @out;
        for my $action (@{ $request->{actions} }) {
            my $op = $table->{ $action->{do} } or die "unknown action $action->{do}\n";
            my $value;
            if (eval { $value = $op->(\%s, $action); 1 }) {
                push @out, { value => $value };
            } else {
                push @out, { interrupted => "$@" };
            }
        }
        return \@out;
    },
};
