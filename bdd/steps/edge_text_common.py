"""Shared steps of the edge-parsing, edge-format, edge-config and edge-language families.

A scenario builds one session: settings first, then actions on one shared
context. Each "Then" step runs the session built so far in a fresh process.

Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times
(SPACE stands for a blank there) and {nothing} is empty text; a double quote is written
{U+0022}. A cell is otherwise used as written.
"""
import re

import pytest
from pytest_bdd import given, parsers, then, when

from support import adapter


def cell(text):
    if text == "{nothing}":
        return ""
    text = re.sub(r"\{(\d+) x ([^{}]+)\}", lambda m: m[2].replace("SPACE", " ") * int(m[1]), text)
    return re.sub(r"\{U\+([0-9A-F]{4,6})\}", lambda m: chr(int(m[1], 16)), text)


def options(text):
    return [] if text in (None, "", "none") else text.split()


@pytest.fixture
def session(request):
    family = request.module.FAMILY
    return {"family": family, "settings": [["Defaults", "1"]], "actions": []}


def results(session):
    request = {"op": "text.session", "settings": session["settings"],
               "actions": session["actions"]}
    if "limit" in session:
        request["limit"] = session["limit"]
    (result,) = adapter.run(session["family"], [request])
    assert result["completed"], result
    return result["value"]["results"]


def last(session):
    return results(session)[-1]


def step(pattern):
    return parsers.re(pattern + r"\Z", flags=re.DOTALL)


# --- the session --------------------------------------------------------------

@given(step(r'the clock stands at "(?P<moment>[^"]*)" in zone "(?P<zone>[^"]*)"'))
def clock(session, moment, zone):
    session["settings"].append(["ForceDate", f"{moment.replace(' ', '-')},{zone}"])


@given(step(r'the setting "(?P<name>\w+)" is "(?P<value>[^"]*)"'))
def setting(session, name, value):
    session["settings"].append([name, cell(value)])


@given(step(r'a configuration file with the text "(?P<text>[^"]*)"'))
@when(step(r'I load a configuration file with the text "(?P<text>[^"]*)"'))
def file_text(session, text):
    session["actions"].append(["load", cell(text)])


@given(step(r'at most (?P<seconds>\d+) seconds are allowed for a call'))
def limit(session, seconds):
    session["limit"] = int(seconds)


# --- actions ------------------------------------------------------------------

@when(step(r'I read the text "(?P<text>[^"]*)"'))
def read(session, text):
    session["actions"].append(["read", cell(text)])


@when(step(r'I read the text "(?P<text>[^"]*)" with the options "(?P<names>[^"]*)"'))
def read_options(session, text, names):
    session["actions"].append(["read", cell(text), *options(names)])


@when(step(r'I read the bytes "(?P<data>[0-9A-F ]*)"'))
def read_bytes(session, data):
    session["actions"].append(["read-bytes", data.replace(" ", "")])


@when(step(r'I read the time "(?P<text>[^"]*)" onto "(?P<base>[^"]*)"'))
def read_time(session, text, base):
    session["actions"].append(["read-time", base, cell(text)])


@when(step(r'I read the date "(?P<text>[^"]*)" onto "(?P<base>[^"]*)"'))
def read_date(session, text, base):
    session["actions"].append(["read-date", base, cell(text)])


@when(step(r'I read "(?P<text>[^"]*)" with the pattern "(?P<pattern>[^"]*)"'))
def read_pattern(session, text, pattern):
    session["actions"].append(["read-pattern", cell(pattern), cell(text)])


@when(step(r'the kept value reads "(?P<text>[^"]*)"'))
def kept_read(session, text):
    session["actions"].append(["kept-read", cell(text)])


@when(step(r'the kept value reads the time "(?P<text>[^"]*)"'))
def kept_time(session, text):
    session["actions"].append(["kept-read-time", cell(text)])


@when(step(r'the kept value reads the date "(?P<text>[^"]*)"'))
def kept_date(session, text):
    session["actions"].append(["kept-read-date", cell(text)])


@when(step(r'the kept value reads by pattern "(?P<pattern>[^"]*)" the text "(?P<text>[^"]*)"'))
def kept_pattern(session, pattern, text):
    session["actions"].append(["kept-read-pattern", cell(pattern), cell(text)])


@when(step(r'I write "(?P<date>[^"]*)" with the pattern "(?P<pattern>[^"]*)"'))
def write(session, date, pattern):
    session["actions"].append(["write", date, cell(pattern)])


