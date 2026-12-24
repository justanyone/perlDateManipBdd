use strict;
use warnings;
use FindBin ();

my $session = do "$FindBin::Bin/ops/edge-text-lib.pl";
die $@ || $! unless ref $session eq 'CODE';

return { 'text.session' => $session };
