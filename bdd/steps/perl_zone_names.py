"""Perl calling-context carriers for zone-name calls."""
import json

from pytest_bdd import parsers, then, when

from support import adapter

COLUMNS = ["outcome", "diagnostics", "clear", "before", "after"]


@when("Perl makes these native zone calls in order:", target_fixture="native")
def calls(datatable):
    rows = datatable[1:]
    steps = [{"operation": r[0], "context": r[1], "arguments": json.loads(r[2])}
             for r in rows]
    (result,) = adapter.run("zone-names", [{"op": "zone-names.native",
                                            "steps": steps}])
    assert result["completed"], result
    return rows, result["value"]


def normalized(column, text):
    """Compare JSON payloads as values, not as spellings."""
    head, _, body = text.partition(" ")
    if head in ("list", "scalar", "warnings"):
        return head, json.loads(body)
    return text, None


@then("every native call has the listed outcome, diagnostics and error reads")
def check(native):
    rows, observed = native
    for row, got in zip(rows, observed, strict=True):
        for column, expected in zip(COLUMNS, row[3:]):
            assert normalized(column, got[column]) == normalized(column, expected), (row, got)
