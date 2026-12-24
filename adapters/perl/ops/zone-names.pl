# Zone names: aliases, preferences, resolution, discovery and date/zone settings.
use strict;
use warnings;
use Cwd ();
use File::Path ();
use File::Temp ();
use POSIX ();
use Date::Manip::Date;

sub zn_service {
    my $date = Date::Manip::Date->new;
    $date->config(Defaults => 1, ForceDate => '2040-02-28-10:20:30,Etc/UTC',
                  Language => 'English', Encoding => 'ASCII', DateFormat => 'US');
    return ($date, $date->tz);
}

my %zn_reason = (1 => 'unknown abbreviation', 2 => 'unknown zone',
                 3 => 'zone has not used abbreviation');
my %zn_offset_reason = (1 => 'offset used by no zone', 2 => 'offset has no zone of that kind',
                        3 => 'unknown zone', 4 => 'zone has not used offset',
                        5 => 'zone has not used offset with that kind', 9 => 'invalid offset');

sub zn_preference {
    my ($reasons, $args, @reply) = @_;
    return { kind => 'accepted', result => [] } unless @reply;
    return { kind => 'reset accepted', result => [@reply] } if $reply[0] == 0;
    return { kind => 'rejected', result => [@reply], reason => $reasons->{ $reply[0] } };
}

# Arguments may be text, or a list of numbers (6 = civil time, 3 = offset).
my %zn_op = (
    'define zone alias' => sub {
        my ($s, $args) = @_;
        my $status = $s->{tz}->define_alias(@$args);
        return { kind => $status ? 'rejected' : 'accepted', status => $status };
    },
    'set abbreviation zone preference' => sub {
        my ($s, $args) = @_;
        my @reply = $s->{tz}->define_abbrev(@$args);
        return zn_preference(\%zn_reason, $args, @reply);
    },
    'set offset zone preference' => sub {
        my ($s, $args) = @_;
        my @reply = $s->{tz}->define_offset(@$args);
        @reply = () if @reply == 1 && !$reply[0] && !(@$args == 1 || lc($args->[-1]) eq 'reset');
        return zn_preference(\%zn_offset_reason, $args, @reply);
    },
    'resolve first matching zone' => sub {
        my ($s, $args) = @_;
        my $value = $s->{tz}->zone(@$args);
        return { kind => 'unrecognized request', value => undef } unless defined $value;
        return { kind => 'no matching zone', value => '' } if $value eq '';
        return { kind => 'first matching zone', value => $value };
    },
    'resolve all matching zones' => sub {
        my ($s, $args) = @_;
        my @values = $s->{tz}->zone(@$args);
        return { kind => 'unrecognized request', value => undef } if @values == 1 && !defined $values[0];
        return { kind => 'matching zones', values => \@values };
    },
    'current zone' => sub {
        my ($s, $args) = @_;
        return { kind => 'current zone', value => $s->{tz}->curr_zone(@$args) };
    },
    'data versions' => sub {
        my ($s) = @_;
        return { data => $s->{tz}->tzdata, rules => $s->{tz}->tzcode };
    },
    'set date setting' => sub {
        my ($s, $args) = @_;
        $s->{date}->config(@$args);
        return { kind => 'applied' };
    },
    'read current instant' => sub {
        my ($s, $args) = @_;
        my $now = $s->{date}->new_date;
        $now->parse('now');
        return { kind => 'current instant', value => $now->printf($args->[0]) };
    },
    'set environment' => sub {
        my ($s, $args) = @_;
        my ($name, $value) = @$args;
        if (defined $value) { $ENV{$name} = $value } else { delete $ENV{$name} }
        POSIX::tzset();
        return { kind => 'applied' };
    },
    'set program variable' => sub {
        my ($s, $args) = @_;
        no strict 'refs';
        ${"main::$args->[0]"} = $args->[1];
        return { kind => 'applied' };
    },
    # File lines in a private directory; "@dir" in later arguments is that directory.
    'write file' => sub {
        my ($s, $args) = @_;
        my ($name, @lines) = @$args;
        my $path = "$s->{dir}/$name";
        (my $parent = $path) =~ s{/[^/]*$}{};
        File::Path::make_path($parent);
        open my $fh, '>', $path or die "$path: $!";
        print {$fh} map { "$_\n" } @lines;
        close $fh;
        return { kind => 'applied' };
    },
    'link file' => sub {
        my ($s, $args) = @_;
        symlink "$s->{dir}/$args->[1]", "$s->{dir}/$args->[0]" or die "symlink: $!";
        return { kind => 'applied' };
    },
    'restrict file' => sub {
        my ($s, $args) = @_;
        chmod 0, "$s->{dir}/$args->[0]" or die "chmod: $!";
        return { kind => 'applied' };
    },
    'discovery methods' => sub {
        my ($s, $args) = @_;
        my @methods = @$args;
        s/^\@dir/$s->{dir}/ for grep { defined } @methods;
        $s->{tz}->curr_zone_methods(@methods);
        return { kind => 'applied' };
    },
    # Stand-in for the Windows registry, which only the Windows method reads.
    'registry' => sub {
        my ($s, $args) = @_;
        zn_fake_registry($args->[0]);
        return { kind => 'applied' };
    },
);

