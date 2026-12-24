"""Perl-only steps: scalar and list carriers, exceptions and native warnings."""
import re

from pytest_bdd import given, parsers, then, when

from steps.replace_time import *  # noqa: F401,F403
from steps.replace_time import FAMILY, result_text, time_request
from support import adapter


@given(parsers.re(r"the (?P<profile>current DM6|legacy DM5) functional profile in a fresh process"))
def native_profile(state, profile):
    state["profile"] = {"current DM6": "current", "legacy DM5": "legacy"}[profile]


@when(parsers.re(r"I replace its time with (?P<request>(ordered fields|time text) .+)"))
def replace_native(state, request):
    message = {"op": "date.replace-time", "profile": state["profile"], "date": state["date"],
               **time_request(request)}
    (state["scalar"],) = adapter.run(FAMILY, [message])
    (state["list"],) = adapter.run(FAMILY, [{**message, "context": "list"}])


def check_scalar(state, outcome):
    out = state["scalar"]
    if outcome.startswith("no return"):
        prefix = re.search(r'exception prefix "(.*)"', outcome).group(1)
        assert not out["completed"] and out["error"].startswith(prefix), out
    else:
        assert out["completed"], out
        assert out["value"] == result_text(outcome.replace("defined empty text", "empty text"))


def check_list(state, outcome):
    out = state["list"]
    if outcome.startswith("no returned items"):
        assert not out["completed"], out
        assert out["error"].startswith("Can't use an undefined value as an ARRAY reference")
    else:
        assert out["completed"], out
        expected = "" if outcome == "one defined empty text" else re.fullmatch(
            r'one text "(.*)"', outcome).group(1)
        assert out["value"] == [expected]


@then(parsers.re(r"the (date\.replace-time|native) scalar (result|outcome) is (?P<outcome>.+)"))
def scalar_is(state, outcome):
    check_scalar(state, outcome)


@then(parsers.re(r"the one-item list result is (?P<outcome>.+)"))
def one_item_is(state, outcome):
    check_list(state, outcome)


@then(parsers.re(r"the native list outcome is (?P<outcome>.+)"))
def list_is(state, outcome):
    check_list(state, outcome)


@then(parsers.re(r"the (native|binding) diagnostic is (?P<diagnostic>.+)"))
def diagnostic_is(state, diagnostic):
    for out in (state["scalar"], state["list"]):
        warnings = out["warnings"]
        if diagnostic.endswith("no warning"):
            assert warnings == []
        else:
            assert diagnostic.endswith("one DM5 module-load deprecation warning")
            assert len(warnings) == 1 and "DM5" in warnings[0], warnings
