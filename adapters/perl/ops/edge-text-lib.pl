# Shared by the edge-parsing, edge-format, edge-config and edge-language families.
# One request is one session: settings, then actions on one shared context.
use strict;
use warnings;
use File::Temp ();
use Date::Manip::Date;

my $yes = JSON::PP::true;
my $no  = JSON::PP::false;

my $civil = sub {
    my ($value) = @_;
    return undef if !defined $value || ref $value || $value eq '';
    return "$1-$2-$3 $4" if $value =~ /^(\d{4})(\d\d)(\d\d)(\d\d:\d\d:\d\d)$/;
    return $value;
};

# Run the call in a child process and kill the child when the time is over. An
# alarm in this process cannot do it: a die out of a running match corrupts memory.
my $within = sub {
    my ($seconds, $call, $late) = @_;
    pipe my $from_child, my $to_parent or die "pipe: $!\n";
    my $child = fork // die "fork: $!\n";
    if (!$child) {
        close $from_child;
        my $answer = eval { { result => $call->() } } || { failure => "$@" };
        print {$to_parent} JSON::PP->new->utf8->allow_nonref->encode($answer);
        close $to_parent;
        exit 0;
    }
    close $to_parent;
    my $text  = '';
    my $until = time + $seconds;
    my $done  = 0;
    while (!$done && time < $until) {
        vec(my $ready = '', fileno $from_child, 1) = 1;
        next unless select $ready, undef, undef, 1;
        $done = !sysread $from_child, $text, 65536, length $text;
    }
    kill KILL => $child unless $done;
    waitpid $child, 0;
    return $late unless $done;
    my $answer = JSON::PP->new->utf8->allow_nonref->decode($text);
    die $answer->{failure} if exists $answer->{failure};
    return $answer->{result};
};

my $reason = sub {
    my ($error) = @_;
    return 'none' if !defined $error || $error eq '';
    return 'empty'                 if $error =~ /Empty/;
    return 'wrong-weekday'         if $error =~ /Day of week invalid/;
    return 'weekday-not-allowed'   if $error =~ /Day of week not allowed/;
    return 'two-times'             if $error =~ /Two times/;
    return 'offset-too-large'      if $error =~ /Delta too large/;
    return 'unknown-zone'          if $error =~ /Unable to determine timezone|Invalid zone/;
    return 'invalid-in-zone'       if $error =~ /in timezone/;
    return 'invalid-date'          if $error =~ /Invalid date$/;
    return 'unrecognized';
};

my $shown = sub {
    my ($date, $status) = @_;
    return { accepted => $no, reason => $reason->($date->err) } if $status;
    return {
        accepted  => $yes,
        value     => $civil->(scalar $date->value),
        universal => $civil->(scalar $date->value('gmt')),
        zone      => scalar $date->printf('%Z'),
    };
};

my $bytes_of = sub {
    my ($text) = @_;
    utf8::encode($text) if utf8::is_utf8($text);
    return uc unpack 'H*', $text;
};

