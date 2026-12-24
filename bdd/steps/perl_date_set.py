"""Perl-only steps: exceptions and native warnings of date replacement."""
import re

from pytest_bdd import parsers, then, when

from steps.date_set import *  # noqa: F401,F403
from steps.date_set import FAMILY, NO_DATE, parse_request
from support import adapter


@when(parsers.re(r"Perl applies the replacement (?P<request>selector .+)"))
def apply_native(state, request):
    message = {"op": "date.replace", "receiver": state["receiver"], **parse_request(request)}
    (result,) = adapter.run(FAMILY, [message])
    assert result["completed"], result
    state["out"], state["warnings"] = result["value"], result["warnings"]


@then(parsers.re(r'the call returns no status and raises an exception starting "(?P<prefix>.*)"'))
def raised(state, prefix):
    assert state["out"]["status"] is None
    assert state["out"]["exception"].startswith(prefix), state["out"]["exception"]


@then(parsers.parse("the request emits {count:d} warnings"))
def warning_count(state, count):
    assert len(state["warnings"]) == count, state["warnings"]


@then(parsers.re(r'each warning prefix occurs as often as listed in "(?P<prefixes>.*)"'))
def warning_prefixes(state, prefixes):
    wanted = {}
    for item in filter(None, prefixes.split("; ")):
        count, text = item.split(" x ", 1)
        wanted[text] = int(count)
    found = {}
    for warning in state["warnings"]:
        text = re.sub(r" at /.*", "", warning.strip(), flags=re.S)
        found[text] = found.get(text, 0) + 1
    assert found == wanted


@then(parsers.re(r'every reading is empty and the error is "(?P<error>.*)"'))
def all_empty(state, error):
    out = state["out"]
    assert error == NO_DATE and out["error_after"] == error
    assert (out["stored"], out["local_text"], out["utc_text"]) == ("", "", "")
    assert (out["fields"], out["local"], out["utc"]) == ([], [], [])


@then(parsers.re(r'reading the value raises an exception starting "(?P<prefix>.*)"'))
def read_raises(state, prefix):
    assert state["out"]["read_exception"].startswith(prefix), state["out"]
