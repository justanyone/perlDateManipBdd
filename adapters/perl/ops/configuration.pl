use strict;
use warnings;
use Cwd ();
use File::Temp ();
use Date::Manip::Date;

(my $lib = $INC{'Date/Manip/Date.pm'}) =~ s{Date/Manip/Date\.pm\z}{};

# Warnings of one call, with the library location made neutral.
my $capture = sub {
    my ($call) = @_;
    my (@warnings, $value, $ok);
    {
        local $SIG{__WARN__} = sub {
            (my $w = "$_[0]") =~ s/\Q$lib\E/<lib>\//g;
            $w =~ s/, <STDIN> line \d+//;
            push @warnings, $w;
        };
        $ok = eval { $value = $call->(); 1 };
    }
    return ($value, \@warnings, $ok ? undef : "$@");
};
# Neutral diagnostic classes; portable steps never see the text.
my $class_of = sub {
    my ($text) = @_;
    return 'deprecated-setting' if $text =~ /deprecated/;
    return 'missing-file'       if $text =~ /file doesn't exist/;
    return 'unreadable-file'    if $text =~ /file not readable|unable to open/;
    return 'invalid-zone'       if $text =~ /invalid zone/;
    return 'unknown-section'    if $text =~ /unknown section/;
    return 'unknown-setting'    if $text =~ /invalid config variable/;
    return 'needs-zone-service' if $text =~ /requires TZ module/;
    return 'invalid-language'   if $text =~ /\[language\] invalid/;
    return 'invalid-setting'    if $text =~ /ERROR:/;
    return 'other';
};
my $classes = sub { return [ map { $class_of->($_) } @_ ] };

my $civil = sub {
    my ($value) = @_;
    return '' if !defined $value || $value eq '';
    return "$1-$2-$3 $4" if $value =~ /^(\d{4})(\d\d)(\d\d)(\d\d:\d\d:\d\d)$/;
    return $value;
};
my $object = sub {
    my (@settings) = @_;
    my $date = Date::Manip::Date->new;
    $date->config(map { @$_ } @settings) if @settings;
    return $date;
};
# Parse and report either the civil value or the rejection.
my $parse = sub {
    my ($date, $text) = @_;
    return { rejected => JSON::PP::true } if $date->parse($text);
    return { value => $civil->(scalar $date->value) };
};

