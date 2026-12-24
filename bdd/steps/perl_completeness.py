"""Perl warnings of completeness queries on receivers without a date."""
from pytest_bdd import given, parsers, then, when

from steps.completeness import SELECTORS

SETUPS = {"COMP-UNSET": None, "COMP-INVALID": "not a date", "COMP-EMPTY": ""}


@given(parsers.parse('the complete setup and ordered requests of source case "{case}"'))
def setup(session, case):
    session.add("new", on="r")
    if SETUPS[case] is not None:
        session.add("parse", on="r", text=SETUPS[case])


@when("the Perl reference executes those twelve completeness queries")
def query(session, state):
    first = len(session.actions)
    for arguments in SELECTORS.values():
        session.add("complete", on="r", **arguments)
    state["records"] = session.records()[first:]


@then(parsers.parse('each query returns no value and emits one warning containing "{text}"'))
def warned(state, text):
    assert len(state["records"]) == 12
    for record in state["records"]:
        assert record["ret"] is None
        assert len(record["warnings"]) == 1 and text in record["warnings"][0], record


@then("no other warning or exception occurs")
def nothing_else(session):
    records = session.records()
    assert not any("exception" in r for r in records)
    assert sum(len(r["warnings"]) for r in records) == 12
