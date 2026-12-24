# Action scripts over named values, for behaviour that the other families leave
# unexercised. Operation names are neutral; this file maps them to public calls.
use strict;
use warnings;
use File::Temp ();
use Date::Manip::Date;
use Date::Manip::DM6 ();

my @gc_profile = (
    'defaults', 1, 'language', 'English', 'encoding', 'ASCII',
    'dateformat', 'non-US', 'printable', 0,
);

sub gc_text {
    my ($value) = @_;
    return undef unless defined $value && $value ne '';
    return "$1-$2-$3 $4" if $value =~ /\A(\d{4})(\d\d)(\d\d)(\d\d:\d\d:\d\d)\z/;
    return $value;
}

sub gc_date { my ($date) = @_; return defined $date ? gc_text(scalar $date->value) : undef }

sub gc_stored { return gc_date($_[0]) }

sub gc_plain {
    my ($value) = @_;
    return undef unless defined $value;
    return gc_date($value) if ref($value) eq 'Date::Manip::Date';
    return $value->value if ref($value) eq 'Date::Manip::Delta';
    return [ map { gc_plain($_) } @$value ] if ref($value) eq 'ARRAY';
    return { map { $_ => gc_plain($value->{$_}) } keys %$value } if ref($value) eq 'HASH';
    return gc_text($value) if $value =~ /\A\d{16}|\A\d{8}\d\d:/;
    return $value;
}

# {"value": name} stands for a value made earlier; {"raw": kind} for a
# language-native object that a portable script never needs.
sub gc_argument {
    my ($values, $arg) = @_;
    if (ref($arg) eq 'HASH' && keys(%$arg) == 1) {
        return $values->{ $arg->{value} } if exists $arg->{value};
        return undef if exists $arg->{nothing};
        return $arg->{raw} eq 'code' ? sub { } : $arg->{raw} eq 'hash' ? {} : die "raw\n"
            if exists $arg->{raw};
    }
    return [ map { gc_argument($values, $_) } @$arg ] if ref($arg) eq 'ARRAY';
    return { map { $_ => gc_argument($values, $arg->{$_}) } keys %$arg }
        if ref($arg) eq 'HASH';
    return $arg;
}

sub gc_step_pair { my ($date, $err) = @_; return [ gc_date($date), $err ] }

my %gc_call = (
    # any value
    'error'        => sub { $_[0]->err },
    'configure'    => sub { my ($o, @a) = @_; $o->config(@a); 'done' },
    'setting'      => sub { my ($o, @a) = @_; scalar $o->get_config(@a) },
    'calendar-setting' => sub { my ($o, @a) = @_; scalar $o->base->get_config(@a) },
    'zone-setting' => sub { my ($o, @a) = @_; scalar $o->tz->get_config(@a) },
    # recurrence
    'frequency'    => sub { my ($o, @a) = @_; @a ? $o->frequency(@a) : scalar $o->frequency },
    'range-start'  => sub { my ($o, @a) = @_; $o->start(@a) },
    'range-end'    => sub { my ($o, @a) = @_; $o->end(@a) },
    'base'         => sub { my ($o, @a) = @_; my @r = $o->basedate(@a); $r[0] },
    'modifiers'    => sub { my ($o, @a) = @_; $o->modifiers(@a) },
    'occurrences'  => sub { my ($o, @a) = @_; [ map { gc_date($_) } $o->dates(@a) ] },
    'occurrence-count' => sub { my ($o, @a) = @_; my @d = $o->dates(@a); scalar @d },
    'occurrence-ends'  => sub {
        my ($o, @a) = @_;
        my @d = $o->dates(@a);
        return [ scalar @d, @d ? (gc_date($d[0]), gc_date($d[-1])) : () ];
    },
    'occurrence'   => sub { my ($o, @a) = @_; gc_step_pair($o->nth(@a)) },
    'following'    => sub { gc_step_pair($_[0]->next) },
    'preceding'    => sub { gc_step_pair($_[0]->prev) },
    # date
    'parse'        => sub { my ($o, @a) = @_; scalar $o->parse(@a) },
    'parse-date'   => sub { my ($o, @a) = @_; $o->parse_date(@a) },
    'parse-time'   => sub { my ($o, @a) = @_; $o->parse_time(@a) },
    'parse-format' => sub { my ($o, @a) = @_; scalar $o->parse_format(@a) },
    'value'        => sub { my ($o, @a) = @_; gc_text(scalar $o->value(@a)) },
    'replace'      => sub { my ($o, @a) = @_; $o->set(@a) },
    'change-zone'  => sub { my ($o, @a) = @_; $o->convert(@a) },
    'holiday'      => sub { my ($o) = @_; scalar $o->holiday },
    'add'          => sub {
        my ($o, $delta, @a) = @_;
        my $result = $o->calc($delta, @a);
        my $err = $result->err;
        return $err ? [ undef, $err ] : [ gc_date($result), '' ];
    },
    'difference'   => sub {
        my ($o, $other, @a) = @_;
        my $result = $o->calc($other, @a);
        my $err = $result->err;
        return $err ? [ undef, $err ] : [ scalar $result->value, '' ];
    },
    'events'       => sub {
        my ($o, @a) = @_;
        return [ map { gc_plain($_) } $o->list_events(@a) ];
    },
    # duration
    'assign'       => sub { my ($o, @a) = @_; $o->set(@a) },
    'amount'       => sub { scalar $_[0]->value },
    'exactness'    => sub { my ($o, @a) = @_; $o->type(@a) ? 1 : 0 },
    'change-exactness' => sub { my ($o, @a) = @_; $o->convert(@a); 'done' },
    'format'       => sub { my ($o, @a) = @_; [ $o->printf(@a) ] },
    'sum'          => sub {
        my ($o, $other) = @_;
        my $result = $o->calc($other);
        return [ scalar $result->value, $result->err ];
    },
    # calendar service
    'split'        => sub { my ($o, @a) = @_; $o->base->split(@a) },
    'join'         => sub { my ($o, @a) = @_; $o->base->join(@a) },
    # zone service
    'zone-lookup'  => sub { my ($o, @a) = @_; scalar $o->tz->zone(@a) },
    'zone-convert' => sub {
        my ($o, @a) = @_;
        my @r = $o->tz->convert(@a);
        return $r[0] ? [ $r[0] ] : [ $r[0], $r[1], $r[4] ];
    },
    'year-periods' => sub {
        my ($o, @a) = @_;
        return [ map { sprintf('%s %s %s', gc_fields($_->[1]), $_->[2], $_->[4]) }
                 $o->tz->periods(@a) ];
    },
    'period-at'    => sub {
        my ($o, @a) = @_;
        my $p = $o->tz->date_period(@a);
        return defined $p ? "$p->[2] $p->[4]" : undef;
    },
    'zone-methods' => sub {
        my ($o, @a) = @_;
        $o->tz->curr_zone_methods(@a);
        return $o->tz->curr_zone(1);
    },
);

