"""Steps for scripts of actions on named values."""
import json

import pytest
from pytest_bdd import given, parsers, then, when

from support import adapter

FAMILY = "gaps-current"


class Script:
    """Collects actions; each assertion replays them all in one fresh process."""

    def __init__(self):
        self.zone = None
        self.actions = []
        self.replies = []

    def add(self, **action):
        self.actions.append(action)

    def result(self):
        if len(self.replies) != len(self.actions):
            message = {"op": "script.run", "zone": self.zone, "actions": self.actions}
            (result,) = adapter.run(FAMILY, [message])
            assert result["completed"], result
            self.replies = result["value"]
            self.warnings = result["warnings"]
        return self.replies[-1]

    def reply(self):
        last = self.result()
        assert "refused" not in last, last
        return last["reply"]


@pytest.fixture
def script():
    return Script()


def act(script, name, action, args):
    script.add(do=action, on=name, args=json.loads(args) if args else [])


@given(parsers.re(r'the local zone "(?P<zone>[^"]+)"'))
def local_zone(script, zone):
    script.zone = zone


@given(parsers.re(r'a (?P<kind>date|duration|recurrence) "(?P<name>\w+)"'))
@when(parsers.re(r'a (?P<kind>date|duration|recurrence) "(?P<name>\w+)"'))
def new_value(script, kind, name):
    script.add(do="new", on=name, kind=kind)


@given(parsers.re(r"the definitions (?P<lines>\[.*\])"))
def definitions(script, lines):
    script.add(do="define", text="\n".join(json.loads(lines)))


@given("the one-call functions")
def functions(script):
    script.add(do="functions")


@when(parsers.re(r'"(?P<name>\w+)" does "(?P<action>[\w-]+)"(?: with (?P<args>\[.*\]))?'))
def does(script, name, action, args):
    act(script, name, action, args)


@then(parsers.re(
    r'"(?P<name>\w+)" answers "(?P<action>[\w-]+)"(?: with (?P<args>\[.*?\]))? as (?P<expected>.+)'))
def answers(script, name, action, args, expected):
    act(script, name, action, args)
    assert script.reply() == json.loads(expected)


@then(parsers.re(r'"(?P<name>\w+)" refuses "(?P<action>[\w-]+)"(?: with (?P<args>\[.*\]))?'))
def refuses(script, name, action, args):
    act(script, name, action, args)
    assert "refused" in script.result(), script.result()


@then(parsers.re(r'the error of "(?P<name>\w+)" is (?P<expected>".*")'))
def error_is(script, name, expected):
    act(script, name, "error", None)
    assert script.reply() == json.loads(expected)
