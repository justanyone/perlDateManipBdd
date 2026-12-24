"""Perl error text and calling-context reads after a rejected parse."""
from pytest_bdd import parsers, then, when

from support import adapter


@when(parsers.parse('Perl parses "{text}" and then reads the value'), target_fixture="reply")
def parse(text):
    (result,) = adapter.run("fixed-offsets", [{"op": "offset.native-failure", "text": text}])
    assert result["completed"], result
    return result["value"]


@then(parsers.parse("the parse status is {status:d}"))
def status_is(reply, status):
    assert reply["status"] == status


@then(parsers.parse('the parse error text is "{error}"'))
def error_is(reply, error):
    assert reply["error"] == error


@then(parsers.parse('the scalar value read is "{scalar}" and the list value read is "{values}"'))
def reads(reply, scalar, values):
    assert (reply["scalar"], reply["list"]) == (scalar, values)


@then(parsers.parse("the value reads emit {count:d} warnings"))
def warned(reply, count):
    assert reply["warnings"] == count


@when(parsers.parse('Perl parses "{text}" with the variable "{name}" set to "{value}"'),
      target_fixture="reply")
def parse_with_variable(text, name, value):
    (result,) = adapter.run("fixed-offsets", [{"op": "offset.parse", "text": text,
                                               "environment": {name: value}}])
    assert result["completed"], result
    return result["value"]


@then(parsers.parse('the parse outcome is "{outcome}"'))
def parse_outcome(reply, outcome):
    assert (reply.get("formatted") or "rejected") == outcome
