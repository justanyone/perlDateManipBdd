"""Steps for recurrences.

A scenario records an ordered action list. The list runs in one adapter process
when a Then step first asks for a result. Expected values come from features.
"""
import pytest
from pytest_bdd import given, parsers, step, then, when

from support import adapter

FAMILY = "recurrence"
NAME = r'"(?P<name>\w+)"'
FIELD = r"(?P<field>lower bound|upper bound|anchor)"


class State:
    def __init__(self):
        self.config = {}
        self.holidays = []
        self.actions = []
        self.cache = None
        self.last = None

    def results(self):
        if self.cache is None:
            reply, = adapter.run(FAMILY, [{
                "op": FAMILY + ".session", "config": self.config,
                "holidays": self.holidays, "actions": self.actions}])
            assert reply["completed"], reply
            self.cache = reply["value"]
        return self.cache

    def act(self, action):
        """Record an action under test."""
        self.actions.append(action)
        self.cache = None
        self.last = len(self.actions) - 1

    def of_last(self):
        result = self.results()[self.last]
        assert not result.get("failed"), result
        return result

    def read(self, name):
        """Observe a recurrence without changing which action is under test."""
        self.actions.append({"do": "read", "name": name})
        self.cache = None
        result = self.results()[-1]
        assert not result.get("failed"), result
        return result


@pytest.fixture
def state():
    return State()


def listing(text):
    return [part.strip() for part in text.split(",")] if text else []


def shown(value):
    return "absent" if value is None else value


# --- configuration

@given("the configuration:")
def configuration(state, datatable):
    state.config.update({k: v for k, v in datatable[1:]})


@step(parsers.parse('the setting "{key}" is "{value}"'))
def setting(state, key, value):
    state.config[key] = value


@step(parsers.parse('the holiday "{date}" is named "{name}"'))
def holiday(state, date, name):
    state.holidays.append([date, name])


# --- creating

@step(parsers.re(rf'recurrence {NAME} is created'))
def create(state, name):
    state.act({"do": "create", "name": name})


@step(parsers.re(rf'recurrence {NAME} is created from "(?P<text>[^"]*)"'))
def create_from(state, name, text):
    state.act({"do": "create", "name": name, "args": [text]})


@step(parsers.re(rf'recurrence {NAME} is derived from date "(?P<date>[^"]*)"'
                 r' with frequency "(?P<text>[^"]*)"'))
def derive(state, name, date, text):
    state.act({"do": "derive", "name": name, "date": date, "text": text})


@step(parsers.re(rf'recurrence {NAME} has frequency "(?P<text>[^"]*)"'))
def has_frequency(state, name, text):
    state.act({"do": "create", "name": name})
    state.act({"do": "frequency", "name": name, "text": text})


# --- changing

@step(parsers.re(rf'the frequency of {NAME} is set to "(?P<text>[^"]*)"'))
def set_frequency(state, name, text):
    state.act({"do": "frequency", "name": name, "text": text})


def set_field(state, name, field, value, **extra):
    state.act(dict({"do": "field", "name": name, "field": field,
                    "value": value}, **extra))


@step(parsers.re(rf'the {FIELD} of {NAME} is set to "(?P<value>[^"]*)" ?'))
def set_field_text(state, field, name, value):
    set_field(state, name, field, value)


@step(parsers.re(rf'the {FIELD} of {NAME} is set to "(?P<value>[^"]*)"'
                 r' as (?:a|an) (?P<carrier>date value|unusable value)'))
def set_field_carried(state, field, name, value, carrier):
    set_field(state, name, field, value, carrier=carrier)


@step(parsers.re(rf'the {FIELD} of {NAME} is set to "(?P<value>[^"]*)"'
                 r' as date text'))
def set_field_as_text(state, field, name, value):
    set_field(state, name, field, value)


@step(parsers.re(rf'the {FIELD} of {NAME} is set to "(?P<value>[^"]*)"'
                 r' with limits applied before modifiers'))
