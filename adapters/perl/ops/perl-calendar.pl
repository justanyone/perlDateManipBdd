# Perl-only carrier: one native call observed in scalar and in list context.
use strict;
use warnings;
use FindBin ();

my $lib = do "$FindBin::Bin/ops/calendar-lib.pl" or die "calendar-lib: $@ $!";

sub type_of { my ($v) = @_; return !defined $v ? 'undefined' : (ref($v) || 'scalar') }

return {
    'native.call' => sub {
        my ($r) = @_;
        my (@setup_warnings, $ctx);
        {
            local $SIG{__WARN__} = sub { push @setup_warnings, "$_[0]" };
            $ctx = $lib->{open}->($r->{profile}, language => $r->{language},
                                  short_year => $r->{short_year});
        }
        my %out = (load_warnings => $ctx->{load_warnings},
                   setup => { return => $lib->{plain}->($ctx->{setup_return}),
                              return_type => type_of($ctx->{setup_return}),
                              config => $ctx->{config},
                              warnings => \@setup_warnings });
        return \%out unless defined $r->{function};
        my $object = $ctx->{object};
        my $name = $r->{function};
        my $code = $object
            ? sub { $object->$name(@{ $r->{args} }) }
            : sub { $ctx->{module}->can($name)->(@{ $r->{args} }) };
        for my $context (qw(scalar list)) {
            my (@warnings, @got, $exception, %call);
            if ($object) { $object->err(1); $call{error_before} = $object->err }
            {
                local $SIG{__WARN__} = sub { push @warnings, "$_[0]" };
                $call{completed} = eval {
                    if ($context eq 'list') { @got = $code->() }
                    else { $got[0] = $code->() }
                    1;
                } ? 1 : 0;
                $exception = "$@" unless $call{completed};
            }
            $call{error_after} = $object->err if $object;
            $call{warnings} = \@warnings;
            $call{exception} = $exception;
            if ($call{completed}) {
                if ($context eq 'list') {
                    $call{return} = $lib->{plain}->(\@got);
                    $call{count} = @got;
                    $call{types} = [ map { type_of($_) } @got ];
                } else {
                    $call{return} = $lib->{plain}->($got[0]);
                    $call{type} = type_of($got[0]);
                }
            }
            $out{$context} = \%call;
        }
        return \%out;
    },
    'native.setup-record' => sub {
        my ($r) = @_;
        my $ctx = $lib->{open}->($r->{profile});
        my %out = (configuration => $ctx->{setup_return},
                   configuration_type => type_of($ctx->{setup_return}),
                   load_warnings => $ctx->{load_warnings});
        if ($r->{profile} eq 'service') {
            require Date::Manip::Date;
            my $date = Date::Manip::Date->new;
            $out{constructor} = ref $date;
            $out{service} = ref $date->base;
            $out{version} = $date->version;
            $out{zone} = [ $date->tz->tzdata, $date->tz->tzcode ];
        } else {
            $out{version} = $ctx->{module}->can('DateManipVersion')->();
        }
        return \%out;
    },
};
