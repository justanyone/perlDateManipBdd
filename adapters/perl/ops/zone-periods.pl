# Timezone period queries.
use strict;
use warnings;
use Digest::SHA qw(sha256_hex);
use Date::Manip::Date;

sub zp_service {
    my $date = Date::Manip::Date->new;
    $date->config(Defaults => 1, ForceDate => '2040-02-28-10:20:30,Etc/UTC',
                  Language => 'English', Encoding => 'ASCII', DateFormat => 'US');
    return $date->tz;
}

sub zp_civil { return sprintf '%04d-%02d-%02d %02d:%02d:%02d', @{ $_[0] } }

sub zp_offset {
    my ($parts) = @_;
    my $sign = (grep { $_ < 0 } @$parts) ? '-' : '+';
    return sprintf '%s%02d:%02d:%02d', $sign, map { abs } @$parts;
}

sub zp_record {
    my ($p) = @_;
    return { utc_start => zp_civil($p->[0]), wall_start => zp_civil($p->[1]),
             offset => zp_offset($p->[3]), abbreviation => $p->[4], dst => $p->[5] + 0,
             utc_end => zp_civil($p->[6]), wall_end => zp_civil($p->[7]) };
}

sub zp_copy {
    my ($value) = @_;
    return undef unless defined $value;
    return [ map { zp_copy($_) } @$value ] if ref $value eq 'ARRAY';
    return $value;
}

my %zp_method = ('beginning' => 'periods', 'intersecting' => 'all_periods');

return {
    # A year range: omitted years are absent, a single year lists that year.
    'periods.list' => sub {
        my ($request) = @_;
        my $tz = zp_service();
        my @args = ($request->{zone});
        if (($request->{start_year_presence} || '') eq 'omitted') {
            push @args, undef, $request->{end_year};
        } else {
            push @args, $request->{start_year};
            push @args, $request->{end_year}
              if exists $request->{end_year} && $request->{end_year} != $request->{start_year};
        }
        return [ map { zp_record($_) } $tz->periods(@args) ];
    },
    'periods.all' => sub {
        my ($request) = @_;
        return [ map { zp_record($_) } zp_service()->all_periods($request->{zone}, $request->{year}) ];
    },
    'periods.for-date' => sub {
        my ($request) = @_;
        my $tz = zp_service();
        my @args = ($request->{date}, $request->{zone});
        push @args, $request->{wall_clock} ? 1 : 0, $request->{isdst} if exists $request->{wall_clock};
        my @reply = $tz->date_period(@args);
        return [ map { zp_record($_) } grep { defined } @reply ];
    },
    # The same list read twice must not be changed by a caller's edit.
    'periods.copy-check' => sub {
        my ($request) = @_;
        my $tz = zp_service();
        my $method = $zp_method{ $request->{selection} };
        my @first = $tz->$method($request->{zone}, $request->{year});
        my @before = map { zp_record($_) } @first;
        $first[0][4] = 'changed';
        $first[0][0][0] = 1;
        my @second = map { zp_record($_) } $tz->$method($request->{zone}, $request->{year});
        return { first => \@before, second => \@second };
    },
    'periods.native' => sub {
        my ($request) = @_;
        my $tz = zp_service();
        my $method = $request->{callable};
        my $json = JSON::PP->new->canonical->allow_nonref;
        my @args = map {
            $_->{type} eq 'absent' ? undef
              : $_->{type} eq 'field-list' ? [ @{ $_->{value} } ]
              : $_->{value}
        } @{ $request->{arguments} };
        my %out;
        for my $context (qw(scalar list)) {
            my (@warnings, @list, $scalar, $exception, $done);
            my $printed = '';
            my $before = $tz->err;
            {
                local $SIG{__WARN__} = sub {
                    my $text = "$_[0]";
                    $text =~ s/\n$//;
                    $text =~ s/, <STDIN> line \d+\.$/./;
                    $text =~ s{ at \S*(Date/Manip/\S+) line (\d+)\.}{ at $1 line $2.};
                    $text =~ s{ at \S*ops/\S+ line \d+\.}{};
                    push @warnings, $text;
                };
                open my $capture, '>', \$printed or die $!;
                local *STDOUT = $capture;
                $done = eval {
                    if ($context eq 'list') { @list = $tz->$method(@args) }
                    else { $scalar = $tz->$method(@args) }
                    1;
                };
                $exception = "$@" unless $done;
            }
            if (defined $exception) {
                $exception =~ s/\n$//;
                $exception =~ s/, <STDIN> line \d+\.$/./;
                $exception =~ s{ at \S*(Date/Manip/\S+) line (\d+)\.}{ at $1 line $2.};
            }
            my %row = (warnings => \@warnings, exception => $exception, printed => $printed,
                       error_before => $before, error_after => scalar $tz->err);
            if (!$done) {
                $row{result} = 'no return';
            } elsif ($context eq 'list') {
                my $records = ($method eq 'date_period' && !@list) ? [] : zp_copy(\@list);
                $row{result} = scalar(@list) . ' records';
                $row{hash} = sha256_hex($json->encode($records));
            } else {
                $row{result} = !defined $scalar ? 'undefined'
                  : ref $scalar ? 'period record' : "number $scalar";
            }
            $out{$context} = \%row;
        }
        return \%out;
    },
};
