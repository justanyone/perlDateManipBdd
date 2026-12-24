"""Perl carriers: exact warning wording of configuration requests."""
import json

from pytest_bdd import given, parsers, then, when

from steps.configuration import *  # noqa: F401,F403
from steps.configuration import PINNED, one


def apply(state, profile, settings, read):
    if profile.startswith("legacy"):
        value = one({"op": "config.apply-legacy", "profile": [], "settings": settings})
    else:
        value = one({"op": "config.apply-current", "profile": PINNED,
                     "settings": settings, "read": read})
    state["native"] = value["native"]


@given(parsers.parse("native profile {profile} and request {request}"))
def native_request(state, profile, request):
    state["profile"], state["request"] = profile, json.loads(request)


@when("the public configuration request is executed")
def execute(state):
    apply(state, state["profile"], state["request"]["settings"], state["request"]["read"])


@then(parsers.parse("the exact native warning sequence is {warnings}"))
def exact_warnings(state, warnings):
    assert state["native"] == json.loads(warnings.replace("\\\\", "\\"))


@given(parsers.parse("native configuration profile {profile} and request {request}"))
def native_typed_request(state, profile, request):
    spec = json.loads(request)
    state["profile"] = profile
    state["settings_list"] = [[s["name"], s["value"]["value"]] for s in spec["settings"]]
    state["read"] = spec["read_names"]


@when("the native configuration request is executed")
def execute_typed(state):
    apply(state, state["profile"], state["settings_list"], state["read"])


@then(parsers.parse("one native warning contains the text {text}"))
def warning_text(state, text):
    assert any(json.loads(text) in w for w in state["native"]), state["native"]


@when(parsers.parse('the native object parses "{phrase}"'))
def native_parse(state, phrase):
    value = one({"op": "config.lifecycle", "profile": PINNED,
                 "request": {"operation": "parse then clear error",
                             "input": {"value": phrase}, "clear_request": {"value": 1}}})
    state["error"] = value["parse_error"]


@then(parsers.parse('the native error text is "{text}"'))
def error_text(state, text):
    assert state["error"] == text
