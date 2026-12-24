"""Steps for ordering dates, date texts, field records and durations."""
import json

import pytest
from pytest_bdd import given, parsers, then, when

from support import adapter

FAMILY = "date-comparison"


@pytest.fixture
def state():
    return {}


def one(request):
    (result,) = adapter.run(FAMILY, [request])
    assert result["completed"], result
    return result["value"]


@given(parsers.parse("a fresh English ASCII parsing context with local zone \"{zone}\""))
def context_zone(zone):
    assert zone == "Etc/UTC"


@given("numeric dates use month/day/year order")
def month_first():
    pass


@given(parsers.parse('the fixed clock is "{clock}"'))
def fixed_clock(clock):
    assert clock == "2040-02-28 10:20:30 Etc/UTC"


@given("text, field collections and absent values are written in JSON notation")
def json_notation():
    pass


@given("comparison results -1, 0 and 1 mean before, equal and after respectively")
def signs():
    pass


@given("null means no comparison result, distinct from equality")
def null_result():
    pass


@given("two fresh date objects with the fixed context")
def two_values(state):
    state["request"] = {"op": "date.compare-values"}


@when(parsers.re(r"I parse (?P<left>.+) into the first and (?P<right>.+) into the second"))
def parse_both(state, left, right):
    state["request"].update(left=json.loads(left), right=json.loads(right))


@when("I leave the second unset after parsing the first")
def parse_first_only(state):
    state["request"]["left"] = "2040-02-29 12:00:00"


@when("I leave the first unset and parse the second")
def parse_second_only(state):
    state["request"]["right"] = "2040-02-29 12:00:00"


@when(parsers.re(r"I compare the first value with a (?P<other>text|duration) instead of a date"))
def compare_other(state, other):
    state["request"].update(left="2040-02-29 12:00:00", other=other)
    state["out"] = one(state["request"])


@then(parsers.parse("the ordered parse statuses are {statuses}"))
def statuses_are(state, statuses):
    state["out"] = one(state["request"])
    assert state["out"]["status"] == json.loads(statuses)


@then(parsers.parse("their ordered errors are {errors}"))
def errors_are(state, errors):
    assert state["out"]["errors"] == json.loads(errors)


@when("I compare the first object with the second without prior value reads")
def compare_values(state):
    state["out"] = one(state["request"])


@then(parsers.parse("their ordered errors remain {errors}"))
def errors_remain(state, errors):
    assert state["out"]["errors_after"] == json.loads(errors)


@given(parsers.re(r"the (?P<profile>current|legacy)-text functional comparison profile"))
def text_profile(state, profile):
    state["profile"] = profile


@when(parsers.re(r"I compare date texts (?P<left>.+) and (?P<right>.+)"))
def compare_texts(state, left, right):
    state["out"] = {"result": one({"op": "date.compare-texts", "profile": state["profile"],
                                   "left": json.loads(left), "right": json.loads(right)})}


@given("the field comparison profile")
def field_profile():
    pass


@when(parsers.re(r"I compare the field collections (?P<left>\[.*?\]) and (?P<right>\[.*\])"))
def compare_fields(state, left, right):
    state["out"] = one({"op": "date.compare-fields", "left": json.loads(left),
                        "right": json.loads(right)})


@then(parsers.parse("the comparison result is {result}"))
def result_is(state, result):
    assert state["out"]["result"] == json.loads(result)


@then("the service error before and after comparison is empty")
def no_service_error(state):
    assert (state["out"]["error_before"], state["out"]["error_after"]) == ("", "")


@when(parsers.re(r'I compare duration (?P<left>".*?") with duration (?P<right>".*")'))
def compare_durations(state, left, right):
    state["out"] = one({"op": "duration.compare", "left": json.loads(left),
                        "right": json.loads(right)})


@when(parsers.re(r'I compare duration (?P<left>".*?") with an unset date'))
def compare_duration_date(state, left):
    state["out"] = one({"op": "duration.compare", "left": json.loads(left), "right": "0",
                        "other_date": True})


@then(parsers.parse("the duration parse statuses are {statuses}"))
def duration_statuses(state, statuses):
    assert state["out"]["status"] == json.loads(statuses)


@when(parsers.re(r'I compare duration (?P<left>".*?") with a business duration (?P<right>".*")'))
def compare_business(state, left, right):
    state["out"] = one({"op": "duration.compare", "left": json.loads(left),
                        "right": json.loads(right), "right_business": True})
