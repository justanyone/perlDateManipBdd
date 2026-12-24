use strict;
use warnings;
use FindBin ();

my $session = do "$FindBin::Bin/ops/edge-text-lib.pl";
die $@ || $! unless ref $session eq 'CODE';
my $native = do "$FindBin::Bin/ops/edge-parsing-native.pl";
die $@ || $! unless ref $native eq 'HASH';

return { 'text.session' => $session, %$native };
