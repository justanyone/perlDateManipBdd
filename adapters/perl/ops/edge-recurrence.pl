# Edge cases: recurrence. All actions live in edge-cz-lib.pl.
use strict;
use warnings;
use FindBin ();

return do "$FindBin::Bin/ops/edge-cz-lib.pl" || die $@ || $!;
