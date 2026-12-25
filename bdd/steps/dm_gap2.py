"""Second-round steps for the one-call engines: current-engine calls and taint checking."""
from pytest_bdd import parsers, then, when

from steps.gaps_legacy import *  # noqa: F401,F403  (registers the shared steps)
from steps.gaps_legacy import load
from support import adapter


def request(state, message):
    (result,) = adapter.run("gap2-dm", [message])
    assert result["completed"], result
    state["gap2"] = result["value"]


@when(parsers.re(r"the current one-call functions (?P<calls>\[.*\]) are called"))
def current_calls(state, calls):
    request(state, {"op": "current.session", "calls": load(calls)})


@when("the legacy engine looks up its local zone with taint checking on")
def tainted_zone(state):
    request(state, {"op": "legacy.tainted-zone"})


@then(parsers.re(r"the gap2 answer is (?P<expected>.+)"))
def gap2_answer(state, expected):
    assert state["gap2"] == load(expected)
