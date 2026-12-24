"""Perl carriers of the remaining legacy behaviour: lines printed by a call."""
from pytest_bdd import parsers, then, when

from steps.gaps_legacy import *  # noqa: F401,F403  (registers the shared steps)
from steps.gaps_legacy import ask, load


@when(parsers.re(
    r"the legacy calls (?P<calls>\[.*\]) are made with printed lines collected"))
def calls_with_output(state, calls):
    ask(state, load(calls), capture=True)
    state["single"] = False
    # Trace lines repeat once per internal call; keep each distinct line once.
    state["answer"]["printed"] = sorted(set(state["answer"]["printed"]))
