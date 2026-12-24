# Action scripts over named values for the remaining date, duration and
# recurrence branches. Operation names are neutral; this file maps them to
# public calls.
use strict;
use warnings;
use File::Temp ();
use Date::Manip::Date;

my @dg_profile = (
    'defaults', 1, 'language', 'English', 'encoding', 'ASCII',
    'dateformat', 'US', 'printable', 0,
);

sub dg_text {
    my ($value) = @_;
    return undef unless defined $value && $value ne '';
    return "$1-$2-$3 $4" if $value =~ /\A(\d{4})(\d\d)(\d\d)(\d\d:\d\d:\d\d)\z/;
    return $value;
}

sub dg_date { my ($d) = @_; return defined $d ? dg_text(scalar $d->value) : undef }

sub dg_plain {
    my ($v) = @_;
    return undef unless defined $v;
    return dg_date($v) if ref($v) eq 'Date::Manip::Date';
    return $v->value if ref($v) eq 'Date::Manip::Delta';
    return [ map { dg_plain($_) } @$v ] if ref($v) eq 'ARRAY';
    return $v;
}

my %dg_call = (
    'error'        => sub { $_[0]->err },
    'configure'    => sub { my ($o, @a) = @_; $o->config(@a); 'done' },
    'parse'        => sub { my ($o, @a) = @_; scalar $o->parse(@a) },
    'parse-date'   => sub { my ($o, @a) = @_; $o->parse_date(@a) },
    'parse-time'   => sub { my ($o, @a) = @_; $o->parse_time(@a) },
    'parse-format' => sub { my ($o, @a) = @_; scalar $o->parse_format(@a) },
    'value'        => sub { my ($o, @a) = @_; dg_text(scalar $o->value(@a)) },
    'replace'      => sub { my ($o, @a) = @_; $o->set(@a) },
    'change-zone'  => sub { my ($o, @a) = @_; $o->convert(@a) },
    'undo'         => sub {
        my ($o, $delta) = @_;
        my $result = $o->calc($delta, 2);
        my $err = $result->err;
        return [ $err ? undef : dg_date($result), $err ];
    },
    'events'       => sub { my ($o, @a) = @_; [ map { dg_plain($_) } $o->list_events(@a) ] },
    # duration
    'assign'       => sub { my ($o, @a) = @_; $o->set(@a) },
    'amount'       => sub { scalar $_[0]->value },
    'format'       => sub { my ($o, @a) = @_; [ $o->printf(@a) ] },
    # recurrence
    'frequency'    => sub { my ($o, @a) = @_; $o->frequency(@a) },
    'range-start'  => sub { my ($o, @a) = @_; $o->start(@a) },
    'range-end'    => sub { my ($o, @a) = @_; $o->end(@a) },
    'base'         => sub { my ($o, @a) = @_; my @r = $o->basedate(@a); $r[0] },
    'occurrences'  => sub { my ($o, @a) = @_; [ map { dg_date($_) } $o->dates(@a) ] },
    'occurrence'   => sub { my ($o, @a) = @_; my @r = $o->nth(@a); [ dg_date($r[0]), $r[1] ] },
    'following'    => sub { my @r = $_[0]->next; [ dg_date($r[0]), $r[1] ] },
    'preceding'    => sub { my @r = $_[0]->prev; [ dg_date($r[0]), $r[1] ] },
);

sub dg_argument {
    my ($values, $arg) = @_;
    return $values->{ $arg->{value} } if ref($arg) eq 'HASH' && exists $arg->{value};
    return [ map { dg_argument($values, $_) } @$arg ] if ref($arg) eq 'ARRAY';
    return $arg;
}

sub dg_run {
    my ($request) = @_;
    my $root = Date::Manip::Date->new;
    $root->config(@dg_profile, 'forcedate',
                  '2040-02-28-10:20:30,' . ($request->{zone} || 'Etc/UTC'));
    my @keep;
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
                $root->config('configfile', "$file");
            } else {
                my @args = map { dg_argument(\%values, $_) } @{ $action->{args} || [] };
                my $object = $values{$name} or die "no value $name\n";
                my $code = $dg_call{$do} or die "unknown action $do\n";
                $reply = dg_plain(scalar $code->($object, @args));
            }
            1;
        };
        push @replies, $ok ? { reply => $reply } : { refused => "$@" };
    }
    return \@replies;
}

return { 'script.run' => \&dg_run };
