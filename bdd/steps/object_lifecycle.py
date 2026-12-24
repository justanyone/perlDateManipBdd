"""Steps for constructing values and watching their state.

A scenario builds a list of actions on named values. Each assertion adds one
read and runs the whole list in a fresh process, so reads keep their side
effects in the order the scenario states them.
"""
import json

import pytest
from pytest_bdd import given, parsers, then, when

from support import adapter

FAMILY = "object-lifecycle"
KIND = r"(?P<kind>date|duration|recurrence)"
NAME = r'"(?P<name>[\w-]+)"'
TEXT = r'"(?P<text>[^"]*)"'


@pytest.fixture
def state():
    return {"actions": []}


def run(state):
    (result,) = adapter.run(FAMILY, [{"op": "object.script", "actions": state["actions"]}])
    state["last"] = result
    return result


def act(state, **action):
    state["actions"].append(action)


def ask(state, name, call, *args):
    act(state, do="call", on=name, call=call, args=list(args))
    result = run(state)
    assert result["completed"], result
    return result["value"][-1]["value"]


def create(state, name, via, kind=None, source=None, text=None, settings=None):
    action = {"do": "create", "as": name, "via": via, "kind": kind, "from": source}
    if text is not None:
        action["text"] = text
    if settings is not None:
        action["settings"] = settings
    state["actions"].append(action)


@given(parsers.re(rf"I construct an? {KIND} {NAME} from {TEXT}(?: with context from "
                  r'"(?P<source>[\w-]+)")?$'))
@when(parsers.re(rf"I construct an? {KIND} {NAME} from {TEXT}(?: with context from "
                 r'"(?P<source>[\w-]+)")?$'))
def construct(state, kind, name, text, source):
    create(state, name, "constructor", kind, source, text)


@given(parsers.re(rf"I construct an unset {KIND} {NAME}$"))
def construct_unset(state, kind, name):
    create(state, name, "constructor", kind)


@given(parsers.re(rf'{NAME} creates a child "(?P<child>[\w-]+)"$'))
@when(parsers.re(rf'{NAME} creates a child "(?P<child>[\w-]+)"$'))
def child(state, name, child):
    create(state, child, "receiver", source=name)


@when(parsers.re(rf'{NAME} creates an? {KIND} "(?P<child>[\w-]+)" by shortcut'
                 r'(?: from "(?P<text>[^"]*)")?$'))
@given(parsers.re(rf'{NAME} creates an? {KIND} "(?P<child>[\w-]+)" by shortcut'
                  r'(?: from "(?P<text>[^"]*)")?$'))
def shortcut(state, name, kind, child, text):
    create(state, child, "shortcut", kind, name, text)


@when(parsers.re(rf'{NAME} creates an independent child "(?P<child>[\w-]+)" '
                 r'with numeric date order "(?P<order>[^"]+)"$'))
def independent(state, name, child, order):
    create(state, child, "independent", source=name, settings=[["dateformat", order]])


@given(parsers.re(rf'{NAME} sets numeric date order to "(?P<order>[^"]+)"$'))
@when(parsers.re(rf'{NAME} sets numeric date order to "(?P<order>[^"]+)"$'))
def set_order(state, name, order):
    act(state, do="call", on=name, call="configure", args=["dateformat", order])


@when(parsers.re(rf"{NAME} parses {TEXT}$"))
def parse(state, name, text):
    act(state, do="call", on=name, call="parse", args=[text])


@when(parsers.re(rf'{NAME} sets field "(?P<field>[^"]*)" to (?P<value>.+)$'))
def set_field(state, name, field, value):
    act(state, do="call", on=name, call="set", args=[field, json.loads(value)])


@when(parsers.re(rf"{NAME} replaces the whole date with fields (?P<fields>\[.*\])$"))
def set_date(state, name, fields):
    act(state, do="call", on=name, call="set", args=["date", json.loads(fields)])


@when(parsers.re(rf'{NAME} sets its (?P<part>frequency|start|end|base) to {TEXT}$'))
def set_part(state, name, part, text):
    act(state, do="call", on=name, call=f"set-{part}", args=[text])


@when(parsers.re(rf"{NAME} sets its modifiers to (?P<modifiers>\[.*\])$"))
def set_modifiers(state, name, modifiers):
    act(state, do="call", on=name, call="set-modifiers", args=json.loads(modifiers))


@then(parsers.parse("the status of the last change is {status:d}"))
def change_status(state, status):
    result = run(state)
    assert result["completed"], result
    assert result["value"][-1]["value"] == status


