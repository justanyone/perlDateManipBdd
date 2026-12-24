# Instants and periods around civil-time transitions.
use strict;
use warnings;
use Date::Manip::Date;

sub ztb_base {
    my $date = Date::Manip::Date->new;
    $date->config(Defaults => 1, ForceDate => '2040-02-28-10:20:30,Etc/UTC',
                  Language => 'English', Encoding => 'ASCII', DateFormat => 'US');
    return $date;
}

sub ztb_fields { return [ map { $_ + 0 } split /\D+/, $_[0] ] }
sub ztb_civil { return sprintf '%04d-%02d-%02d %02d:%02d:%02d', @{ $_[0] } }

sub ztb_offset {
    my ($parts) = @_;
    my $sign = (grep { $_ < 0 } @$parts) ? '-' : '+';
    return sprintf '%s%02d:%02d:%02d', $sign, map { abs } @$parts;
}

sub ztb_record {
    my ($p) = @_;
    return { utc_start => ztb_civil($p->[0]), wall_start => ztb_civil($p->[1]),
             offset => ztb_offset($p->[3]), abbreviation => $p->[4], dst => $p->[5] + 0,
             utc_end => ztb_civil($p->[6]), wall_end => ztb_civil($p->[7]) };
}

return {
    'boundary.convert-instant' => sub {
        my ($request) = @_;
        my $base = ztb_base();
        my $tz = $base->tz;
        my $utc = ztb_fields($request->{utc});
        my ($status, $local, $offset, $dst, $abbreviation) =
          $tz->convert_from_gmt($utc, $request->{zone});
        my @period = $tz->date_period($utc, $request->{zone}, 0);
        my $date = $base->new_date;
        my $parsed = $date->parse($request->{utc});
        my $parse_error = $date->err;
        my $before = ztb_civil([ $date->value ]);
        my $converted = $date->convert($request->{zone});
        return {
            status => $status, local => ztb_civil($local), offset => ztb_offset($offset),
            dst => $dst + 0, abbreviation => $abbreviation,
            period => ztb_record($period[0]),
            parse_status => $parsed, parse_error => $parse_error,
            convert_status => $converted, convert_error => $date->err,
            before => $before,
            rendered => scalar $date->printf('%Y-%m-%d %H:%M:%S %Z %z'),
            fields => [ map { $_ + 0 } (scalar $date->value) =~
              /^(\d{4})(\d\d)(\d\d)(\d\d):(\d\d):(\d\d)$/ ],
        };
    },
    'boundary.wall-period' => sub {
        my ($request) = @_;
        my @reply = ztb_base()->tz->date_period(ztb_fields($request->{wall}), $request->{zone},
                                                1, $request->{selector});
        return [ map { ztb_record($_) } grep { defined } @reply ];
    },
    'boundary.periods' => sub {
        my ($request) = @_;
        my $tz = ztb_base()->tz;
        return {
            beginning => [ map { ztb_record($_) } $tz->periods($request->{zone}, $request->{year}) ],
            intersecting => [ map { ztb_record($_) } $tz->all_periods($request->{zone}, $request->{year}) ],
        };
    },
};
