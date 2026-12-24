use strict;
use warnings;
use Date::Manip::Base;

(my $lib = $INC{'Date/Manip/Base.pm'}) =~ s{Date/Manip/Base\.pm\z}{};

my $clean = sub {
    my ($text) = @_;
    $text =~ s/\Q$lib\E//g;
    $text =~ s{ at (Date/Manip)}{ at <lib>/$1}g;
    $text =~ s/, <STDIN> line \d+//g;
    return $text;
};
my $type_of = sub {
    my ($value) = @_;
    return !defined $value ? 'undefined' : ref($value) || 'scalar';
};
# Run a call, keeping its exception and warnings.
my $observe = sub {
    my ($call) = @_;
    my @warnings;
    local $SIG{__WARN__} = sub { push @warnings, $clean->("$_[0]") };
    my ($value, $ok);
    my $printed = '';
    {
        local *STDOUT;
        open STDOUT, '>', \$printed or die $!;
        $ok = eval { $value = $call->(); 1 };
    }
    return { stdout => $printed, ok => $ok, value => $value, warnings => \@warnings,
             exception => $ok ? undef : $clean->("$@") };
};

# The arguments of a week request described by $request->{shape}.
my $week_arguments = sub {
    my ($request) = @_;
    my $shape = $request->{shape};
    return @{ $request->{method_arguments} } if $shape ne 'forward';
    my $carrier = $request->{argument_carrier};
    return (undef) if $carrier eq 'undefined';
    return ($request->{argument_value});
};

# A week number request through one of the three public styles.  Returns the
# call to observe and, for the object style, a reader of the public error.
my $legacy = sub {
    my ($request) = @_;
    my ($style, $rule, $first) = @$request{qw(interface rule configured_first)};
    my @override = $request->{override_shape} eq 'omitted'   ? ()
                 : $request->{override_shape} eq 'undefined' ? (undef)
                 : ($request->{first_weekday});
    my ($y, $m, $d) = @{ $request->{civil_date} };
    if ($style eq 'oo') {
        require Date::Manip::Date;
        my $date = Date::Manip::Date->new;
        $date->config(ForceDate => '2040-02-28-10:20:30,Etc/UTC', Language => 'English',
                      FirstDay => $first, Week1ofYear => $rule);
        $date->parse(sprintf '%04d-%02d-%02d', $y, $m, $d) and die "parse failed\n";
        return (sub { $date->week_of_year(@override) }, sub { $date->err });
    }
    if ($style eq 'dm6') {
        require Date::Manip::DM6;
        Date::Manip::DM6::Date_Init('ForceDate=2040-02-28-10:20:30,Etc/UTC',
            'Language=English', "FirstDay=$first", "Week1ofYear=$rule");
        return (sub { Date::Manip::DM6::Date_WeekOfYear($m, $d, $y, @override) });
    }
    local $SIG{__WARN__} = sub { };    # the backend deprecation notice
    require Date::Manip::DM5;
    Date::Manip::DM5::Date_Init('IgnoreGlobalCnf=1', 'PersonalCnf=', 'PersonalCnfPath=',
        'ForceDate=2040-02-28-10:20:30', 'TZ=Etc/UTC', 'Language=English',
        "FirstDay=$first", 'Jan1Week1=' . ($rule eq 'jan1' ? 1 : 0));
    return (sub { Date::Manip::DM5::Date_WeekOfYear($m, $d, $y, @override) });
};

my $settings = sub {
    my ($base) = @_;
    return { first_day => 0 + $base->get_config('firstday'),
             week1_of_year => '' . $base->get_config('week1ofyear') };
};

my $configure = sub {
    my ($request) = @_;
    my $base = Date::Manip::Base->new;
    my $before = $settings->($base);
    my @arguments = ($request->{setting});
    push @arguments, undef             if $request->{value_shape} eq 'undefined';
    push @arguments, $request->{value} if $request->{value_shape} eq 'value';
    my $attempt = $observe->(sub { scalar $base->config(@arguments) });
    my $error = $base->err;
    return {
        before => $before, after => $settings->($base),
        call_completed => $attempt->{ok} ? JSON::PP::true : JSON::PP::false,
        exception => $attempt->{exception}, warnings => $attempt->{warnings},
        return => $attempt->{value}, return_type => $type_of->($attempt->{value}),
        public_error_after => $error, stdout => $attempt->{stdout},
        control_week_result => [ $base->week_of_year([ 2040, 1, 1 ]) ],
    };
};

return {
    # Portable outcomes: values only, never message text.
    'calendar.week-edge' => sub {
        my ($request) = @_;
        my $base = Date::Manip::Base->new;
        my $list = $request->{shape} ne 'inverse';
        my @arguments = $week_arguments->($request);
        my $seen = $observe->(sub {
            return [ $base->week_of_year(@arguments) ] if $list;
            return scalar $base->week_of_year(@arguments);
        });
        return { failed => JSON::PP::true } unless $seen->{ok};
        return { value => $seen->{value} };
    },
    'calendar.week-setting' => sub {
        my ($request) = @_;
        my $seen = $configure->($request);
        return { map { $_ => $seen->{$_} } qw(after control_week_result) };
    },
    'calendar.week-number-override' => sub {
        my ($request) = @_;
        local $SIG{__WARN__} = sub { };
        my ($call) = $legacy->($request);
        return $call->();
    },
    # Native observations: one call in one context per fresh process.
    'calendar.week-native' => sub {
        my ($request) = @_;
        my $arguments = $request->{request};
        return { configuration_attempt => $configure->($arguments) }
            if $arguments->{shape} eq 'configuration';
        my $context = $request->{context};
        my ($call, $error);
        if ($arguments->{shape} eq 'legacy-number') {
            ($call, $error) = $legacy->({ %$arguments, %{ $request->{profile} } });
        } else {
            my $base = Date::Manip::Base->new;
            my @given = $week_arguments->($arguments);
            ($call, $error) = (sub { $base->week_of_year(@given) }, sub { $base->err });
        }
        my $before = $error ? $error->() : undef;
        my $seen = $observe->(sub {
            return [ $call->() ] if $context eq 'list';
            return scalar $call->();
        });
        my %out = (context => $context,
                   call_completed => $seen->{ok} ? JSON::PP::true : JSON::PP::false,
                   warnings => $seen->{warnings}, stdout => $seen->{stdout});
        if ($error) {
            $out{public_error_before} = $before;
            $out{public_error_after}  = $error->();
        }
        if (!$seen->{ok}) {
            $out{exception} = $seen->{exception};
        } else {
            $out{return} = $seen->{value};
            if ($context eq 'list') {
                $out{return_type}  = 'list';
                $out{return_count} = scalar @{ $seen->{value} };
                $out{return_element_types} = [ map { $type_of->($_) } @{ $seen->{value} } ];
            } else {
                $out{return_type} = $type_of->($seen->{value});
            }
        }
        return \%out;
    },
};
