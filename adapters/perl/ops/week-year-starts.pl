use strict;
use warnings;
use Date::Manip::Base;

# Location of the pinned library, so that warning text is stable across trees.
(my $lib = $INC{'Date/Manip/Base.pm'}) =~ s{Date/Manip/Base\.pm\z}{};

my $invoke = sub {
    my ($base, $operation, @args) = @_;
    return $base->weeks_in_year(@args) if $operation eq 'weeks_in_year';
    return $base->week1_day1(@args)    if $operation eq 'week1_day1';
    return $base->config(@args)        if $operation eq 'config';
    die "unknown operation $operation\n";
};

# One call in one context, with its warnings.
my $channel = sub {
    my ($list, $call) = @_;
    my @warnings;
    local $SIG{__WARN__} = sub { (my $w = "$_[0]") =~ s/\Q$lib\E/<lib>\//g;
        $w =~ s/, <STDIN> line \d+//;
        push @warnings, $w };
    my $value;
    my $printed = '';
    {
        local *STDOUT;
        open STDOUT, '>', \$printed or die $!;
        if ($list) { $value = [ $call->() ] }
        else       { $value = scalar $call->() }
    }
    return { value => $value, warnings => \@warnings, stdout => $printed };
};

return {
    # Portable sequence on one calendar service.
    'calendar.week-start-sequence' => sub {
        my ($request) = @_;
        my $base = Date::Manip::Base->new;
        my @trace;
        for my $step (@{ $request->{steps} }) {
            my @warnings;
            local $SIG{__WARN__} = sub { push @warnings, "$_[0]" };
            if ($step->{kind} eq 'start') {
                my @args  = @{ $step->{arguments} };
                my $start = $base->week1_day1(@args);
                push @trace, { fields => $start, diagnostic => @warnings ? 1 : 0 };
            } else {
                $base->config(@{ $step->{setting} });
                push @trace, { outcome => @warnings ? 'rejected' : 'accepted' };
            }
        }
        return \@trace;
    },
    # One native step after the earlier requests made on the same service.
    'calendar.native-step' => sub {
        my ($request) = @_;
        my $base = Date::Manip::Base->new;
        $base->config(map { split /=/, $_, 2 } @{ $request->{configuration} });
        for my $prior (@{ $request->{prior} }) {
            my ($operation, $args) = @$prior;
            my $call = sub { $invoke->($base, $operation, @$args) };
            $channel->(0, $call);
            next if $operation eq 'config';
            $channel->(0, $call);
            $channel->(1, $call);
        }
        my $operation = $request->{operation};
        my $call = sub { $invoke->($base, $operation, @{ $request->{arguments} }) };
        my %out = (error_before => $base->err);
        $out{scalar} = $channel->(0, $call);
        if ($operation ne 'config') {
            $out{repeated} = $channel->(0, $call);
            $out{list}     = $channel->(1, $call);
        }
        $out{error_after} = $base->err;
        return \%out;
    },
};
