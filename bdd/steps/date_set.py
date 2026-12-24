"""Steps for replacing fields, times, dates and zones of a date value."""
import json
import re

import pytest
from pytest_bdd import given, parsers, then, when

from support import adapter

FAMILY = "date-set"
NO_DATE = "[value] Object does not contain a date"


@pytest.fixture
def state():
    return {}


def parse_receiver(text):
    if text == "unset":
        return {"state": "unset"}
    match = re.fullmatch(r'valid "([^"]*)"(, then parse "([^"]*)")?', text)
    assert match, text
    return {"state": "error" if match.group(2) else "valid", "text": match.group(1)}


def parse_arguments(text):
    """Read the typed argument list: number N, text "s", undefined, list [...]."""
    token = re.compile(r'\s*(number -?\d+|text "[^"]*"|undefined|list|\[|\]|,)')
    tokens, at = [], 0
    while at < len(text):
        match = token.match(text, at)
        assert match, text[at:]
        tokens.append(match.group(1))
        at = match.end()

    def items():
        assert tokens.pop(0) == "["
        found = []
        while tokens[0] != "]":
            head = tokens.pop(0)
            if head == "list":
                found.append({"type": "list", "value": items()})
            elif head.startswith("number "):
                found.append({"type": "number", "value": int(head[7:])})
            elif head.startswith("text "):
                found.append({"type": "text", "value": head[6:-1]})
            elif head == "undefined":
                found.append({"type": "undefined"})
            else:
                assert head == ",", head
        tokens.pop(0)
        return found

    return items()


def parse_request(text):
    match = re.fullmatch(r'selector (omitted|text "([^"]*)"); arguments (\[.*\])', text)
    assert match, text
    selector = None if match.group(1) == "omitted" else match.group(2)
    return {"selector": selector, "arguments": parse_arguments(match.group(3))}


def shown(fields):
    """Ordered six-field record as "Y-m-d H:M:S"; non-numbers are kept."""
    if not fields:
        return ""
    values = []
    for value, width in zip(fields, (4, 2, 2, 2, 2, 2)):
        if value is None:
            values.append("undefined")
        elif re.fullmatch(r"\d+", str(value)):
            values.append(str(value).zfill(width))
        else:
            values.append(str(value))
    return "{}-{}-{} {}:{}:{}".format(*values)


def quoted(text):
    return json.loads(text)


@given(parsers.re(r"the date receiver (?P<receiver>.+)"))
def receiver_is(state, receiver):
    state["receiver"] = parse_receiver(receiver)


@when(parsers.re(r"I apply the replacement (?P<request>selector .+)"))
def apply(state, request):
    message = {"op": "date.replace", "receiver": state["receiver"], **parse_request(request)}
    (result,) = adapter.run(FAMILY, [message])
    assert result["completed"], result
    state["out"] = result["value"]


@then(parsers.re(r"the replacement status is (?P<status>0|1|not returned)"))
def status_is(state, status):
    actual = state["out"]["status"]
    assert actual == (None if status == "not returned" else int(status))


@then(parsers.re(r'the request error is (?P<error>".*")'))
def error_is(state, error):
    assert state["out"]["error"] == quoted(error)


@then(parsers.re(r'the error before the request is (?P<error>".*")'))
def error_before_is(state, error):
    assert state["out"]["error_before"] == quoted(error)


@then(parsers.re(r'the stored date text is (?P<text>".*")'))
def stored_is(state, text):
    assert state["out"]["stored"] == quoted(text)


@then(parsers.re(r'the stored fields are (?P<text>".*")'))
def fields_are(state, text):
    assert shown(state["out"]["fields"]) == quoted(text)


@then(parsers.re(r'the local reading is (?P<text>".*")'))
def local_is(state, text):
    assert shown(state["out"]["local"]) == quoted(text)


@then(parsers.re(r'the UTC reading is (?P<text>".*")'))
def utc_is(state, text):
    assert shown(state["out"]["utc"]) == quoted(text)


@then(parsers.re(r'the error after all readings is (?P<error>".*")'))
def error_after_is(state, error):
    assert state["out"]["error_after"] == quoted(error)


@given(parsers.re(r'the (?P<profile>current|legacy) functional profile'))
def functional(state, profile):
    state["profile"] = profile


@when(parsers.re(
    r'I set field (?P<field>"\w*") of date text (?P<date>".*?") to (?P<value>-?\d+)'
    r'(?: with daylight request (?P<flag>\d))?$'))
def replace_field(state, field, date, value, flag):
    message = {"op": "date.replace-field", "profile": state["profile"], "date": quoted(date),
               "field": quoted(field), "value": int(value)}
    if flag is not None:
        message["flag"] = int(flag)
    (state["result"],) = adapter.run(FAMILY, [message])


@then(parsers.re(r'the field replacement returns (?P<text>".*")'))
def field_result(state, text):
    assert state["result"]["completed"], state["result"]
    assert state["result"]["value"] == quoted(text)


@then("the field replacement request is refused")
def field_refused(state):
    assert not state["result"]["completed"], state["result"]
