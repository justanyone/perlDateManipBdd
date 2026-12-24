"""Shared helpers for the calendar step modules. No expected values here."""
import json
import re

import pytest
from pytest_bdd import parsers, then, when

from support import adapter

PROFILES = {
    "calendar-service": "service", "calendar service": "service", "base": "service",
    "current calendar arithmetic profile": "service",
    "current-text": "current", "current functional": "current", "current-functional": "current",
    "dm6": "current", "current": "current", "current functional profile": "current",
    "legacy-text": "legacy", "legacy functional": "legacy", "legacy-functional": "legacy",
    "dm5": "legacy", "legacy functional profile": "legacy", "compatibility": "legacy",
    "current-value": "value", "legacy": "legacy", "service": "service",
}


@pytest.fixture
def state():
    return {}


def loads(text):
    # pytest-bdd doubles backslashes when it substitutes an Examples cell into a step.
    return json.loads(text.replace("\\\\", "\\"), strict=False)


def one(family, request):
    (result,) = adapter.run(family, [request])
    return result


def call(family, function, profile, args, **extra):
    request = {"op": "calendar.call", "function": function, "profile": PROFILES[profile],
               "args": args}
    request.update({k: v for k, v in extra.items() if v is not None})
    return one(family, request)


def value(family, function, profile, args, **extra):
    result = call(family, function, profile, args, **extra)
    assert result["completed"], result
    return result["value"]


def number(v):
    """A library number may arrive as a number or as its decimal text."""
    f = float(v)
    return int(f) if f.is_integer() else f


def numbers(seq):
    return [None if v is None else number(v) for v in seq]


def ymd(text):
    date = text.split(" ")[0]
    return [int(p) for p in date.split("-")]


def fields(text):
    """'2040-02-29 12:00:00' -> [2040,2,29,12,0,0]; date only -> 3 fields."""
    date, _, clock = text.partition(" ")
    out = [int(p) for p in date.split("-")]
    if clock:
        out += [number(p) for p in clock.split(":")]
    return out


def civil(seq):
    s = numbers(seq)
    text = "%04d-%02d-%02d" % tuple(s[:3])
    if len(s) > 3:
        text += " %02d:%02d:%02d" % tuple(s[3:])
    return text


# Generic steps used by the edge-case features of every calendar family.
def _numeric(v):
    if isinstance(v, list):
        return [_numeric(x) for x in v]
    return None if v is None else number(v) if re.fullmatch(r"-?\d+(\.\d+)?", str(v)) else v


@when(parsers.re(r"the (?P<profile>[a-z -]+?) profile computes (?P<function>[a-z-]+) of "
                 r"(?P<arguments>\[.*\])"))
def compute(state, profile, function, arguments):
    listed = function == "date-of-ordinal" and PROFILES[profile] != "service"
    state["got"] = call("calendar", function, profile, loads(arguments),
                        context="list" if listed else None)


@then(parsers.re(r"the computed value is (?P<expected>.+)"))
def computed(state, expected):
    got = state["got"]
    assert got["completed"], got
    assert _numeric(got["value"]) == _numeric(loads(expected))


@then("the computation fails")
def computation_fails(state):
    assert not state["got"]["completed"], state["got"]


@when(parsers.re(r"the (?P<profile>[a-z -]+?) profile computes (?P<function>[a-z-]+) of "
                 r"(?P<arguments>\[.*?\]) with settings (?P<settings>\{.*\})"))
def compute_with(state, profile, function, arguments, settings):
    state["got"] = call("calendar", function, profile, loads(arguments),
                        context="list" if function == "date-of-ordinal" else None,
                        **loads(settings))
