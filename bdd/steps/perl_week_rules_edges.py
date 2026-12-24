"""Perl carriers for week-number edge requests, one context per process."""
import json

import pytest
from pytest_bdd import given, parsers, then, when

from support import adapter

FAMILY = "week-rules-edges"


@pytest.fixture
def state():
    return {}


@given(parsers.parse("native profile {profile} and public request {request}"))
def native_request(state, profile, request):
    state["profile"] = profile
    state["request"] = json.loads(request)


def profile_settings(case):
    """WRE-<interface>-<RULE>-F<first>-<variant> names the fixed settings."""
    _, interface, rule, first = case.split("-")[:4]
    return {"interface": interface.lower(), "rule": rule.lower(),
            "configured_first": int(first[1:])}


@when(parsers.parse("the {family} request is called in its recorded native contexts"))
def call(state, family):
    state["family"] = family


@then(parsers.parse("its exact native observation is {observation}"))
def exact(state, observation, request):
    expected = json.loads(observation.replace("\\\\", "\\"))
    case = request.node.callspec.params["_pytest_bdd_example"]["binding case"]
    message = {"op": "calendar.week-native", "request": state["request"]}
    if state["family"] == "facade-call":
        message["profile"] = profile_settings(case)
    observed = {}
    for context in expected:
        (result,) = adapter.run(FAMILY, [{**message, "context": context}])
        assert result["completed"], result
        value = result["value"]
        observed[context] = value.get(context, value)
    assert observed == expected
