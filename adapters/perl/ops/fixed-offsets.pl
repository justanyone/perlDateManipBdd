# Parsing civil times that carry an offset, abbreviation or zone name.
use strict;
use warnings;
use Date::Manip::Date;

sub fo_base {
    my $date = Date::Manip::Date->new;
    $date->config(Defaults => 1, ForceDate => '2040-02-28-10:20:30,Etc/UTC',
                  Language => 'English', Encoding => 'ASCII', DateFormat => 'non-US');
    return $date;
}

return {
    'offset.parse' => sub {
        my ($request) = @_;
        my %env = %{ $request->{environment} || {} };
        local @ENV{ keys %env } = values %env;
        my $base = fo_base();
        for my $preference (@{ $request->{preferences} || [] }) {
            $base->tz->define_offset(@$preference);
        }
        my $date = $base->new_date;
        my $status = $date->parse($request->{text});
        my %out = (status => $status, error => scalar $date->err);
        if (!$status) {
            my @list = $date->value;
            $out{parsed} = scalar $date->value;
            $out{fields} = [ map { $_ + 0 } @list ];
            $out{utc} = scalar $date->value('gmt');
            $out{formatted} = $date->printf('%Y-%m-%d %H:%M:%S %z %Z');
            $out{zone} = $date->printf('%N');
        }
        return \%out;
    },
    # The same date value read in both calling contexts after a failed parse.
    'offset.native-failure' => sub {
        my ($request) = @_;
        my $date = fo_base()->new_date;
        my $status = $date->parse($request->{text});
        my @warnings;
        local $SIG{__WARN__} = sub { push @warnings, 'warning' };
        my $value = $date->value;
        my @list = $date->value;
        return { status => $status, error => scalar $date->err,
                 scalar => !defined $value ? 'undefined scalar' : $value eq '' ? 'empty text' : "text $value",
                 list => 'list of ' . scalar(@list), warnings => scalar @warnings };
    },
};
