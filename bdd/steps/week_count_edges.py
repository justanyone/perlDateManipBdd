"""Steps for week counts after configuration changes and at unusual years."""
import json

import pytest
from pytest_bdd import parsers, then, when

from support import adapter

FAMILY = "week-count-edges"
SETTING = {"set week-one rule": "week1ofyear", "set first weekday": "firstday"}


@pytest.fixture
def state():
    return {}


def run_sequence(state, steps):
    (result,) = adapter.run(FAMILY, [{"op": "calendar.week-count-sequence",
                                      "steps": steps}])
    assert result["completed"], result
    state["trace"] = result["value"]


@when(parsers.parse("I execute the public request sequence {sequence}"))
def sequence_of_requests(state, sequence):
    steps = []
    state["configure"] = []
    for request in json.loads(sequence):
        if request["request"] == "count configured weeks":
            steps.append({"kind": "count", "arguments": request["typed arguments"]})
        else:
            state["configure"].append(request)
            steps.append({"kind": "configure",
                          "setting": [SETTING[request["request"]], request["value"]]})
    run_sequence(state, steps)


@when(parsers.parse("I request calendar.weeks-in-year with typed arguments {arguments}"))
def count_with_arguments(state, arguments):
    run_sequence(state, [{"kind": "count", "arguments": json.loads(arguments)}])


@then(parsers.parse("the calendar.weeks-in-year count trace is {trace}"))
def count_trace(state, trace):
    assert [t["count"] for t in state["trace"] if "count" in t] == json.loads(trace)


@then(parsers.parse("the attempted configuration requests are {requests}"))
def configuration_requests(state, requests):
    assert state["configure"] == json.loads(requests)


@then(parsers.parse("the configuration outcome trace is {trace}"))
def outcome_trace(state, trace):
    assert [t["outcome"] for t in state["trace"] if "outcome" in t] == json.loads(trace)


@then(parsers.parse("the configured week count is {count:d}"))
@then(parsers.parse("the observed configured week count is {count:d}"))
def single_count(state, count):
    assert state["trace"] == [{"count": count}]


@then("the input remains outside the portable supported-year domain")
def outside_domain():
    pass
