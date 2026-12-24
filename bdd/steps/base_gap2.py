"""Steps for the calendar, zone and setting sessions of the base gap scenarios."""
import json

import pytest
from pytest_bdd import parsers, then, when

from support import adapter

FAMILY = "base-gap2"


class Session:
    """Collects actions; each assertion replays them all in one fresh process."""

    def __init__(self):
        self.actions = []

    def result(self):
        message = {"op": "base-gap2.session", "actions": self.actions}
        (result,) = adapter.run(FAMILY, [message])
        assert result["completed"], result
        self.warnings = result["warnings"]
        return result["value"][-1]


@pytest.fixture
def session():
    return Session()


def add(session, action, args):
    session.actions.append([action, *(json.loads(args) if args else [])])


@when(parsers.re(r'the session does "(?P<action>[\w-]+)"(?: with (?P<args>\[.*\]))?'))
def does(session, action, args):
    add(session, action, args)


@then(parsers.re(
    r'the session answers "(?P<action>[\w-]+)"(?: with (?P<args>\[.*?\]))? as (?P<expected>.+)'))
def answers(session, action, args, expected):
    add(session, action, args)
    last = session.result()
    assert "refused" not in last, last
    assert last["reply"] == json.loads(expected)


@then(parsers.re(r'the session refuses "(?P<action>[\w-]+)"(?: with (?P<args>\[.*\]))?'))
def refuses(session, action, args):
    add(session, action, args)
    assert "refused" in session.result()
