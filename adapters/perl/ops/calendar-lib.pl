# Shared by the calendar family operation files (not a family of its own).
use strict;
use warnings;
use Scalar::Util qw(looks_like_number);

my @common = (
    'Defaults=1', 'ForceDate=2040-02-28-10:20:30,Etc/UTC', 'Language=English',
    'Encoding=ASCII', 'DateFormat=US', 'Printable=0', 'FirstDay=1', 'Week1ofYear=jan4',
    'DefaultTime=midnight', 'WorkWeekBeg=1', 'WorkWeekEnd=5', 'WorkDayBeg=09:00',
    'WorkDayEnd=17:00', 'WorkDay24Hr=0', 'EraseHolidays=1', 'EraseEvents=1');
my @legacy = (
    'IgnoreGlobalCnf=1', 'PersonalCnf=', 'PersonalCnfPath=',
    'ForceDate=2040-02-28-10:20:30', 'TZ=Etc/UTC', 'Language=English', 'DateFormat=US',
    'Internal=0', 'FirstDay=1', 'Jan1Week1=0', 'WorkWeekBeg=1', 'WorkWeekEnd=5',
    'WorkDayBeg=09:00', 'WorkDayEnd=17:00', 'WorkDay24Hr=0', 'TodayIsMidnight=1',
    'EraseHolidays=1');
my %module = (service => 'Date::Manip::Base', current => 'Date::Manip::DM6',
              legacy => 'Date::Manip::DM5', value => 'Date::Manip::Date');

my %lib;
$lib{plain} = sub {
    my ($v) = @_;
    return undef unless defined $v;
    return [ map { $lib{plain}->($_) } @$v ] if ref($v) eq 'ARRAY';
    return { map { $_ => $lib{plain}->($v->{$_}) } keys %$v } if ref($v) eq 'HASH';
    return ref($v) if ref($v);
    return $v;
};
# Load and configure one profile. Returns { object, setup_return, load_warnings }.
$lib{open} = sub {
    my ($profile, %o) = @_;
    my $module = $module{$profile} or die "unknown profile $profile\n";
    (my $path = "$module.pm") =~ s{::}{/}g;
    my @load;
    {
        local $SIG{__WARN__} = sub { push @load, "$_[0]" };
        require $path;
    }
    my @config = $profile eq 'legacy' ? @legacy : @common;
    if (defined $o{language}) { s/\ALanguage=.*/Language=$o{language}/ for @config }
    push @config, "YYtoYYYY=$o{short_year}" if defined $o{short_year};
    push @config, @{ $o{extra} } if $o{extra};
    my ($object, $return);
    if ($profile eq 'service' || $profile eq 'value') {
        $object = $module->new;
        @config = grep { !/\AForceDate=/ } @config if $profile eq 'service';
        $return = $object->config(map { split /=/, $_, 2 } @config);
    } elsif (!$o{without_setup}) {
        $return = $module->can('Date_Init')->(@config);
    }
    return { module => $module, object => $object, setup_return => $return,
             load_warnings => \@load, config => \@config };
};
return \%lib;
