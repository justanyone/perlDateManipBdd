#!/usr/bin/env perl
# Original reference probe for public timezone period methods.
use strict;
use warnings;
use Config ();
use FindBin qw($Bin);
use JSON::PP;

my $id = shift @ARGV // die "case ID required\n";
die "unexpected arguments\n" if @ARGV;
my $root = "$Bin/../../..";

sub read_json {
    open my $fh, '<', $_[0] or die "$_[0]: $!";
    return decode_json(do { local $/; <$fh> });
}
sub type_of { !defined $_[0] ? 'undefined' : ref($_[0]) || 'scalar' }
sub capture {
    my ($context,$code)=@_;
    my (@warnings,@list,$scalar,$exception,$completed); my $stdout='';
    { local $SIG{__WARN__}=sub {push @warnings,$_[0]}; open local *STDOUT,'>',\$stdout or die $!;
      $completed=eval { $context eq 'list' ? (@list=$code->()) : ($scalar=scalar $code->()); 1 };
      $exception=$completed ? undef : "$@"; }
    my %r=(call_completed=>$completed?JSON::PP::true:JSON::PP::false,context=>$context,
           exception=>$exception,warnings=>\@warnings,stdout=>$stdout);
    if ($completed && $context eq 'list') {
       $r{return}=\@list; $r{return_type}='list'; $r{return_count}=scalar @list;
       $r{return_element_types}=[map {type_of($_)} @list];
    } elsif ($completed) { $r{return}=$scalar; $r{return_type}=type_of($scalar); }
    return \%r;
}
sub args_from {
    my ($spec)=@_; my @args;
    for my $item (@$spec) {
       my $t=$item->{type};
       push @args, $t eq 'absent' ? undef : $t eq 'field-list' ? [@{$item->{value}}] : $item->{value};
    }
    return @args;
}

my $manifest=read_json("$root/docs/research/zone-period-family/cases.json");
my ($case)=grep {$_->{case_id} eq $id} @{$manifest->{cases}};
die "unknown case\n" unless $case;
my $profiles=read_json("$root/docs/automation/reference-profiles.json");
my ($fixture)=grep {$_->{name} eq 'oo'} @{$profiles->{profiles}};

my (@load_warnings,$load_exception,$load_completed); my $load_stdout='';
{ local $SIG{__WARN__}=sub {push @load_warnings,$_[0]}; open local *STDOUT,'>',\$load_stdout or die $!;
  $load_completed=eval {require Date::Manip::Date; 1}; $load_exception=$load_completed?undef:"$@"; }
die "load failed\n" unless $load_completed;

my %out=(case_id=>$id,operation_id=>$case->{operation_id},group=>$case->{group},
 classification=>$case->{classification},argument_spec=>$case->{argument_spec},request=>$case->{request},
 perl_version=>"$^V",perl_archname=>$Config::Config{archname},distribution_version=>$Date::Manip::Date::VERSION,
 module_load=>{call_completed=>JSON::PP::true,exception=>undef,warnings=>\@load_warnings,stdout=>$load_stdout});
die "wrong version\n" unless $out{distribution_version} eq '7.00';

my ($date,$tz);
$out{constructor}=capture('scalar',sub {$date=Date::Manip::Date->new(); return ref($date)});
$out{configuration}=capture('scalar',sub {my @p=map {split /=/,$_,2} @{$fixture->{configuration}}; return $date->config(@p)});
$out{version}=capture('scalar',sub {return $date->version()});
$out{zone_service}=capture('scalar',sub {$tz=$date->tz(); return ref($tz)});
$out{tzdata}=capture('scalar',sub {return $tz->tzdata()});
$out{tzcode}=capture('scalar',sub {return $tz->tzcode()});

my %method_for=('zone.list-periods'=>'periods','zone.list-all-periods'=>'all_periods','zone.period-for-date'=>'date_period');
my $method=$method_for{$case->{operation_id}} // die "unknown operation\n";
$out{callable}=$method;
my @args=args_from($case->{argument_spec});
for my $context (qw(scalar list)) {
    my %sequence;
    $sequence{error_before}=capture('scalar',sub {return $tz->err()});
    $sequence{call}=capture($context,sub {return $tz->$method(@args)});
    $sequence{error_after}=capture('scalar',sub {return $tz->err()});
    $out{$context}=\%sequence;
}
$out{loaded_modules}={map {$_=>$INC{$_}} sort grep {/^Date\/Manip\//} keys %INC};
print JSON::PP->new->canonical->encode(\%out),"\n";
