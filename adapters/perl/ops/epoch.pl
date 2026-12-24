use strict;
use warnings;
use FindBin ();

my $ops = do "$FindBin::Bin/ops/calendar-call.pl" or die "calendar-call: $@ $!";
my $lib = do "$FindBin::Bin/ops/calendar-lib.pl" or die "calendar-lib: $@ $!";

# One stored date value, driven by a list of actions; returns one result each.
$ops->{'epoch.stored'} = sub {
    my ($r) = @_;
    my $date = $lib->{open}->('value')->{object};
    my @out;
    for my $a (@{ $r->{actions} }) {
        my ($what, $arg) = @$a;
        my $got =
              $what eq 'parse'     ? $date->parse($arg)
            : $what eq 'epoch'     ? scalar $date->secs_since_1970_GMT
            : $what eq 'set-epoch' ? scalar $date->secs_since_1970_GMT($arg)
            : $what eq 'error'     ? $date->err
            : $what eq 'wall'      ? [ $date->value ]
            : $what eq 'zone'      ? scalar(($date->printf('%Z') eq 'UTC') ? 'Etc/UTC' : $date->printf('%Z'))
            : die "unknown action $what\n";
        push @out, $lib->{plain}->($got);
    }
    return \@out;
};
return $ops;
