"""Perl-only steps: method availability and native warnings."""
from pytest_bdd import parsers, then, when

from steps.object_lifecycle import *  # noqa: F401,F403
from steps.object_lifecycle import NAME, act, ask, create, run


@then(parsers.re(rf"the methods offered by {NAME} are:"))
def offered(state, name, datatable):
    assert ask(state, name, "offers") == dict(zip(datatable[0], datatable[1]))


@then(parsers.parse('that read warns "{prefix}"'))
def warned(state, prefix):
    warnings = state["last"]["warnings"]
    assert len(warnings) == 1 and warnings[0].startswith(prefix), warnings


@when("I construct a new service with an extra argument")
def extra_argument(state):
    create(state, "cal", "service-constructor", "calendar-service", text="junk")
    assert run(state)["completed"]
