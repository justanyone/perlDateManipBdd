"""Steps for parsing civil times with explicit offsets."""
import json

import pytest
from pytest_bdd import given, parsers, then, when

from support import adapter

FAMILY = "fixed-offsets"


@pytest.fixture
def parse():
    return {"preferences": []}


@given(parsers.parse('public example "{case}"'))
def example(case):
    pass


@given(parsers.parse("the offset zone preference {preference}"))
def prefer(parse, preference):
    parse["preferences"].append(json.loads(preference))


@when(parsers.parse('I parse the civil time "{text}" with the fixed-offset parser'))
def parse_text(parse, text):
    (result,) = adapter.run(FAMILY, [{"op": "offset.parse", "text": text,
                                      "preferences": parse["preferences"]}])
    assert result["completed"], result
    parse["reply"] = result["value"]


@then(parsers.parse('the parsed-zone text is "{expected}"'))
def parsed_is(parse, expected):
    assert parse["reply"]["parsed"] == expected


@then(parsers.parse('the UTC text is "{expected}"'))
def utc_is(parse, expected):
    assert parse["reply"]["utc"] == expected


@then(parsers.parse('formatting as local date, time, numeric offset, and zone text is "{expected}"'))
def formatted_is(parse, expected):
    assert parse["reply"]["formatted"] == expected


@then(parsers.parse('the selected zone name is "{expected}"'))
def zone_is(parse, expected):
    assert parse["reply"]["zone"] == expected


@then("the parse error is empty")
def no_error(parse):
    assert (parse["reply"]["status"], parse["reply"]["error"]) == (0, "")


@then("the parse is rejected")
def rejected(parse):
    assert parse["reply"]["status"] == 1
    assert "parsed" not in parse["reply"]
