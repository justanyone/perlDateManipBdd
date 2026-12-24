#!/usr/bin/env perl
# Research-side adapter: JSON batch on stdin, JSON results on stdout.
# Each family file ops/<family>.pl returns { operation_name => sub($request) }.
use strict;
use warnings;
use FindBin qw($Bin);
use JSON::PP;
use lib "$FindBin::Bin/../../local/date-manip-7.00/lib/perl5";

my $json = JSON::PP->new->utf8->canonical->allow_nonref->allow_blessed->convert_blessed;
my $input = do { local $/; <STDIN> };
my $batch = $json->decode($input);
my $family = $batch->{family};
die "bad family name\n" unless $family =~ /\A[a-z0-9-]+\z/;
my $ops = do "$Bin/ops/$family.pl";
die "cannot load family $family: " . ($@ || $!) . "\n" unless ref $ops eq 'HASH';

# Library output must not corrupt the protocol channel.
open my $protocol, '>&', \*STDOUT or die $!;
open STDOUT, '>&', \*STDERR or die $!;

my @results;
for my $request (@{ $batch->{requests} }) {
    my $handler = $ops->{ $request->{op} } or die "unknown operation $request->{op}\n";
    my @warnings;
    my ($value, $ok);
    {
        local $SIG{__WARN__} = sub { push @warnings, "$_[0]" };
        $ok = eval { $value = $handler->($request); 1 };
    }
    push @results, $ok
        ? { completed => JSON::PP::true, value => $value, warnings => \@warnings }
        : { completed => JSON::PP::false, error => "$@", warnings => \@warnings };
}
print {$protocol} $json->encode({ results => \@results });
