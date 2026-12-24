"""Perl warning channels of the partial-parsing edge requests."""
from pytest_bdd import given, parsers, then, when

from steps.partial_parsing_edges import CALLS, make


@given("the four-call holiday gate control")
def holiday_control(session):
    session.config["holidays"] = ["Feb 29 = Founders Day"]
    for name, do, gated in CALLS:
        make(session, name, "2039-12-31 07:08:09 Etc/UTC")
        session.add(do, on=name, text="Founders Day",
                    options=["noholidays"] if gated else [])


@when("its four fresh receiver calls are executed")
def run_control(session, state):
    state["warnings"] = [w for r in session.records() for w in r["warnings"]]


@given(parsers.re(r"the (?P<which>current|legacy) binding absent-leading-token control"))
def absent_token(state, which):
    state["profile"] = which + "-text"


@when(parsers.re(r"the (?:current|legacy) Perl binding parses the token collection"))
def parse_control(session, state):
    record = session.run("prefix", profile=state["profile"], carrier="tokens",
                         value=[None, "2040-02-29", "tail"])
    state["warnings"] = record["warnings"]


def kinds(warnings):
    found = {"undefined": 0, "deprecation": 0, "other": 0}
    for text in warnings:
        if "Use of uninitialized value" in text:
            found["undefined"] += 1
        elif "deprecated" in text:
            found["deprecation"] += 1
        else:
            found["other"] += 1
    return found


@then(parsers.parse("the Perl warning channel contains exactly {count:d} undefined-component warnings"))
@then(parsers.parse("the Perl warning channel contains exactly {count:d} uninitialized-token warnings"))
def uninitialized(state, count):
    assert kinds(state["warnings"])["undefined"] == count, state["warnings"]


@then("it contains no deprecation warning")
def no_deprecation(state):
    assert kinds(state["warnings"])["deprecation"] == 0


@then(parsers.parse("it contains exactly {count:d} binding deprecation warning"))
def deprecation(state, count):
    assert kinds(state["warnings"])["deprecation"] == count


@then("it contains no other warnings")
def no_other(state):
    assert kinds(state["warnings"])["other"] == 0, state["warnings"]
