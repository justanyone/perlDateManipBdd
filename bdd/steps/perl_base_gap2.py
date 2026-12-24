"""Perl warnings, exceptions and taint mode for the base gap scenarios."""
import json
import os
import subprocess

from pytest_bdd import parsers, then, when

from steps.base_gap2 import add
from support import adapter


@then(parsers.re(r'a Perl warning of the session contains (?P<text>".*")'))
def warned(session, text):
    session.result()
    assert any(json.loads(text) in line for line in session.warnings), session.warnings


@then(parsers.re(r'Perl raises on "(?P<action>[\w-]+)"(?: with (?P<args>\[.*?\]))? a message containing (?P<text>".*")'))
def raised(session, action, args, text):
    add(session, action, args)
    assert json.loads(text) in session.result().get("refused", "")


@when("a program in taint mode replaces the zone discovery methods", target_fixture="tainted")
def tainted():
    lib = adapter.ROOT / "local/date-manip-7.00/lib/perl5"
    code = ("use Date::Manip::TZ; my $tz = Date::Manip::TZ->new; "
            "my $before = $tz->curr_zone(1); my @r = $tz->curr_zone_methods('gmtoff'); "
            "print scalar(@r), ' ', ($before eq $tz->curr_zone(1) ? 'same' : 'changed'), qq(\\n);")
    perl, *options = adapter.command()[:-1]
    return subprocess.run(
        [perl, "-T", *options, f"-I{lib}", "-e", code], capture_output=True, text=True,
        env={"PATH": "/usr/bin:/bin", "TZ": "Etc/UTC"}, check=False)


@then(parsers.re(r'the program prints (?P<expected>".*") and warns (?P<text>".*")'))
def printed(tainted, expected, text):
    assert tainted.returncode == 0, tainted.stderr
    assert tainted.stdout.strip() == json.loads(expected)
    assert json.loads(text) in tainted.stderr
