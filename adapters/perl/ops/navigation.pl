use strict;
use warnings;
use FindBin ();

my $lib = do "$FindBin::Bin/ops/calendar-lib.pl" or die "calendar-lib: $@ $!";

sub observe {
    my ($date, $zoned) = @_;
    my %o = (text => scalar($date->value), fields => [ $date->value ]);
    if ($zoned) {
        $o{local} = scalar $date->value('local');
        $o{utc} = scalar $date->value('gmt');
    }
    $o{error_text} = $date->err;
    $o{has_error} = $o{error_text} eq '' ? 0 : 1;
    return \%o;
}

return {
    'nav.functional' => sub {
        my ($r) = @_;
        my $ctx = $lib->{open}->($r->{profile});
        my $name = $r->{direction} eq 'next' ? 'Date_GetNext' : 'Date_GetPrev';
        my (@warnings, $value, $exception);
        my $completed;
        {
            local $SIG{__WARN__} = sub { push @warnings, "$_[0]" };
            $completed = eval {
                $value = $ctx->{module}->can($name)->($r->{text}, @{ $r->{args} });
                1;
            } ? 1 : 0;
            $exception = "$@" unless $completed;
        }
        return { completed => $completed, value => $value, exception => $exception,
                 warnings => \@warnings, load_warnings => $ctx->{load_warnings} };
    },
    'nav.stored' => sub {
        my ($r) = @_;
        my $anchor = $lib->{open}->('value')->{object};
        my %receiver = %{ $r->{receiver} };
        my $date = $anchor->new_date;
        $date->parse($receiver{text}) if defined $receiver{text};
        $date->parse($receiver{then_parse}) if defined $receiver{then_parse};
        my %out;
        my @warnings;
        local $SIG{__WARN__} = sub { push @warnings, "$_[0]" };
        my $method = $r->{direction} eq 'next' ? 'next' : 'prev';
        $out{status} = scalar $date->$method(@{ $r->{args} });
        $out{error_text} = $date->err;
        $out{has_error} = $out{error_text} eq '' ? 0 : 1;
        $out{after} = observe($date, 1);
        if ($out{status} || $out{has_error}) {
            $out{clear_return} = scalar $date->err(1);
            $out{cleared_error} = $date->err;
            $out{cleared} = observe($date, 1);
        }
        $out{warnings} = \@warnings;
        return \%out;
    },
};
