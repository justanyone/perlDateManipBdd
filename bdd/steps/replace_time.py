"""Steps for replacing the clock time of date text in one call."""
import json
import re

import pytest
from pytest_bdd import given, parsers, then, when

from support import adapter

FAMILY = "replace-time"
PROFILES = {"current functional": "current", "legacy compatibility": "legacy"}


@pytest.fixture
def state():
    return {}


def time_request(text):
    """"ordered fields [..]" or 'time text ".."' as request arguments."""
    if text.startswith("ordered fields "):
        return {"fields": json.loads(text[len("ordered fields "):])}
    match = re.fullmatch(r'time text "(.*)"', text)
    assert match, text
    return {"text": match.group(1)}


def result_text(text):
    if text == "empty text":
        return ""
    match = re.fullmatch(r'text "(.*)"', text)
    assert match, text
    return match.group(1)


@given(parsers.re(r"the (?P<profile>current functional|legacy compatibility) replacement profile"))
def profile_is(state, profile):
    state["profile"] = PROFILES[profile]


@given(parsers.parse('date text "{date}"'))
def date_is(state, date):
    state["date"] = date


@when(parsers.re(r"I replace its time with (?P<request>(ordered fields|time text) .+)"))
def replace(state, request):
    message = {"op": "date.replace-time", "profile": state["profile"], "date": state["date"],
               **time_request(request)}
    (state["out"],) = adapter.run(FAMILY, [message])
    state["request"] = message


@then(parsers.re(r"the date\.replace-time result is (?P<result>.+)"))
def result_is(state, result):
    assert state["out"]["completed"], state["out"]
    assert state["out"]["value"] == result_text(result)


@then(parsers.re(r"the replacement fails without a result"))
def fails(state):
    assert not state["out"]["completed"], state["out"]
