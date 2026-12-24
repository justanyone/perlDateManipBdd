"""Perl-only steps: scalar and list carriers of split and join."""
import json

from pytest_bdd import given, parsers, then, when

from steps.value_serialization import *  # noqa: F401,F403
from steps.value_serialization import FAMILY, carrier, options
from support import adapter


def call(state, method, kind, input, how):
    message = {"op": f"value.{method}-binding", "kind": kind, "input": carrier(input),
               **options(how)}
    (state["scalar"],) = adapter.run(FAMILY, [message])
    (state["list"],) = adapter.run(FAMILY, [{**message, "context": "list"}])


@given("separate freshly configured services for the two calling contexts")
def separate():
    pass


@when(parsers.re(r"Perl (?P<method>split|join) receives the (?P<kind>\w+) value (?P<input>.+?) "
                 r"with (?P<how>(no options|options|deprecated).*?)(?P<each> in each context)?$"))
def receive(state, method, kind, input, how, each):
    call(state, method, kind, input, how)


@then(parsers.parse("its scalar-context outcome is {outcome}"))
def scalar_outcome(state, outcome):
    out = state["scalar"]
    if outcome == "no return because the call raises an exception":
        assert not out["completed"], out
    else:
        assert outcome == "an absent value"
        assert out["completed"] and out["value"]["value"] is None, out


@then("its list-context outcome has the same return or exception")
def list_same(state):
    scalar, listed = state["scalar"], state["list"]
    assert scalar["completed"] == listed["completed"]
    if scalar["completed"]:
        assert listed["value"]["list"] == [scalar["value"]["value"]]
    else:
        assert listed["error"] == scalar["error"]


@then(parsers.parse("the binding diagnostic category is {category}"))
def diagnostic(state, category):
    for out in (state["scalar"], state["list"]):
        if category == "3 uninitialized-value warnings":
            assert len(out["warnings"]) == 3, out["warnings"]
            assert all("uninitialized value" in w for w in out["warnings"])
        else:
            assert category == "exception: expected array-reference carrier"
            assert "ARRAY" in out["error"], out


@then(parsers.parse("the scalar carrier is {kind} and its value is {value}"))
def scalar_carrier(state, kind, value):
    out = state["scalar"]
    if kind == "no return":
        assert not out["completed"], out
        return
    assert out["completed"], out
    assert out["value"]["carrier"] == kind
    assert out["value"]["value"] == json.loads(value)


@then(parsers.parse("the list-context return is {value}"))
def list_return(state, value):
    out = state["list"]
    if value == "no return":
        assert not out["completed"], out
    else:
        assert out["completed"] and out["value"]["list"] == json.loads(value), out


@then("both immediate service errors are empty")
def no_errors(state):
    for out in (state["scalar"], state["list"]):
        if out["completed"]:
            assert out["value"]["error"] == ""


@then(parsers.parse("each call emits {count:d} warnings and the exception category is {category}"))
def census(state, count, category):
    for out in (state["scalar"], state["list"]):
        assert len(out["warnings"]) == count, out["warnings"]
        if category == "none":
            assert out["completed"], out
        else:
            assert category == "expected array-reference carrier"
            assert not out["completed"] and "ARRAY" in out["error"], out
