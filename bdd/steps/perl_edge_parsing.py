"""Perl-only steps of the edge-parsing family."""
import json

import pytest
from pytest_bdd import parsers, then, when

from support import adapter


@pytest.fixture
def native():
    return {}


def ask(native, request):
    (result,) = adapter.run("edge-parsing", [request])
    assert result["completed"], result
    native.update(result)


@when(parsers.re(r"Perl reads (?P<argument>(?:an?|the number|UTF-8) .*) in (?P<language>[A-Z][a-z]+)\Z"))
def read_argument(native, argument, language):
    ask(native, {"op": "native.read", "argument": argument, "language": language})


@when(parsers.re(r'Perl reads the text "(?P<text>[^"]*)" and asks in both contexts\Z'))
def read_contexts(native, text):
    ask(native, {"op": "native.contexts", "text": text})


@when(parsers.re(r'Perl reads a caller\'s variable with "(?P<text>[^"]*)"\Z'))
def read_variable(native, text):
    ask(native, {"op": "native.caller", "text": text})


@when(parsers.re(r'Perl reads the text "(?P<text>[^"]*)" and asks for the message\Z'))
def read_message(native, text):
    ask(native, {"op": "native.error", "text": text})


@then(parsers.re(r'the Perl status is (?P<status>\d) and the stored value is "(?P<value>[^"]*)"\Z'))
def status_value(native, status, value):
    got = native["value"]
    assert (got["status"], got["value"]) == (int(status), value)


@then("Perl gives no warning")
def silent(native):
    assert native["warnings"] == []


@then(parsers.re(r"the list of fields is (?P<fields>\[.*\])\Z"))
def list_fields(native, fields):
    assert native["value"]["fields"] == json.loads(fields)


@then(parsers.re(r'the scalar value is "(?P<value>[^"]*)"\Z'))
def scalar_value(native, value):
    assert native["value"]["text"] == value


@then(parsers.re(r"three patterns give the list (?P<texts>\[.*\])\Z"))
def many_patterns(native, texts):
    assert native["value"]["many"] == json.loads(texts)


@then(parsers.re(r"no pattern gives a list of (?P<count>\d+) items\Z"))
def no_pattern(native, count):
    assert native["value"]["none"] == int(count)


@then(parsers.re(r'three patterns in scalar context give "(?P<text>[^"]*)"\Z'))
def scalar_patterns(native, text):
    assert native["value"]["one"] == text


@then(parsers.re(r'every writing call warns "(?P<text>[^"]*)"\Z'))
def writing_warns(native, text):
    assert [w.startswith(text) for w in native["warnings"]] == [True, True, True]


@then(parsers.re(r'the variable still holds "(?P<text>[^"]*)"\Z'))
def variable_kept(native, text):
    assert native["value"]["text"] == text


@then("the topic and the last captures of the caller are unchanged")
def caller_kept(native):
    got = native["value"]
    assert (got["topic"], got["captures"]) == ("topic", "left/right")


@then("the pending error of the caller is unchanged")
def pending_kept(native):
    assert native["value"]["pending"] == "pending"


@then("the pending error of the caller is lost")
def pending_lost(native):
    assert native["value"]["pending"] == ""


@then(parsers.re(r'the message is "(?P<message>[^"]*)" and is empty after clearing\Z'))
def message_cleared(native, message):
    assert native["value"] == {"error": message, "cleared": ""}
