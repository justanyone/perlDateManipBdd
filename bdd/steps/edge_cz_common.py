"""Steps shared by the edge-calendar, -zones, -arithmetic, -recurrence, -business families."""
import pytest
from pytest_bdd import given, parsers, then, when

from support import adapter, edge_cz


@pytest.fixture
def session():
    return edge_cz.Session()


def replies(session, family):
    def run(message):
        (result,) = adapter.run(family, [message])
        assert result["completed"], result
        return result["value"]
    answers = session.finish(run)
    for number, answer in enumerate(answers[:-1]):
        assert "refused" not in answer or number in session.expected_refusals, (
            session.message["actions"][number], answer)
    return answers


@given(parsers.re(r"these (?P<part>holidays|events):"))
def definitions(session, part, datatable):
    session.message[part] += datatable[1:]


@given(parsers.re(r"(?!these (?:holidays|events):)(?P<text>.+)"))
@when(parsers.re(r"(?P<text>.+)"))
def perform(session, text):
    session.perform(text)


@then(parsers.re(r'(?P<subject>.+?) is "(?P<expected>[^"]*)"'))
def subject_is(session, family, subject, expected):
    session.ask(subject)
    answer = replies(session, family)[-1]
    assert "refused" not in answer, answer
    assert edge_cz.shown(answer["value"]) == expected


@then(parsers.re(r"(?P<subject>.+?) is refused"))
def subject_is_refused(session, family, subject):
    number = session.ask(subject)
    answer = replies(session, family)[-1]
    assert "refused" in answer, answer
    session.expected_refusals.add(number)
