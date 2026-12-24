"""Perl error text of the working-date check."""
from pytest_bdd import parsers, then, when

from support import adapter


@when(parsers.parse('Perl checks the invalid text "{text}" as a working date'),
      target_fixture="reply")
def check(text):
    (result,) = adapter.run("zones-business", [{
        "op": "calendar.session", "interface": "current-value",
        "actions": [{"do": "working", "at": text, "check_time": 1}]}])
    assert result["completed"], result
    return result["value"][0]["value"]


@then("parsing returns status 1 and the check returns an undefined value")
def undefined(reply):
    assert (reply["parse_status"], reply["working"]) == (1, None)


@then(parsers.parse('the stored error text is "{error}"'))
def text_is(reply, error):
    assert reply["error"] == error
