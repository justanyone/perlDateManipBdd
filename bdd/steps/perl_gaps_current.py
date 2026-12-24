"""Perl warnings and exceptions of the gaps-current scripts."""
import json

from pytest_bdd import parsers, then

from steps.gaps_current import act


@then(parsers.re(r'a Perl warning contains (?P<text>".*")'))
def warned(script, text):
    script.result()
    assert any(json.loads(text) in line for line in script.warnings), script.warnings


@then(parsers.re(r'Perl raises on "(?P<name>\w+)" "(?P<action>[\w-]+)"(?: with (?P<args>\[.*?\]))? a message containing (?P<text>".*")'))
def raised(script, name, action, args, text):
    act(script, name, action, args)
    assert json.loads(text) in script.result().get("refused", ""), script.result()