sub gc_fields { return sprintf '%04d-%02d-%02d %02d:%02d:%02d', @{ $_[0] } }

# One-call functional interface.
sub gc_function {
    my ($name, @args) = @_;
    my %plain = (
        'difference'     => 'DateCalc',
        'parse'          => 'ParseDate',
        'parse-text'     => 'ParseDateString',
        'format'         => 'UnixDate',
        'compare'        => 'Date_Cmp',
        'duration-format' => 'Delta_Format',
        'change-zone'    => 'Date_ConvTZ',
        'recurrence'     => 'ParseRecur',
        'event-list'     => 'Events_List',
    );
    my $code = Date::Manip::DM6->can($plain{$name} || die("unknown function $name\n"));
    if ($name eq 'duration-format') {
        return [ map { gc_plain($_) } $code->(@args) ];
    }
    return gc_plain(scalar $code->(@args));
}

sub gc_run {
    my ($request) = @_;
    my $root = Date::Manip::Date->new;
    my @settings = (@gc_profile, 'forcedate',
                    '2040-02-28-10:20:30,' . ($request->{zone} || 'Etc/UTC'));
    $root->config(@settings);
    my @keep;
    my $one_call;
    my %values = (root => $root);
    my @replies;
    for my $action (@{ $request->{actions} }) {
        my ($do, $name) = @$action{qw(do on)};
        my $reply;
        my $ok = eval {
            if ($do eq 'new') {
                my $kind = $action->{kind};
                $values{$name} = $kind eq 'date' ? $root->new_date
                    : $kind eq 'duration' ? $root->new_delta
                    : $kind eq 'recurrence' ? $root->new_recur
                    : die "unknown kind $kind\n";
            } elsif ($do eq 'define') {
                my $file = File::Temp->new(SUFFIX => '.conf');
                print {$file} "$action->{text}\n";
                close $file;
                push @keep, $file;
                $one_call ? Date::Manip::DM6::Date_Init("ConfigFile=$file")
                    : $root->config('configfile', "$file");
            } elsif ($do eq 'functions') {
                $one_call = 1;
                Date::Manip::DM6::Date_Init(map {
                    my ($k, $v) = ($settings[2 * $_], $settings[2 * $_ + 1]);
                    "$k=$v"
                } 0 .. @settings / 2 - 1);
            } else {
                my @args = map { gc_argument(\%values, $_) } @{ $action->{args} || [] };
                if ($name eq 'functions') {
                    $reply = gc_function($do, @args);
                } else {
                    my $object = $values{$name} or die "no value $name\n";
                    my $code = $gc_call{$do} or die "unknown action $do\n";
                    $reply = scalar $code->($object, @args);
                }
            }
            1;
        };
        push @replies, $ok ? { reply => gc_plain_reply($reply) } : { refused => "$@" };
    }
    return \@replies;
}

sub gc_plain_reply {
    my ($reply) = @_;
    return undef unless defined $reply;
    return $reply if !ref($reply);
    return gc_plain($reply);
}

return { 'script.run' => \&gc_run };