def set_field_unmodified(state, field, name, value):
    set_field(state, name, field, value, unmodified=1)


@step(parsers.re(rf'the modifiers of {NAME} are set to "(?P<text>[^"]*)"'))
def set_modifiers(state, name, text):
    state.act({"do": "modifiers", "name": name, "values": [text]})


@step(parsers.re(rf'modifiers "(?P<first>[^"]*)" and "(?P<second>[^"]*)"'
                 rf' are given to {NAME}'))
def give_modifiers(state, first, second, name):
    state.act({"do": "modifiers", "name": name, "values": [first, second]})


@step(parsers.re(rf'modifier "(?P<token>[^"]*)" is appended to {NAME}'))
def append_modifier(state, token, name):
    state.act({"do": "modifiers", "name": name, "values": ["+", token]})


@step(parsers.re(rf'{NAME} is given no modifier arguments'))
def no_modifiers(state, name):
    state.act({"do": "modifiers", "name": name, "values": []})


def parse_action(state, name, text, args):
    state.act({"do": "parse", "name": name, "text": text,
               "args": [None if a == "null" else int(a) if a.isdigit() else a
                        for a in args]})


@step(parsers.re(rf'{NAME} is parsed from "(?P<text>[^"]*)"'))
def parse(state, name, text):
    parse_action(state, name, text, [])


@step(parsers.re(rf'{NAME} is parsed from "(?P<text>[^"]*)"'
                 r' with arguments "(?P<args>[^"]*)"'))
def parse_args(state, name, text, args):
    parse_action(state, name, text, listing(args))


# --- asking for events

@step(parsers.re(rf'{NAME} is asked for event (?P<index>-?\d+)'))
def nth(state, name, index):
    state.act({"do": "nth", "name": name, "index": int(index)})


@step(parsers.re(rf'{NAME} moves to the (?P<way>next|previous) event'))
def move(state, name, way):
    state.act({"do": way, "name": name})


@then(parsers.re(rf'{NAME} answers in order:'))
def answers(state, name, datatable):
    start = len(state.actions)
    for ask, _ in datatable[1:]:
        if ask in ("next", "previous"):
            state.act({"do": ask, "name": name})
        else:
            state.act({"do": "nth", "name": name, "index": int(ask)})
    got = state.results()[start:]
    assert not any(r.get("failed") for r in got), got
    assert [[row[0], shown(r["event"])]
            for row, r in zip(datatable[1:], got)] == datatable[1:]


@then(parsers.re(rf'events (?P<low>-?\d+) to (?P<high>-?\d+) of {NAME} are'
                 r' "(?P<events>[^"]*)"'))
def event_range(state, low, high, name, events):
    start = len(state.actions)
    for index in range(int(low), int(high) + 1):
        state.act({"do": "nth", "name": name, "index": index})
    got = state.results()[start:]
    assert not any(r.get("failed") for r in got), got
    assert [shown(r["event"]) for r in got] == listing(events)


def enumerate_action(state, name, args, **extra):
    state.act(dict({"do": "dates", "name": name, "args": args}, **extra))


@step(parsers.re(rf'{NAME} is enumerated'))
def enumerate_all(state, name):
    enumerate_action(state, name, [])


@step(parsers.re(rf'{NAME} is enumerated from "(?P<first>[^"]*)"'
                 r' through "(?P<last>[^"]*)" ?'))
def enumerate_between(state, name, first, last):
    enumerate_action(state, name, [first, last])


@step(parsers.re(rf'{NAME} is enumerated from "(?P<first>[^"]*)"'
                 r' through "(?P<last>[^"]*)" as (?P<carrier>date values'
                 r'|unusable values)'))
def enumerate_carried(state, name, first, last, carrier):
    enumerate_action(state, name, [first, last], carrier=carrier[:-1])


@step(parsers.re(rf'{NAME} is enumerated from "(?P<first>[^"]*)"'
                 r' through "(?P<last>[^"]*)" with limits applied before'
                 r' modifiers'))
