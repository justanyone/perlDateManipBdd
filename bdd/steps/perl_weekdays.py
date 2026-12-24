"""Perl-only steps: native weekday carriers and diagnostics."""
from pytest_bdd import given, parsers, then, when

from steps.calendar_common import *  # noqa: F401,F403
from steps.calendar_common import loads
from steps.perl_calendar_common import located, request, run


@given(parsers.re(r"native profile (?P<profile>\w+) uses public binding (?P<binding>\{.*\})"))
def binding(state, profile, binding):
    state.update(profile=profile, binding=loads(binding))


def arguments(item):
    if item["carrier"] == "omitted":
        return []
    if "arguments" in item:
        return item["arguments"]
    return [item["value"], *item.get("extra_method_arguments", [])]


@when(parsers.re(r"native requests (?P<requests>\[.*\]) run after setup (?P<setup>\{.*\})"))
def run_requests(state, requests, setup):
    state["requests"], state["setup"] = loads(requests), loads(setup)
    config = state["setup"]["requested_configuration"]
    short = next((c.split("=", 1)[1] for c in config if c.startswith("YYtoYYYY=")), None)
    state["results"] = run([
        request(state["profile"], state["binding"]["callable"], arguments(item),
                short_year=short)
        for item in state["requests"]])


@then(parsers.re(r"load diagnostics are (?P<expected>\[.*\])"))
def load_diagnostics(state, expected):
    got = [w for r in state["results"] for w in r["load_warnings"]]
    assert [located(w) for w in got] == [located(w) for w in loads(expected)]


def same_call(got, expected, context):
    assert bool(got["completed"]) == expected["call_completed"], (got, expected)
    assert [located(w) for w in got["warnings"]] == [located(w) for w in expected["warnings"]]
    if expected["exception"] is None:
        assert got["exception"] is None, got
        assert got["return"] == expected["return"], (got, expected)
        if context == "list":
            assert got["count"] == expected["return_count"]
            assert got["types"] == expected["return_element_types"]
        else:
            assert got["type"] == expected["return_type"]
    else:
        assert located(got["exception"]) == located(expected["exception"])
    if "public_error_before" in expected:
        assert got["error_before"] == expected["public_error_before"]
        assert got["error_after"] == expected["public_error_after"]


@then(parsers.re(r"exact native invocation outcomes are (?P<expected>\[.*\])"))
def outcomes(state, expected):
    setup = state["setup"]
    expected = loads(expected)
    assert len(expected) == len(state["results"])
    for got, item, want in zip(state["results"], state["requests"], expected):
        assert want["binding_request"] == item
        assert got["setup"]["config"] == setup["requested_configuration"]
        assert got["setup"]["return"] == setup["return"]
        assert got["setup"]["return_type"] == setup["return_type"]
        assert got["setup"]["warnings"] == setup["warnings"]
        for context in ("scalar", "list"):
            same_call(got[context], want[context], context)
