#!/usr/bin/env perl
# Original public-call observations. Private timezone helpers are never invoked.
use strict;
use warnings;
use Config;
use FindBin qw($Bin);
use JSON::PP;
use Scalar::Util qw(blessed);
use Date::Manip::Date;

my $root = "$Bin/../../..";
sub read_json {
    open my $fh, '<', $_[0] or die $!;
    return decode_json(do { local $/; <$fh> });
}
sub native_type {
    my ($value) = @_;
    return 'undefined' if !defined $value;
    return blessed($value) || ref($value) || 'scalar';
}
sub portable_json {
    my ($value) = @_;
    return undef if !defined $value;
    return { native_object_class => blessed($value) } if blessed($value);
    return [map { portable_json($_) } @$value] if ref($value) eq 'ARRAY';
    return {map { $_ => portable_json($value->{$_}) } sort keys %$value}
      if ref($value) eq 'HASH';
    return "$value" if ref($value);
    return $value;
}
sub capture_scalar {
    my ($call) = @_;
    my (@warnings, $stdout, $value, $exception, $completed);
    $stdout = '';
    {
        local $SIG{__WARN__} = sub { push @warnings, "$_[0]" };
        open my $out, '>', \$stdout or die $!;
        local *STDOUT = $out;
        $completed = eval { $value = $call->(); 1 };
        $exception = $completed ? undef : "$@";
    }
    my %row = (call_completed => $completed ? JSON::PP::true : JSON::PP::false,
               exception => $exception, warnings => \@warnings, stdout => $stdout);
    if ($completed) {
        $row{return} = portable_json($value);
        $row{return_type} = native_type($value);
    }
    return (\%row, $value);
}
sub capture_list {
    my ($call) = @_;
    my (@warnings, $stdout, @value, $exception, $completed);
    $stdout = '';
    {
        local $SIG{__WARN__} = sub { push @warnings, "$_[0]" };
        open my $out, '>', \$stdout or die $!;
        local *STDOUT = $out;
        $completed = eval { @value = $call->(); 1 };
        $exception = $completed ? undef : "$@";
    }
    my %row = (call_completed => $completed ? JSON::PP::true : JSON::PP::false,
               exception => $exception, warnings => \@warnings, stdout => $stdout);
    if ($completed) {
        $row{return} = portable_json(\@value);
        $row{return_type} = 'ARRAY';
    }
    return (\%row, \@value);
}

my $manifest = read_json("$root/docs/research/zone-names-family/cases.json");
my ($case_id) = @ARGV;
die "one case ID required\n" unless @ARGV == 1;
my ($case) = grep { $_->{case_id} eq $case_id } @{$manifest->{cases}};
die "unknown case ID\n" unless $case;
my $profiles = read_json("$root/docs/automation/reference-profiles.json");
my ($profile) = grep { $_->{name} eq 'oo' } @{$profiles->{profiles}};

die "wrong Date-Manip release\n" unless $Date::Manip::Date::VERSION eq '7.00';
my ($create, $date) = capture_scalar(sub { Date::Manip::Date->new });
die "date construction interrupted\n" unless $create->{call_completed} && blessed($date);
my @configuration = map { split /=/, $_, 2 } @{$profile->{configuration}};
my ($configure) = capture_scalar(sub { scalar $date->config(@configuration) });
die "configuration interrupted\n" unless $configure->{call_completed};
my ($get_tz, $tz) = capture_scalar(sub { scalar $date->tz });
die "timezone service unavailable\n" unless $get_tz->{call_completed} && blessed($tz);
my ($tzdata) = capture_scalar(sub { scalar $tz->tzdata });
my ($tzcode) = capture_scalar(sub { scalar $tz->tzcode });
die "wrong timezone data\n"
  unless $tzdata->{return} eq 'tzdata2026c' && $tzcode->{return} eq 'tzcode2026c';

my @steps;
for my $request (@{$case->{steps}}) {
    my @arguments = @{$request->{arguments}};
    my $operation = $request->{operation};
    my ($clear) = capture_scalar(sub { scalar $tz->err(1) });
    my ($before) = capture_scalar(sub { scalar $tz->err });
    my ($call);
    if ($request->{context} eq 'list') {
        ($call) = capture_list(sub { $tz->$operation(@arguments) });
    } else {
        ($call) = capture_scalar(sub { scalar $tz->$operation(@arguments) });
    }
    my ($after) = capture_scalar(sub { scalar $tz->err });
    push @steps, { request => $request, error_clear => $clear,
                   error_before => $before, call => $call, error_after => $after };
}

my %loaded = map { $_ => $INC{$_} }
  grep { m{^Date/Manip(?:/|\.pm$)} } keys %INC;
print JSON::PP->new->canonical->encode({
    case_id => $case_id,
    request => $case,
    fixture => $profile,
    setup => { create_date => $create, configure => $configure,
               get_timezone_service => $get_tz, tzdata => $tzdata, tzcode => $tzcode },
    reference => $profiles->{reference},
    observed_versions => { distribution => $Date::Manip::Date::VERSION,
                           timezone => $Date::Manip::TZ::VERSION },
    runtime => { perl_version => "$^V", perl_archname => $Config{archname}, os_name => $^O },
    loaded => \%loaded,
    steps => \@steps,
}), "\n";
