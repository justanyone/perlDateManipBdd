"""Perl-only steps: scalar and list carriers and native warnings of rendering."""
import json

from pytest_bdd import given, parsers, then, when

from steps.rendering import *  # noqa: F401,F403
from steps.rendering import one, FAMILY
from support import adapter


@given(parsers.re(r'the (?P<profile>object|current|legacy) rendering profile and '
                  r'(?P<what>date|duration) "(?P<text>[^"]*)"$'))
def profile_and(state, profile, what, text):
    state["request"].update({"profile": profile, what: text})


@given("the object rendering profile and no date")
def no_date_object(state):
    state["request"]["profile"] = "object"


def call(state, request):
    (state["out"],) = adapter.run(FAMILY, [request])
    assert state["out"]["completed"], state["out"]


@when(parsers.re(r"I render the patterns (?P<patterns>\[.*\])"))
def render(state, patterns):
    call(state, {"op": "render.date", "patterns": json.loads(patterns), **state["request"]})


@when(parsers.re(r"I render the duration with arguments (?P<args>\[.*\])"))
def render_function(state, args):
    call(state, {"op": "render.duration-function", "args": json.loads(args), **state["request"]})


@when(parsers.re(r"I render the duration patterns (?P<patterns>\[.*\])"))
def render_duration(state, patterns):
    call(state, {"op": "render.duration", "patterns": json.loads(patterns), **state["request"]})


@then(parsers.re(r"the scalar result is (?P<scalar>.+?) and the list result is (?P<listed>.+)"))
def carriers(state, scalar, listed):
    value = state["out"]["value"]
    assert (value["text"], value["list"]) == (json.loads(scalar), json.loads(listed))


@then(parsers.parse('each call warns "{prefix}"'))
def warns(state, prefix):
    warnings = state["out"]["warnings"]
    assert len(warnings) == 2 and all(w.startswith(prefix) for w in warnings), warnings