# One action of a session on a configurable object.
my $act;
$act = sub {
    my ($state, $action) = @_;
    my ($verb, @args) = @$action;
    my $date = $state->{date};
    if ($verb eq 'set') {
        my (undef, $warnings, $died) = $capture->(sub { $date->config(@args) });
        return { diagnostics => $classes->(@$warnings), failed => $died ? 1 : 0,
                 native => [ @$warnings, $died ? $died : () ] };
    }
    if ($verb eq 'get') {
        my @value;
        my (undef, $warnings) = $capture->(sub { @value = $date->get_config(@args) });
        return { values => \@value, diagnostics => $classes->(@$warnings) };
    }
    if ($verb eq 'names') {
        return [ $date->get_config ];
    }
    if ($verb eq 'parse') {
        my ($result, $warnings) = $capture->(sub { $parse->($date->new_date, $args[0]) });
        return $result;
    }
    if ($verb eq 'format') {
        my $value = $date->new_date;
        $value->parse($args[0]) and die "cannot parse $args[0]\n";
        return { text => scalar $value->printf($args[1]) };
    }
    if ($verb eq 'value') {
        my $value = $date->new_date;
        $value->parse($args[0]) and die "cannot parse $args[0]\n";
        return { text => scalar $value->value };
    }
    if ($verb eq 'week') {
        my $value = $date->new_date;
        $value->parse($args[0]) and die "cannot parse $args[0]\n";
        return { number => scalar $value->week_of_year($args[1]) };
    }
    if ($verb eq 'is-business-day') {
        my $value = $date->new_date;
        $value->parse($args[0]) and die "cannot parse $args[0]\n";
        return { answer => $value->is_business_day($args[1] // 0) ? 1 : 0 };
    }
    if ($verb eq 'next-business-day') {
        my $value = $date->new_date;
        $value->parse($args[0]) and die "cannot parse $args[0]\n";
        $value->next_business_day($args[1]);
        return { value => $civil->(scalar $value->value) };
    }
    if ($verb eq 'nearest-business-day') {
        my $value = $date->new_date;
        $value->parse($args[0]) and die "cannot parse $args[0]\n";
        $value->nearest_business_day;
        return { value => $civil->(scalar $value->value) };
    }
    if ($verb eq 'holiday') {
        my $value = $date->new_date;
        $value->parse($args[0]) and die "cannot parse $args[0]\n";
        my @names = $value->holiday;
        return { names => [ grep { defined } @names ] };
    }
    if ($verb eq 'events') {
        my $value = $date->new_date;
        $value->parse($args[0]) and die "cannot parse $args[0]\n";
        my @list = $value->list_events(0);
        return { names => [ map { $_->[2] } @list ] };
    }
    if ($verb eq 'recurrence') {
        my $recur = $date->new_recur;
        my (undef, $warnings) = $capture->(sub { $recur->parse(@args) });
        my @dates;
        my (undef, $more) = $capture->(sub { @dates = $recur->dates });
        return { values => [ map { $civil->(scalar $_->value) } grep { ref } @dates ],
                 error => $recur->err ? 1 : 0 };
    }
    if ($verb eq 'now') {
        my $value = $date->new_date;
        $value->parse('now') and die "cannot parse now\n";
        return { text => scalar $value->printf($args[0]) };
    }
    die "unknown action $verb\n";
};

# Run a session in a fresh directory holding the named files.
my $in_directory = sub {
    my ($files, $call) = @_;
    my $home = Cwd::getcwd();
    my $dir  = File::Temp->newdir;
    chdir "$dir" or die "chdir: $!\n";
    for my $name (sort keys %$files) {
        next if $name eq ':unreadable';
        if ($name =~ m{\A(.*)/}) { mkdir $1 }
        open my $fh, '>:encoding(UTF-8)', $name or die "write $name: $!\n";
        print {$fh} $files->{$name};
        close $fh;
    }
    chmod 0, $_ for @{ $files->{':unreadable'} // [] };
    my @result = eval { $call->() };
    my $error = $@;
    chdir $home or die "chdir: $!\n";
    die $error if $error;
    return $result[0];
};

# The services and values a configuration request can be sent to.
my $receiver = sub {
    my ($kind) = @_;
    if ($kind eq 'calendar service') {
        require Date::Manip::Base;
        return Date::Manip::Base->new;
    }
    if ($kind eq 'zone service') {
        require Date::Manip::TZ;
        return Date::Manip::TZ->new;
    }
    my $date = Date::Manip::Date->new;
    return $date                if $kind eq 'date value';
    return $date->new_delta     if $kind eq 'duration value';
    return $date->new_recur     if $kind eq 'recurrence value';
    die "unknown receiver $kind\n";
};

# Ways of constructing a value or a service, with the setting each one sees.
my $construct = sub {
    my ($route) = @_;
    require Date::Manip::Base;
    require Date::Manip::TZ;
    require Date::Manip::Delta;
    require Date::Manip::Recur;
    my $opts = [ DateFormat => 'non-US' ];
    my $source = Date::Manip::Date->new;
    my $base = Date::Manip::Base->new;
    my $zones = Date::Manip::TZ->new;
    my %routes = (
        'calendar service from calendar service'      => sub { $base->new_config },
        'calendar service copied and changed'         => sub { Date::Manip::Base->new($base, $opts) },
        'calendar service copied unchanged'           => sub { Date::Manip::Base->new($base) },
        'zone service from nothing with settings'     => sub { Date::Manip::TZ->new($opts) },
        'zone service from calendar service'          => sub { Date::Manip::TZ->new($base) },
        'zone service copied'                         => sub { Date::Manip::TZ->new($zones) },
        'zone service copied and changed'             => sub { Date::Manip::TZ->new($zones, $opts) },
        'date value with a stray argument'            => sub { Date::Manip::Date->new(undef, undef, 'stray') },
        'date value from calendar service'            => sub { Date::Manip::Date->new($base) },
        'date value from zone service'                => sub { Date::Manip::Date->new($zones) },
        'date value from zone service and changed'    => sub { Date::Manip::Date->new($zones, $opts) },
        'date value from a date value'                => sub { $source->new_date },
        'date value with settings'                    => sub { Date::Manip::Date->new($opts) },
        'date value with a new configuration'         => sub { $source->new_config },
        'duration value with settings'                => sub { Date::Manip::Delta->new($opts) },
        'recurrence value with settings'              => sub { Date::Manip::Recur->new($opts) },
        'duration value from a date value'            => sub { $source->new_delta },
        'recurrence value from a date value'          => sub { $source->new_recur },
    );
    my $make = $routes{$route} or die "unknown route $route\n";
    local $SIG{__WARN__} = sub { };
    my $made = $make->();
    return { order => scalar $made->get_config('dateformat'),
             source_order => scalar $source->get_config('dateformat'),
             has_calendar => ($made->base ? 1 : 0),
             has_zones => ($made->tz ? 1 : 0),
             version => $made->version,
             versions => [ scalar $made->version(1) ] };
};

# A session of the older backend: settings, then queries.
my $legacy_query = sub {
    my ($verb, @args) = @{ $_[0] };
    return Date::Manip::DM5::ParseDate($args[0])              if $verb eq 'parse';
    return Date::Manip::DM5::UnixDate(@args)                  if $verb eq 'format';
    return Date::Manip::DM5::ParseDateDelta($args[0])         if $verb eq 'duration';
    return Date::Manip::DM5::Date_IsWorkDay(@args)            if $verb eq 'workday';
    return scalar Date::Manip::DM5::Date_IsHoliday($args[0])  if $verb eq 'holiday';
    return Date::Manip::DM5::Date_WeekOfYear(@args)           if $verb eq 'week';
    return Date::Manip::DM5::DateCalc(@args)                  if $verb eq 'calculate';
    return Date::Manip::DM5::DateManipVersion()               if $verb eq 'version';
    if ($verb eq 'settings') {
        # In list context the initialiser reports its current settings.
        my @all = Date::Manip::DM5::Date_Init();
        my %wanted = map { $_ => 1 } @args;
        return [ @all[0 .. 3], grep { /\A([^=]*)=/ && $wanted{$1} } sort @all[4 .. $#all] ];
    }
    if ($verb eq 'trace') {
        # With tracing switched on the older backend prints the routines it enters.
        my $printed = '';
        my $value;
        {
            local *STDOUT;
            open STDOUT, '>', \$printed or die $!;
            Date::Manip::DM5::Date_Init('Debug=trace');
            $value = Date::Manip::DM5::ParseDate($args[0]);
            Date::Manip::DM5::Date_WeekOfYear(1, 9, 2040, 1);
            Date::Manip::DM5::Date_Init('Debug=');
        }
        my %seen = map { /\ADEBUG: (\w+)/ ? ($1 => 1) : () } split /\n/, $printed;
        return [ $value, grep { $seen{$_} } @args[ 1 .. $#args ] ];
    }
    if ($verb eq 'erase-holidays') { Date::Manip::DM5::EraseHolidays(); return 'erased' }
    die "unknown query $verb\n";
};

return {
    'config.legacy-session' => sub {
        my ($request) = @_;
        return $in_directory->($request->{files} // {}, sub {
            local $ENV{HOME} = Cwd::getcwd();
            my @warnings;
            local $SIG{__WARN__} = sub { push @warnings, "$_[0]" };
            require Date::Manip::DM5;
            my $ok = eval { Date::Manip::DM5::Date_Init(@{ $request->{settings} }); 1 };
            if (!$ok) {
                my ($line) = split /\n/, "$@";
                return { refused => $line };
            }
            if ($request->{again}) {
                Date::Manip::DM5::Date_Init(@$_) for @{ $request->{again} };
            }
            return { answers => [ map { $legacy_query->($_) } @{ $request->{queries} } ] };
        });
    },
    'config.receiver' => sub {
        my ($request) = @_;
        return $in_directory->($request->{files} // {}, sub {
            my $object = $receiver->($request->{receiver});
            my (undef, $warnings) = $capture->(sub {
                $object->config(map { @$_ } @{ $request->{settings} });
            });
            my @read;
            my (undef, $more) = $capture->(sub {
                @read = map { scalar $object->get_config($_) } @{ $request->{read} };
            });
            return { diagnostics => $classes->(@$warnings), values => \@read };
        });
    },
    'config.construct' => sub {
        my ($request) = @_;
        return $construct->($request->{route});
    },
    # The older functional interface of the current library.
    'config.functional' => sub {
        my ($request) = @_;
        return $in_directory->($request->{files} // {}, sub {
            require Date::Manip::DM6;
            my ($status, $parsed);
            my (undef, $warnings) = $capture->(sub {
                $status = Date::Manip::DM6::Date_Init(@{ $request->{settings} });
                $parsed = Date::Manip::DM6::ParseDate($request->{text});
            });
            return { status => $status ? 1 : 0, parsed => $civil->($parsed),
                     warnings => scalar @$warnings,
                     version => Date::Manip::DM6::DateManipVersion() };
        });
    },
    'config.session' => sub {
        my ($request) = @_;
        return $in_directory->($request->{files} // {}, sub {
            my %state = (date => $object->(@{ $request->{profile} }));
            return [ map { $act->(\%state, $_) } @{ $request->{actions} } ];
        });
    },
    # Apply typed settings to a fresh object and read names back.
    'config.apply-current' => sub {
        my ($request) = @_;
        my $date = $object->(@{ $request->{profile} });
        my ($value, $warnings) = $capture->(sub {
            return scalar $date->config(map { @$_ } @{ $request->{settings} });
        });
        my @stored;
        $capture->(sub {
            @stored = map { [ $_, scalar $date->get_config($_) ] } @{ $request->{read} };
        });
        return { applied => $value, stored => \@stored,
                 diagnostics => $classes->(@$warnings), native => $warnings };
    },
    'config.apply-legacy' => sub {
        my ($request) = @_;
        my ($value, $setup, $died);
        $capture->(sub {
            require Date::Manip::DM5;
            Date::Manip::DM5::Date_Init(map { "$_->[0]=$_->[1]" } @{ $request->{profile} });
        });
        ($value, my $warnings, $died) = $capture->(sub {
            return scalar Date::Manip::DM5::Date_Init(
                map { "$_->[0]=$_->[1]" } @{ $request->{settings} });
        });
        die $died if $died;
        return { applied => $value, diagnostics => $classes->(@$warnings) };
    },
    'config.lifecycle' => sub {
        my ($request) = @_;
        my $spec = $request->{request};
        my $date = $object->(@{ $request->{profile} });
        my $operation = $spec->{operation};
        if ($operation eq 'read ordered configuration collection') {
            $date->config(map { ($_->{name}, $_->{value}{value}) } @{ $spec->{preload} });
            my @values;
            $capture->(sub { @values = $date->get_config(@{ $spec->{names} }) });
            return { values => \@values, error => $date->err };
        }
        if ($operation eq 'parse then clear error') {
            my %out = (initial => $date->err);
            $out{status} = $date->parse($spec->{input}{value});
            $out{parse_error} = $date->err;
            $out{cleared} = $date->err($spec->{clear_request}{value});
            $out{final} = $date->err;
            return \%out;
        }
        if ($operation eq 'read value kinds') {
            my %values = (date => $date, duration => $date->new_delta,
                          recurrence => $date->new_recur);
            return { map {
                my $value = $values{$_};
                ($_ => [ map { $value->$_() ? JSON::PP::true : JSON::PP::false }
                         qw(is_date is_delta is_recur) ])
            } keys %values };
        }
        if ($operation eq 'derive configuration context') {
            $date->config(DateFormat => 'US');
            my $derived = $date->new_config(undef,
                [ DateFormat => $spec->{numeric_date_order}{value} ]);
            return { source => scalar $date->get_config('dateformat'),
                     derived => scalar $derived->get_config('dateformat'),
                     derived_is_date => $derived->is_date ? 1 : 0 };
        }
        if ($operation eq 'read calendar context service availability') {
            my $delta = $date->new_delta;
            return { date => defined $date->base ? 1 : 0, duration => defined $delta->base ? 1 : 0 };
        }
        die "unknown lifecycle operation $operation\n";
    },
};