@then(parsers.re(rf"{NAME} is an? {KIND} value$"))
def is_kind(state, name, kind):
    assert ask(state, name, "kind") == kind


@then(parsers.re(rf"reading the serialized text of {NAME}"
                 r'(?: with selector "(?P<selector>[^"]*)")? gives (?P<expected>".*")$'))
def serialized(state, name, selector, expected):
    args = [] if selector is None else [selector]
    assert ask(state, name, "read-serialized", *args) == json.loads(expected)


@then(parsers.re(rf"reading the ordered fields of {NAME}"
                 r'(?: with selector "(?P<selector>[^"]*)")? gives (?P<expected>\[.*\])$'))
def fields(state, name, selector, expected):
    args = [] if selector is None else [selector]
    assert ask(state, name, "read-fields", *args) == json.loads(expected)


@then(parsers.re(rf'the error of {NAME} is (?P<expected>".*")$'))
def error_is(state, name, expected):
    assert ask(state, name, "read-error") == json.loads(expected)


@then(parsers.re(rf"reading the error of {NAME} with clear request (?P<flag>\d) "
                 r"gives (?P<expected>.+)$"))
def clear_error(state, name, flag, expected):
    assert ask(state, name, "clear-error", int(flag)) == json.loads(expected)


@then(parsers.re(rf'the numeric date order of {NAME} is (?P<expected>".*")$'))
def order_is(state, name, expected):
    assert ask(state, name, "read-setting", "dateformat") == json.loads(expected)


@then(parsers.re(rf"reading the (?P<part>frequency|frequency list|start|end|base dates|modifiers|"
                 rf"original input|kind predicates|context services) of {NAME} gives "
                 r"(?P<expected>.+)$"))
def component(state, part, name, expected):
    call = {"original input": "read-input", "kind predicates": "predicates",
            "context services": "services"}.get(part, part.replace(" ", "-"))
    assert ask(state, name, call) == json.loads(expected)


@then(parsers.re(rf"reading configuration names (?P<names>\[.*\]) from {NAME} gives "
                 r"(?P<expected>.+)$"))
def read_settings(state, names, name, expected):
    assert ask(state, name, "read-settings", *json.loads(names)) == json.loads(expected)


@then(parsers.re(rf'the configuration names known to {NAME} include (?P<expected>\[.*\])$'))
def setting_names(state, name, expected):
    known = ask(state, name, "setting-names")
    assert set(json.loads(expected)) <= set(known)


@then(parsers.re(rf'the library version reported by {NAME} is (?P<expected>".*")'
                 r"(?P<flag> with its zone)?$"))
def version(state, name, expected, flag):
    args = [1] if flag else []
    assert ask(state, name, "library-version", *args) == json.loads(expected)


@then(parsers.re(rf"construction of the last value fails$"))
def construction_fails(state):
    result = run(state)
    assert not result["completed"], result


SERVICE = r"(?P<service>calendar service|zone service)"


@given(parsers.re(rf'{NAME} provides its {SERVICE} as "(?P<child>[\w-]+)"$'))
@when(parsers.re(rf'{NAME} provides its {SERVICE} as "(?P<child>[\w-]+)"$'))
def provides(state, name, service, child):
    create(state, child, "service", service.replace(" ", "-"), name)


@given(parsers.re(r"I construct a new (?P<what>calendar service|zone service|date|duration|"
                  r'recurrence) "(?P<name>[\w-]+)"(?: on "(?P<source>[\w-]+)")?'
                  r'(?: with numeric date order "(?P<order>[^"]+)")?$'))
@when(parsers.re(r"I construct a new (?P<what>calendar service|zone service|date|duration|"
                 r'recurrence) "(?P<name>[\w-]+)"(?: on "(?P<source>[\w-]+)")?'
                 r'(?: with numeric date order "(?P<order>[^"]+)")?$'))
def construct_on(state, what, name, source, order):
    settings = None if order is None else [["dateformat", order]]
    create(state, name, "service-constructor", what.replace(" ", "-"), source, settings=settings)


@then(parsers.re(rf"{NAME} is a (?P<service>calendar service|zone service)$"))
def is_service(state, name, service):
    assert ask(state, name, "service-kind") == service.replace(" ", "-")


@then(parsers.re(rf"{NAME} offers calendar and zone services (?P<expected>\[.*\])$"))
def has_services(state, name, expected):
    assert ask(state, name, "has-services") == json.loads(expected)


@when(parsers.re(rf'{NAME} creates an independent child "(?P<child>[\w-]+)" without settings$'))
def independent_plain(state, name, child):
    create(state, child, "independent", source=name)
