# Remaining branches of the two one-call engines. Extends the legacy session of
# gaps-legacy.pl with current-engine calls and a taint-checked session.
use strict;
use warnings;
use FindBin ();

my $ops = do "$FindBin::Bin/ops/gaps-legacy.pl";
die "cannot load gaps-legacy: " . ($@ || $!) . "\n" unless ref $ops eq 'HASH';

# Several current-engine one-call functions in one process.
$ops->{'current.session'} = sub {
    my ($request) = @_;
    require Date::Manip::DM6;
    my @answers;
    for my $step (@{ $request->{calls} }) {
        my ($name, @args) = @$step;
        my $code = Date::Manip::DM6->can($name) or die "unknown function $name\n";
        my $value;
        if (eval { $value = scalar $code->(@args); 1 }) {
            push @answers, $value;
        } else {
            push @answers, { refused => JSON::PP::true() };
        }
    }
    return \@answers;
};

# The local zone as the legacy engine finds it with taint checking on. The
# interpreter switches (including any coverage switches) are those of this process.
$ops->{'legacy.tainted-zone'} = sub {
    open my $own, '<', "/proc/$$/cmdline" or die $!;
    my @words = split /\0/, do { local $/; <$own> };
    close $own;
    my @switches = grep { /\A-[IM]/ } @words;
    my $library = "$FindBin::Bin/../../local/date-manip-7.00/lib/perl5";
    local %ENV = (PATH => '/usr/bin:/bin', TZ => 'Etc/UTC');
    open my $child, '-|', $^X, '-T', @switches, "-I$library", '-e',
        'require Date::Manip::DM5; '
        . 'Date::Manip::DM5::Date_Init("IgnoreGlobalCnf=1", "PersonalCnf=", "PersonalCnfPath="); '
        . 'print Date::Manip::DM5::Date_TimeZone()'
        or die $!;
    my $zone = do { local $/; <$child> };
    close $child or die "tainted session failed: $?\n";
    return $zone;
};

return $ops;
