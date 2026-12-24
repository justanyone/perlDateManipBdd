# Sessions over the calendar, zone and setting services for code paths that the
# other families leave unexercised. Action names are neutral.
use strict;
use warnings;
use Cwd ();
use File::Path ();
use File::Temp ();
use POSIX ();

# A settable clock. Installed before any library module is compiled.
our $bg_clock;
BEGIN {
    no warnings qw(once redefine);
    *CORE::GLOBAL::time = sub () { defined $main::bg_clock ? $main::bg_clock : CORE::time() };
}

my %bg_platform = ('windows' => 'MSWin32', 'classic-mac' => 'MacOS', 'vms' => 'VMS');

sub bg_civil {
    my ($value) = @_;
    return undef unless ref $value;
    return sprintf '%04d-%02d-%02d %02d:%02d:%02d', @$value;
}

sub bg_period {
    my ($p) = @_;
    return undef unless ref $p;
    return join ' ', bg_civil($p->[1]), $p->[2], $p->[4];
}

sub bg_periods { return { count => scalar @_, first => bg_period($_[0]), last => bg_period($_[-1]) } }

sub bg_date {
    my ($s) = @_;
    if (!$s->{date}) {
        require Date::Manip::Date;
        $s->{date} = Date::Manip::Date->new;
        $s->{date}->config(Defaults => 1, Language => 'English', Encoding => 'ASCII',
                           DateFormat => 'US');
    }
    return $s->{date};
}

sub bg_tz   { return bg_date($_[0])->tz }
sub bg_base { return bg_date($_[0])->base }

sub bg_write {
    my ($path, $text) = @_;
    (my $parent = $path) =~ s{/[^/]*$}{};
    File::Path::make_path($parent);
    open my $fh, '>', $path or die "$path: $!";
    print {$fh} $text;
    close $fh;
    return $path;
}

sub bg_config_file {
    my ($s, @lines) = @_;
    return bg_write("$s->{dir}/settings-" . ++$s->{files}, join('', map { "$_\n" } @lines));
}

my %bg_action = (
    'platform'    => sub { my ($s, $name) = @_; $^O = $bg_platform{$name} || die "platform\n"; 'done' },
    'environment' => sub {
        my ($s, $name, $value) = @_;
        if (defined $value) { $ENV{$name} = $value } else { delete $ENV{$name} }
        POSIX::tzset();
        'done';
    },
    'clock'       => sub { my ($s, $epoch) = @_; $main::bg_clock = $epoch; 'done' },

    'split'       => sub { my ($s, @a) = @_; bg_base($s)->split(@a) },
    'join'        => sub { my ($s, @a) = @_; scalar bg_base($s)->join(@a) },

    'setting'     => sub { my ($s, @a) = @_; bg_date($s)->config(@a); 'done' },
    'read-setting' => sub { my ($s, $name) = @_; scalar bg_date($s)->get_config($name) },
    'config-file' => sub {
        my ($s, @lines) = @_;
        bg_date($s)->config('ConfigFile', bg_config_file($s, @lines));
        'done';
    },
    # Every file handle of the process is in use while the file is loaded.
    'config-file-without-handles' => sub {
        my ($s, @lines) = @_;
        my $date = bg_date($s);
        my $path = bg_config_file($s, @lines);
        require Carp::Heavy;
        my @held;
        while (open my $fh, '<', '/dev/null') { push @held, $fh }
        $date->config('ConfigFile', $path);
        close $_ for @held;
        'done';
    },
    'parse'       => sub {
        my ($s, $text) = @_;
        my $date = bg_date($s)->new_date;
        return { error => $date->err } if $date->parse($text);
        return { value => scalar $date->value, holiday => scalar $date->holiday };
    },
    # A language data module that cannot be loaded.
    'unloadable-language' => sub {
        my ($s, $language) = @_;
        my $date = bg_date($s);
        unshift @INC, sub {
            return unless $_[1] eq "Date/Manip/Lang/\L$language\E.pm";
            my $source = "die qq(unreadable language data\\n);\n";
            open my $fh, '<', \$source or die;
            return $fh;
        };
        $date->config('Language', $language);
        'done';
    },

    'zone-lookup' => sub { my ($s, @a) = @_; scalar bg_tz($s)->zone(@a) },
    'periods'     => sub { my ($s, @a) = @_; bg_periods(bg_tz($s)->periods(@a)) },
    'all-periods' => sub { my ($s, @a) = @_; bg_periods(bg_tz($s)->all_periods(@a)) },
    'period-at'   => sub { my ($s, @a) = @_; bg_period(scalar bg_tz($s)->date_period(@a)) },
    'convert'     => sub {
        my ($s, @a) = @_;
        my @r = bg_tz($s)->convert(@a);
        return { error => $r[0] } if $r[0];
        return { wall => bg_civil($r[1]), abbreviation => $r[4] };
    },
    'discovery-methods' => sub {
        my ($s, @methods) = @_;
        s/^\@dir/$s->{dir}/ for @methods;
        bg_tz($s)->curr_zone_methods(@methods);
        'done';
    },
    'rediscover-zone' => sub { my ($s) = @_; scalar bg_tz($s)->curr_zone(1) },
    'current-zone'    => sub { my ($s) = @_; scalar bg_tz($s)->curr_zone },
    'write-file'  => sub {
        my ($s, $name, $text) = @_;
        bg_write("$s->{dir}/$name", $text);
        'done';
    },
    'restrict-file' => sub { my ($s, $name) = @_; chmod 0, "$s->{dir}/$name" or die "chmod: $!"; 'done' },
    # A caller that turns every library warning into an exception.
    'warnings-are-fatal' => sub { $_[0]{fatal} = 1; 'done' },

    'one-call-settings' => sub { my ($s, @a) = @_; require Date::Manip::DM6; Date::Manip::DM6::Date_Init(@a); 'done' },
    'one-call-zone'     => sub { require Date::Manip::DM6; scalar Date::Manip::DM6::Date_TimeZone() },
);

return {
    'base-gap2.session' => sub {
        my ($request) = @_;
        my $temp = File::Temp->newdir;
        my $s = { dir => Cwd::abs_path("$temp"), files => 0 };
        local $main::bg_clock;
        my @replies;
        for my $step (@{ $request->{actions} }) {
            my ($name, @args) = @$step;
            my $code = $bg_action{$name} or die "unknown action $name\n";
            my $reply;
            local $SIG{__WARN__} = $s->{fatal} ? sub { die "warning: $_[0]" } : $SIG{__WARN__};
            if (eval { $reply = $code->($s, @args); 1 }) {
                push @replies, { reply => $reply };
            } else {
                push @replies, { refused => "$@" };
            }
        }
        return \@replies;
    },
};
