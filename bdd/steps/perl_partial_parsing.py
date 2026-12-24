"""Perl carriers: unsupported reference kinds and the printed diagnostic."""
from pytest_bdd import given, parsers, then, when


@given(parsers.parse('the "{profile}" Perl leading-date binding'))
def binding(state, profile):
    state["profile"] = profile


@given(parsers.parse('the input is a mapping reference containing date "{date}"'))
def mapping(state, date):
    state["input"] = {"date": date}


@when("the binding requests a date from that reference with no parser gates")
def call(session, state):
    state["record"] = session.run("prefix", profile=state["profile"],
                                  carrier="mapping", value=state["input"])


@then("the scalar return is empty text")
def empty(state):
    assert state["record"]["ret"]["result"] == ""


@then("the mapping reference is unchanged")
def unchanged(state):
    assert state["record"]["ret"]["carrier"] == state["input"]


@then(parsers.parse('standard output is exactly "{text}" followed by one line feed'))
def output(state, text):
    assert state["record"]["stdout"] == text + "\n"


@when(parsers.parse('the binding requests a date from text "{text}" with gate "{gate}"'))
def gated_call(session, state, text, gate):
    state["record"] = session.run("prefix", profile=state["profile"],
                                  carrier="plain", value=text, options=[gate])
