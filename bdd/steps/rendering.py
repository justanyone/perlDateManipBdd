"""Steps for rendering dates and durations with percent patterns.

Table cells are JSON strings, so blanks, tabs and line feeds stay visible.
"""
import json

import pytest
from pytest_bdd import given, parsers, then, when

from support import adapter

FAMILY = "rendering"


@pytest.fixture
def state():
    return {"request": {"profile": "object", "settings": []}}


def cell(text):
    # pytest-bdd hands table backslashes over doubled.
    return json.loads(text.replace("\\\\", "\\"), strict=False)


def one(request):
    (result,) = adapter.run(FAMILY, [request])
    assert result["completed"], result
    return result["value"]


def rows(datatable):
    return [(cell(row[0]), cell(row[1])) for row in datatable[1:]]


@given(parsers.re(r"the (?P<profile>object|current|legacy) rendering profile"))
def profile_is(state, profile):
    state["request"]["profile"] = profile


@given(parsers.parse('the local zone is "{zone}"'))
def zone_is(state, zone):
    state["request"]["zone"] = zone


@given(parsers.parse('the rendering setting "{name}" is "{value}"'))
def setting_is(state, name, value):
    state["request"]["settings"].append([name, value])


@given(parsers.parse('the date to render is "{date}"'))
def date_is(state, date):
    state["request"]["date"] = date


@given("no date has been stored")
def no_date(state):
    state["request"].pop("date", None)


@then("rendering each pattern gives:")
def rendering_gives(state, datatable):
    wanted = rows(datatable)
    out = one({"op": "render.date", "patterns": [p for p, _ in wanted], **state["request"]})
    assert list(zip((p for p, _ in wanted), out["list"])) == wanted


@given(parsers.parse('the duration to render is "{duration}"'))
def duration_is(state, duration):
    state["request"]["duration"] = duration


@then("rendering each duration pattern gives:")
def duration_gives(state, datatable):
    wanted = rows(datatable)
    out = one({"op": "render.duration", "patterns": [p for p, _ in wanted], **state["request"]})
    assert out["status"] == 0
    assert list(zip((p for p, _ in wanted), out["list"])) == wanted


@then(parsers.re(r'the stored duration text is (?P<text>".*")'))
def stored_duration(state, text):
    out = one({"op": "render.duration", "patterns": [], **state["request"]})
    assert out["stored"] == cell(text)


@then(parsers.re(r"the one-call duration rendering with arguments (?P<args>\[.*\]) gives "
                 r"(?P<expected>\[.*\])"))
def duration_function(state, args, expected):
    out = one({"op": "render.duration-function", "args": json.loads(args), **state["request"]})
    assert out["list"] == json.loads(expected, strict=False)


@when(parsers.re(r'the value parses "(?P<date>[^"]*)"'))
def session_parse(state, date):
    state.setdefault("actions", []).append({"do": "parse", "date": date})


@when(parsers.re(r'the rendering setting "(?P<name>\w+)" changes to "(?P<value>[^"]*)"'))
def session_setting(state, name, value):
    state["actions"].append({"do": "settings", "settings": [[name, value]]})


@then(parsers.re(r"the value renders (?P<patterns>\[.*?\]) as (?P<expected>\[.*\])"))
def session_render(state, patterns, expected):
    state["actions"].append({"do": "render", "patterns": json.loads(patterns)})
    out = one({"op": "render.session", "actions": state["actions"], **state["request"]})
    assert out[-1] == json.loads(expected)
