"""Steps for zone names. Every literal comes from the feature."""
import json

import pytest
from pytest_bdd import given, parsers, then, when

from support import adapter

FAMILY = "zone-names"


@pytest.fixture
def zn():
    return {"actions": [], "trace": False}


def send(zn, actions):
    (result,) = adapter.run(FAMILY, [{"op": "zone-names.session",
                                      "actions": actions, "trace": zn["trace"]}])
    assert result["completed"], result
    return result["value"]


@given(parsers.parse("a fresh timezone service with named-zone data version {version}"))
def fresh_service(zn, version):
    zn["version"] = version


@given("zone-name matching ignores letter case")
def ignores_case():
    pass


@given("discovery diagnostics are switched on")
def diagnostics_on(zn):
    zn["trace"] = True


@when(parsers.parse("I execute the typed zone-name requests {requests}"))
def execute(zn, requests):
    actions = [{"operation": "data versions"}] + json.loads(requests)
    versions, *zn["outcomes"] = send(zn, actions)
    assert versions["data"] == zn["version"]


@when("I execute these zone-name requests:")
def execute_table(zn, datatable):
    actions, expected = [], []
    for operation, arguments, outcome in datatable[1:]:
        actions.append({"operation": operation,
                        "typed arguments": json.loads(arguments)})
        expected.append(json.loads(outcome))
    zn["outcomes"], zn["expected"] = send(zn, actions), expected


@then("every zone-name request has its listed outcome")
def listed_outcomes(zn):
    assert zn["outcomes"] == zn["expected"]


@then(parsers.re(r"the (observed )?ordered outcomes are (?P<trace>\[.*)"))
def outcomes(zn, trace):
    assert zn["outcomes"] == json.loads(trace)
