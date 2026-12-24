# Perl carriers of the edge-parsing family, loaded by edge-parsing.pl: argument kinds,
# contexts, caller-side variables and message texts.
use strict;
use warnings;
use Date::Manip::Date;

{
    package EdgeNative::Text;
    use overload '""' => sub { $_[0]{text} }, fallback => 1;
}

my %argument = (
    'an undefined value'        => sub { undef },
    'the number 20411017'       => sub { 20411017 },
    'the number 2041.5'         => sub { 2041.5 },
    'the number 0'              => sub { 0 },
    'an array reference'        => sub { ['2041-10-17'] },
    'an object that reads as 2041-10-17' => sub { bless { text => '2041-10-17' }, 'EdgeNative::Text' },
    'a character string'        => sub { "31 ao\x{fb}t 2041" },
    'a character string with the wide flag' => sub { my $t = "31 ao\x{fb}t 2041"; utf8::upgrade($t); $t },
    'UTF-8 bytes'               => sub { "31 ao\xc3\xbbt 2041" },
    'UTF-8 bytes with the wide flag' => sub { my $t = "31 ao\xc3\xbbt 2041"; utf8::upgrade($t); $t },
    'a wide character string'   => sub { "17 \x{43e}\x{43a}\x{442}\x{44f}\x{431}\x{440}\x{44f} 2041" },
);

my $fresh = sub {
    my ($request) = @_;
    my $date = Date::Manip::Date->new;
    $date->config(Defaults => 1, Language => $request->{language} || 'English',
                  DateFormat => 'non-US', ForceDate => '2041-10-17-09:00:00,Etc/UTC');
    return $date;
};

return {
    'native.read' => sub {
        my ($request) = @_;
        my $date   = $fresh->($request);
        my $status = $date->parse($argument{ $request->{argument} }->());
        return { status => $status, value => scalar $date->value, error => $date->err };
    },
    'native.contexts' => sub {
        my ($request) = @_;
        my $date   = $fresh->($request);
        my $status = $date->parse($request->{text});
        my @fields = $date->value;
        my $text   = $date->value;
        my @many   = $date->printf('%Y', '%m', '%d');
        my $one    = $date->printf('%Y', '%m', '%d');
        my @none   = $date->printf;
        return { status => $status, fields => \@fields, text => $text,
                 many => \@many, one => $one, none => scalar @none };
    },
    'native.caller' => sub {
        my ($request) = @_;
        my $date = $fresh->($request);
        my $text = $request->{text};
        local $_ = 'topic';
        local $@ = 'pending';
        'left-right' =~ /(\w+)-(\w+)/ or die;
        $date->parse($text);
        return { text => $text, topic => $_, pending => $@, captures => "$1/$2" };
    },
    'native.error' => sub {
        my ($request) = @_;
        my $date = $fresh->($request);
        $date->parse($request->{text});
        my $error = $date->err;
        $date->err(1);
        return { error => $error, cleared => $date->err };
    },
};
