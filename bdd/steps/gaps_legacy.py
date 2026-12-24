"""Steps for the remaining legacy one-call behaviour."""
import json

import pytest
from pytest_bdd import given, parsers, then, when

from support import adapter

FAMILY = "gaps-legacy"


@pytest.fixture
def state():
    return {"world": {}}


def load(cell):
    """Read a JSON example cell; substitution doubles each backslash."""
    return json.loads(cell.replace("\\\\", "\\"))


def ask(state, calls, capture=False):
    message = {"op": "legacy.session", "world": state["world"], "calls": calls}
    if capture:
        message["capture"] = True
    (result,) = adapter.run(FAMILY, [message])
    assert result["completed"], result
    state["answer"] = result["value"]


@given(parsers.re(r"the legacy world (?P<world>.+)"))
def world_is(state, world):
    loaded = load(world)
    state["world"] = {"set": loaded} if isinstance(loaded, list) else loaded


@when(parsers.re(r'the legacy operation "(?P<operation>[a-z-]+)" is given (?P<arguments>\[.*\])'))
def one_call(state, operation, arguments):
    ask(state, [[operation, *load(arguments)]])
    state["single"] = True


@when(parsers.re(r"the legacy calls (?P<calls>\[.*\]) are made"))
def many_calls(state, calls):
    ask(state, load(calls))
    state["single"] = False


@then(parsers.re(r"the legacy answer is (?P<expected>.+)"))
def answer_is(state, expected):
    answer = state["answer"]
    if state.get("single"):
        assert len(answer) == 1, answer
        answer = answer[0]
    assert answer == load(expected)
