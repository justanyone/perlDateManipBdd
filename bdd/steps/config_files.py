"""Steps for loading configuration from files."""
import json

import pytest
from pytest_bdd import given, parsers, then, when

from support import adapter

FAMILY = "config-files"
PROFILE = {"functional-current": "functional", "object": "object"}


@pytest.fixture
def state():
    return {"files": {}, "settings": []}


def observe(state, text="04/05/2040"):
    (result,) = adapter.run(FAMILY, [{
        "op": "config.load-and-parse", "profile": state["profile"],
        "background": state["background"], "files": state["files"],
        "settings": state["settings"], "text": text}])
    assert result["completed"], result
    return result["value"]


@given(parsers.parse('the "{name}" public configuration profile'))
def public_profile(state, name):
    state["profile"] = PROFILE[name]
    state["background"] = [["Defaults", "1"]]


@given(parsers.parse('a fresh English context with local zone "{zone}"'))
def english_context(state, zone):
    state["zone"] = zone
    state["background"].append(["Language", "English"])


@given(parsers.parse('numeric date order starts as "{order}" with omitted clock fields at midnight'))
def date_order(state, order):
    state["background"] += [["DateFormat", order], ["DefaultTime", "midnight"]]


@given(parsers.parse('the fixed reference date-time is "{date} {time} {zone}"'))
def reference_time(state, date, time, zone):
    state["background"].append(["ForceDate", f"{date}-{time},{zone}"])


@given("configuration files are resolved from an isolated working directory")
def isolated_directory():
    pass


@given(parsers.parse('file "{name}" contains the UTF-8 text decoded from this JSON string:'))
def file_contents(state, name, docstring):
    state["files"][name] = json.loads(docstring)


@given(parsers.parse('file "{name}" does not exist'))
def no_file(state, name):
    assert name not in state["files"]


@when("I apply these settings in the stated order:")
def apply_settings(state, datatable):
    state["settings"] = [[name, "" if value == "[empty text]" else value]
                         for name, value in datatable[1:]]
    state["result"] = observe(state)


@then("configuration returns without an exception")
def no_exception(state):
    assert "exception" not in state["result"], state["result"]


@then(parsers.parse('configuration raises an invalid-configuration-line error for "{line}"'))
def bad_line(state, line):
    assert state["result"]["exception"] == {"kind": "invalid-configuration-line",
                                            "line": line}


@then("no configuration warnings are reported")
def no_warnings(state):
    assert state["result"]["diagnostics"] == []


@then(parsers.parse("one {kind} warning is reported"))
def one_warning(state, kind):
    expected = {"missing configuration file": "missing-file",
                "unknown configuration variable": "unknown-setting",
                "unknown configuration section": "unknown-section"}[kind]
    assert state["result"]["diagnostics"] == [expected]


@then(parsers.parse("the date-order query returns JSON string {value}"))
def date_order_query(state, value):
    assert state["result"]["date_order"] == json.loads(value)


@when(parsers.parse('I parse "{text}" after that configuration attempt'))
def parse_after(state, text):
    state["result"] = observe(state, text)


@then(parsers.parse('the parsed civil date-time is "{value}"'))
def parsed_value(state, value):
    assert state["result"]["parsed"] == value


@then("no later warnings or standard output are reported")
def quiet_afterwards(state):
    assert state["result"]["later"] == []