def enumerate_unmodified(state, name, first, last):
    enumerate_action(state, name, [first, last, 1])


@step(parsers.re(rf'{NAME} is enumerated with only a (?P<which>lower|upper)'
                 r' limit "(?P<limit>[^"]*)"'))
def enumerate_one_limit(state, name, which, limit):
    args = [limit] if which == "lower" else [None, limit]
    enumerate_action(state, name, args)


# --- recurrence functions

@step(parsers.re(r'the (?P<profile>current|legacy) recurrence function'
                 r' (?P<mode>describes|lists) "(?P<args>[^"]*)"'))
def function(state, profile, mode, args):
    state.act({"do": "function", "profile": profile,
               "args": args.split(" ; "), "list": mode == "lists"})


# --- outcomes of the last action

@then("the change succeeds")
def change_succeeds(state):
    assert state.of_last()["status"] == 0, state.of_last()


@then(parsers.parse("the change reports status {status:d}"))
def change_status(state, status):
    assert state.of_last()["status"] == status, state.of_last()


@then(parsers.re(r'the event is "(?P<event>[^"]*)"'))
def event_is(state, event):
    assert shown(state.of_last()["event"]) == event, state.of_last()


@then("no event is returned")
def no_event(state):
    assert state.of_last()["event"] is None, state.of_last()


@then("the lookup is accepted")
def lookup_accepted(state):
    assert state.of_last()["lookup"] == "", state.of_last()


@then("the lookup is refused")
def lookup_refused(state):
    assert state.of_last()["lookup"] != "", state.of_last()


@then("the call does not complete")
def not_complete(state):
    result = state.results()[state.last]
    assert result.get("failed") is True, result
    assert "event" not in result and "lookup" not in result, result


@then(parsers.re(r'the events are "(?P<events>[^"]*)"'))
def events_are(state, events):
    assert state.of_last()["events"] == listing(events)


@then("there are no events")
def no_events(state):
    assert state.of_last()["events"] == []


@then(parsers.parse('there are {count:d} events from "{first}" to "{last}"'))
def event_count(state, count, first, last):
    events = state.of_last()["events"]
    assert [len(events), events[0], events[-1]] == [count, first, last]


@then("the function returns one empty item")
def function_empty_item(state):
    assert state.of_last()["events"] == [""]


@then(parsers.re(r'the description is "(?P<text>[^"]*)"'))
def description(state, text):
    assert state.of_last()["value"] == text


# --- stored state

@then(parsers.re(rf'{NAME} is a recurrence'))
def is_recurrence(state, name):
    assert state.read(name)["recurrence"] is True


@then(parsers.re(rf'the frequency of {NAME} is "(?P<text>[^"]*)"'))
def frequency_is(state, name, text):
    assert (state.read(name)["frequency"] or "") == text


@then(parsers.re(rf'the {FIELD} of {NAME} is "(?P<value>[^"]*)"'))
def field_is(state, field, name, value):
    key = {"lower bound": "start", "upper bound": "end",
           "anchor": "anchor"}[field]
    assert shown(state.read(name)[key]) == value


@then(parsers.re(rf'the effective anchor of {NAME} is "(?P<value>[^"]*)"'))
def effective_is(state, name, value):
    assert shown(state.read(name)["effective"]) == value


@then(parsers.re(rf'the modifier list of {NAME} is "(?P<text>[^"]*)"'))
def modifiers_are(state, name, text):
    assert state.read(name)["modifiers"] == text


@then(parsers.re(rf'{NAME} reports no error'))
def no_error(state, name):
    assert not state.read(name)["error"]


@then(parsers.re(rf'{NAME} reports an error'))
def has_error(state, name):
    assert state.read(name)["error"]


@then(parsers.re(r'the source date of the derivation is "(?P<value>[^"]*)"'))
def source_is(state, value):
    assert state.of_last()["source"] == value