@when(step(r'I write "(?P<date>[^"]*)" as bytes with the pattern "(?P<pattern>[^"]*)"'))
def write_bytes(session, date, pattern):
    session["actions"].append(["write-bytes", date, cell(pattern)])


@when(step(r'I read the duration "(?P<text>[^"]*)"'))
def duration(session, text):
    session["actions"].append(["duration", cell(text)])


@when(step(r'I write the duration "(?P<text>[^"]*)" with the pattern "(?P<pattern>[^"]*)"'))
def write_duration(session, text, pattern):
    session["actions"].append(["duration-write", text, cell(pattern)])


@when(step(r'I list the repetition "(?P<text>[^"]*)" from "(?P<first>[^"]*)" to "(?P<end>[^"]*)"'))
def repetition(session, text, first, end):
    session["actions"].append(["repeat", cell(text), first, first, end])


@when(step(r'I move "(?P<date>[^"]*)" by "(?P<amount>[^"]*)"'))
def move(session, date, amount):
    session["actions"].append(["shift", date, amount])


@when(step(r'I change the setting "(?P<name>\w+)" to "(?P<value>[^"]*)"'))
def change(session, name, value):
    session["actions"].append(["set", name, cell(value)])


# --- outcomes -----------------------------------------------------------------

@then(step(r'the result is "(?P<value>[^"]*)"'))
def result_is(session, value):
    got = last(session)
    assert (got.get("accepted"), got.get("value")) == (True, value)


@then(step(r'the result is "(?P<value>[^"]*)", which is "(?P<universal>[^"]*)" in universal time'))
def result_universal(session, value, universal):
    got = last(session)
    assert (got.get("accepted"), got.get("value"), got.get("universal")) == (
        True, value, universal)


@then("it is refused")
def refused(session):
    got = last(session)
    assert got.get("accepted") is False, got
    assert got.get("reason") not in ("time-limit", "exception"), got


@then(step(r'it is refused because of "(?P<reason>[a-z-]+)"'))
def refused_because(session, reason):
    got = last(session)
    assert (got.get("accepted"), got.get("reason")) == (False, reason)


@then("it gives no result")
def no_result(session):
    """Refusal, an exception and an exceeded time limit all count."""
    assert last(session).get("accepted") is False


@then(step(r'the written text is "(?P<text>[^"]*)"'))
def written(session, text):
    assert last(session)["texts"] == [cell(text)]


@then(step(r'the written bytes are "(?P<data>[0-9A-F ]*)"'))
def written_bytes(session, data):
    assert last(session)["texts"] == [data.replace(" ", "")]


@then(step(r'the duration is "(?P<value>[^"]*)" of kind "(?P<kind>[a-z]+)"'))
def duration_is(session, value, kind):
    assert last(session) == {"accepted": True, "value": value, "kind": kind}


@then(step(r'the dates are "(?P<dates>[^"]*)"'))
def dates_are(session, dates):
    """A clock time of midnight is left out of the list."""
    got = last(session)
    assert got.get("accepted") is True, got
    assert ", ".join(v.replace(" 00:00:00", "") for v in got["values"]) == dates


@then("there are no dates")
def no_dates(session):
    assert last(session) == {"accepted": True, "values": []}


@then("the kept value is unset")
def kept_unset(session):
    session["actions"].append(["kept-value"])
    assert last(session) == {"value": None}


@then(step(r'the kept value is "(?P<value>[^"]*)"'))
def kept_is(session, value):
    session["actions"].append(["kept-value"])
    assert last(session) == {"value": value}


@then("the setting is accepted")
def setting_accepted(session):
    assert last(session) == {"accepted": True}


@then("the setting is refused")
def setting_refused(session):
    assert last(session) == {"accepted": False}


@then(step(r'the setting "(?P<name>\w+)" holds "(?P<value>[^"]*)"'))
def setting_holds(session, name, value):
    session["actions"].append(["get", name])
    assert str(last(session)["value"]) == cell(value)


@then(step(r'"(?P<date>[^"]*)" is (?P<answer>a working|not a working) moment'))
def working_moment(session, date, answer):
    session["actions"].append(["working", date, 1])
    assert last(session) == {"value": answer == "a working"}


@then(step(r'"(?P<date>[^"]*)" is (?P<answer>a working|not a working) day'))
def working_day(session, date, answer):
    session["actions"].append(["working", date, 0])
    assert last(session) == {"value": answer == "a working"}