my %verb = (
    'read' => sub {
        my ($s, $text, @options) = @_;
        my $date = $s->{root}->new_date;
        return $shown->($date, $date->parse($text, @options));
    },
    # The same receiver is used by every "kept" action of a session.
    'kept-read' => sub {
        my ($s, $text, @options) = @_;
        return $shown->($s->{kept}, $s->{kept}->parse($text, @options));
    },
    'kept-read-time' => sub {
        my ($s, $text, @options) = @_;
        return $shown->($s->{kept}, $s->{kept}->parse_time($text, @options));
    },
    'kept-read-date' => sub {
        my ($s, $text, @options) = @_;
        return $shown->($s->{kept}, $s->{kept}->parse_date($text, @options));
    },
    'kept-read-pattern' => sub {
        my ($s, $pattern, $text) = @_;
        return $shown->($s->{kept}, scalar $s->{kept}->parse_format($pattern, $text));
    },
    'kept-value' => sub {
        my ($s) = @_;
        return { value => $civil->(scalar $s->{kept}->value) };
    },
    'read-bytes' => sub {
        my ($s, $hex) = @_;
        my $date = $s->{root}->new_date;
        return $shown->($date, $date->parse(pack 'H*', $hex));
    },
    'read-time' => sub {
        my ($s, $base, $text, @options) = @_;
        my $date = $s->{root}->new_date;
        $date->parse($base) and die "cannot read base $base\n";
        return $shown->($date, $date->parse_time($text, @options));
    },
    'read-date' => sub {
        my ($s, $base, $text, @options) = @_;
        my $date = $s->{root}->new_date;
        $date->parse($base) and die "cannot read base $base\n";
        return $shown->($date, $date->parse_date($text, @options));
    },
    'read-pattern' => sub {
        my ($s, $pattern, $text) = @_;
        my $date = $s->{root}->new_date;
        return $shown->($date, scalar $date->parse_format($pattern, $text));
    },
    'write' => sub {
        my ($s, $text, @patterns) = @_;
        my $date = $s->{root}->new_date;
        $date->parse($text) and die "cannot read $text\n";
        return { texts => [ map { scalar $date->printf($_) } @patterns ] };
    },
    'write-bytes' => sub {
        my ($s, $text, @patterns) = @_;
        my $date = $s->{root}->new_date;
        $date->parse($text) and die "cannot read $text\n";
        return { texts => [ map { $bytes_of->(scalar $date->printf($_)) } @patterns ] };
    },
    'duration' => sub {
        my ($s, $text, @options) = @_;
        my $delta = $s->{root}->new_delta;
        return { accepted => $no } if $delta->parse($text, @options);
        return { accepted => $yes, value => scalar $delta->value, kind => $delta->type('business') ? 'business' : 'standard' };
    },
    'duration-write' => sub {
        my ($s, $text, @patterns) = @_;
        my $delta = $s->{root}->new_delta;
        $delta->parse($text) and die "cannot read duration $text\n";
        return { texts => [ map { scalar $delta->printf($_) } @patterns ] };
    },
    'repeat' => sub {
        my ($s, $text, $base, $from, $to) = @_;
        my $recur = $s->{root}->new_recur;
        return { accepted => $no }
            if $recur->parse($text, map { defined $_ && $_ eq '' ? undef : $_ } $base, $from, $to);
        my @dates = $recur->dates;
        return { accepted => $no } if $recur->err;
        return { accepted => $yes, values => [ map { $civil->(scalar $_->value) } @dates ] };
    },
    'shift' => sub {
        my ($s, $text, $amount) = @_;
        my $date  = $s->{root}->new_date;
        my $delta = $s->{root}->new_delta;
        $date->parse($text)    and die "cannot read $text\n";
        $delta->parse($amount) and die "cannot read duration $amount\n";
        my $moved = $date->calc($delta);
        return $shown->($moved, $moved->err ? 1 : 0);
    },
    'between' => sub {
        my ($s, $first, $second, $mode) = @_;
        my ($one, $two) = map { $s->{root}->new_date } 1, 2;
        $one->parse($first)  and die "cannot read $first\n";
        $two->parse($second) and die "cannot read $second\n";
        my $delta = $one->calc($two, 0, $mode);
        return { value => scalar $delta->value };
    },
    'working' => sub {
        my ($s, $text, $with_hours) = @_;
        my $date = $s->{root}->new_date;
        $date->parse($text) and die "cannot read $text\n";
        return { value => $date->is_business_day($with_hours ? 1 : 0) ? $yes : $no };
    },
    'set' => sub {
        my ($s, $name, $value) = @_;
        my @warnings;
        {
            local $SIG{__WARN__} = sub { push @warnings, "$_[0]" };
            $s->{root}->config($name, $value);
        }
        my $told = grep { /ERROR|WARNING/ } @warnings;
        return { accepted => $told ? $no : $yes };
    },
    'get' => sub {
        my ($s, $name) = @_;
        return { value => scalar $s->{root}->get_config($name) };
    },
    # Load the given lines as a configuration file.
    'load' => sub {
        my ($s, @lines) = @_;
        my $file = File::Temp->new(SUFFIX => '.cnf');
        binmode $file, ':utf8';
        print {$file} map { "$_\n" } @lines;
        close $file;
        my @warnings;
        {
            local $SIG{__WARN__} = sub { push @warnings, "$_[0]" };
            $s->{root}->config('ConfigFile', $file->filename);
        }
        my $told = grep { /ERROR|WARNING/ } @warnings;
        return { accepted => $told ? $no : $yes };
    },
);

my $session = sub {
    my ($request) = @_;
    my $root = Date::Manip::Date->new;
    my $s = { root => $root };
    for my $pair (@{ $request->{settings} }) {
        $root->config(@$pair);
    }
    $s->{kept} = $root->new_date;
    my @results;
    for my $action (@{ $request->{actions} }) {
        my ($name, @arguments) = @$action;
        my $call = $verb{$name} or die "unknown action $name\n";
        my $result = eval { $call->($s, @arguments) };
        if (!defined $result) {
            die $@ if $@ =~ /^cannot read|^unknown/;
            $result = { accepted => $no, reason => 'exception' };
        }
        push @results, $result;
    }
    return { results => \@results };
};

return sub {
    my ($request) = @_;
    my $limit = $request->{limit} or return $session->($request);
    my @late = map { { accepted => $no, reason => 'time-limit' } } @{ $request->{actions} };
    return $within->($limit, sub { $session->($request) }, { results => \@late });
};
