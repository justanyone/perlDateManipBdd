use strict;
use warnings;
use Cwd ();
use File::Temp ();

my $civil = sub {
    my ($value) = @_;
    return '' if !defined $value || $value eq '';
    return "$1-$2-$3 $4" if $value =~ /^(\d{4})(\d\d)(\d\d)(\d\d:\d\d:\d\d)$/;
    return $value;
};
my $category = sub {
    my ($text) = @_;
    return 'missing-file'    if $text =~ /file doesn't exist/;
    return 'unreadable-file' if $text =~ /file not readable|unable to open/;
    return 'unknown-setting' if $text =~ /invalid config variable/;
    return 'unknown-section' if $text =~ /unknown section/;
    return "other: $text";
};

return {
    # Apply ordered settings (some naming files) and then parse one text.
    'config.load-and-parse' => sub {
        my ($request) = @_;
        my $home = Cwd::getcwd();
        my $dir  = File::Temp->newdir;
        chdir "$dir" or die "chdir: $!\n";
        for my $name (keys %{ $request->{files} }) {
            open my $fh, '>:raw', $name or die "write $name: $!\n";
            my $body = $request->{files}{$name};
            utf8::encode($body);
            print {$fh} $body;
            close $fh;
        }

        my (@warnings, $date);
        local $SIG{__WARN__} = sub { push @warnings, "$_[0]" };
        if ($request->{profile} eq 'object') {
            require Date::Manip::Date;
            $date = Date::Manip::Date->new;
            $date->config(map { @$_ } @{ $request->{background} });
        } else {
            require Date::Manip::DM6;
            Date::Manip::DM6::Date_Init(map { "$_->[0]=$_->[1]" } @{ $request->{background} });
        }
        die "setup warned: @warnings\n" if @warnings;

        my $printed = '';
        my %out;
        {
            local *STDOUT;
            open STDOUT, '>', \$printed or die $!;
            my $ok = eval {
                if ($date) {
                    $date->config(map { @$_ } @{ $request->{settings} });
                } else {
                    Date::Manip::DM6::Date_Init(map { "$_->[0]=$_->[1]" }
                                                @{ $request->{settings} });
                }
                1;
            };
            if (!$ok) {
                $out{exception} = $@ =~ /invalid Date::Manip config file line:\n\s*(.*)\n/
                    ? { kind => 'invalid-configuration-line', line => $1 }
                    : { kind => 'other', line => "$@" };
            }
            $out{diagnostics} = [ map { $category->($_) } @warnings ];
            @warnings = ();
            if ($date) {
                $out{date_order} = $date->get_config('dateformat');
                my $parsed = $date->new_date;
                $out{parsed} = $parsed->parse($request->{text})
                    ? '' : $civil->(scalar $parsed->value);
            } else {
                $out{parsed} = $civil->(Date::Manip::DM6::ParseDate($request->{text}));
            }
        }
        chdir $home or die "chdir: $!\n";
        $out{later} = [ @warnings, length $printed ? $printed : () ];
        return \%out;
    },
};
