"""Perl-only steps: native nth-weekday carriers."""
from pytest_bdd import given, parsers, then, when

from steps.calendar_common import *  # noqa: F401,F403
from steps.calendar_common import loads
from steps.perl_calendar_common import native
from steps.perl_weekdays import same_call


@given(parsers.re(r"native profile (?P<profile>\w+) uses binding (?P<binding>\{.*\})"))
def binding(state, profile, binding):
    state.update(profile=profile, binding=loads(binding))


@when(parsers.re(r"native arguments (?P<args>\[.*\]) run after setup (?P<setup>\{.*\})"))
def run_arguments(state, args, setup):
    setup = loads(setup)
    state["got"] = native(state["profile"], state["binding"]["callable"], loads(args))
    assert state["got"]["setup"]["config"] == setup["requested_configuration"]
    assert state["got"]["setup"]["return"] == setup["return"]


@then(parsers.re(r"the (?P<context>scalar|list) outcome is (?P<expected>\{.*\})"))
def outcome(state, context, expected):
    same_call(state["got"][context], loads(expected), context)
