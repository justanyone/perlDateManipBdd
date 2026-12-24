use strict;
use warnings;
use FindBin ();

my $ops = do "$FindBin::Bin/ops/calendar-call.pl" or die "calendar-call: $@ $!";
return $ops;
