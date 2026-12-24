"""Perl carriers: scalar and list reads of the week count."""
import json

from pytest_bdd import given, parsers, then, when

from steps.week_counts import *  # noqa: F401,F403
from steps.week_counts import request_counts


@given(parsers.parse(
    "a fresh Date::Manip::Base configured with first weekday {first:d} and rule {rule}"))
def native_settings(state, first, rule):
    state["settings"] = {"first_day": first, "rule": rule}


@when("I call public weeks_in_year for each year in scalar context, "
      "repeated scalar context, then list context")
def native_counts(state):
    request_counts(state, "calendar.week-counts-native")


@then(parsers.parse("both scalar result vectors are {counts}"))
def scalar_vectors(state, counts):
    assert state["counts"]["first"] == json.loads(counts)
    assert state["counts"]["repeated"] == json.loads(counts)


@then(parsers.parse("the list result vector is {lists}"))
def list_vector(state, lists):
    assert state["counts"]["list"] == json.loads(lists)


@then("no call throws or emits a warning")
def silent(state):
    assert state["warnings"] == []