sub zn_fake_registry {
    my ($spec) = @_;
    $INC{'Win32/TieRegistry.pm'} = __FILE__;
    no strict 'refs';
    no warnings qw(redefine once);
    *{'Win32::TieRegistry::KEY_READ'} = sub () { 1 };
    *{'Win32::TieRegistry::new'} = sub { return defined $spec ? bless({ tree => $spec }, 'Win32::TieRegistry') : undef };
    *{'Win32::TieRegistry::Open'} = sub {
        my ($self, $path) = @_;
        $path =~ s{/$}{};
        my $node = $self->{tree};
        for my $part (split m{/}, $path) {
            return undef unless $node = $node->{$part};
        }
        return bless { tree => $node }, 'Win32::TieRegistry';
    };
    *{'Win32::TieRegistry::GetValue'} = sub {
        my ($self, $name) = @_;
        my $value = $self->{tree}{$name};
        $value =~ s/<NUL>/\0/g if defined $value;    # text files cannot hold NUL
        return $value;
    };
    *{'Win32::TieRegistry::SubKeyNames'} = sub { return sort keys %{ $_[0]{tree} } };
}

sub zn_scalar_text {
    my ($value) = @_;
    return 'completed with undefined scalar' unless defined $value;
    my $json = JSON::PP->new->allow_nonref;
    return 'scalar ' . $json->encode($value);
}

return {
    'zone-names.session' => sub {
        my ($request) = @_;
        my ($date, $tz) = zn_service();
        my $state = { date => $date, tz => $tz, dir => File::Temp->newdir };
        $state->{dir} = Cwd::abs_path("$state->{dir}") . '';
        my $keep = $state->{dir};
        my @outcomes;
        local $ENV{DATE_MANIP_DEBUG} = $request->{trace} ? 1 : 0;
        for my $action (@{ $request->{actions} }) {
            my $op = $zn_op{ $action->{operation} } or die "unknown action $action->{operation}\n";
            my @args = @{ $action->{'typed arguments'} || [] };
            my $outcome;
            if (!eval { $outcome = $op->($state, \@args); 1 }) {
                $outcome = { kind => 'interrupted' };
            }
            push @outcomes, $outcome;
        }
        system('rm', '-rf', $keep) if $keep =~ m{^/tmp/};
        return \@outcomes;
    },
    'zone-names.native' => sub {
        my ($request) = @_;
        my (undef, $tz) = zn_service();
        my $json = JSON::PP->new->allow_nonref->canonical;
        my @outcomes;
        for my $step (@{ $request->{steps} }) {
            my ($method, $context, $args) = @$step{qw(operation context arguments)};
            my @warnings;
            local $SIG{__WARN__} = sub {
                my $text = "$_[0]";
                $text =~ s/ at \S+ line \d+(?:, <STDIN> line \d+)?\.\n?$//;
                push @warnings, $text;
            };
            my $clear = zn_scalar_text(scalar $tz->err(1));
            my $before = zn_scalar_text(scalar $tz->err);
            my $outcome;
            if ($context eq 'list') {
                my @reply = $tz->$method(@$args);
                $outcome = 'list ' . $json->encode(\@reply);
            } else {
                $outcome = zn_scalar_text(scalar $tz->$method(@$args));
            }
            push @outcomes, {
                outcome => $outcome,
                diagnostics => @warnings ? 'warnings ' . $json->encode(\@warnings) : 'none',
                clear => $clear, before => $before,
                after => zn_scalar_text(scalar $tz->err),
            };
        }
        return \@outcomes;
    },
};
