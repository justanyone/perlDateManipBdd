"""Steps for timezone period queries. Summaries are only formatted here."""
import json

import pytest
from pytest_bdd import given, parsers, then, when

from support import adapter

FAMILY = "zone-periods"


def call(request):
    (result,) = adapter.run(FAMILY, [request])
    assert result["completed"], result
    return result["value"]


def summary(records):
    if not records:
        return "no records"
    return "; ".join(
        f"{r['utc_start']} UTC through {r['utc_end']} UTC, {r['offset']}, "
        f"{r['abbreviation']}, dst {r['dst']}" for r in records)


@given(parsers.parse('timezone data "{data}" and rules "{rules}"'))
def data_versions(data, rules):
    pass


@given(parsers.parse('the process zone is "{zone}"'))
def process_zone(zone):
    assert zone == "Etc/UTC"


@given(parsers.parse('the process zone is "{zone}" with fixed reference clock "{clock}"'))
def process_clock(zone, clock):
    assert (zone, clock) == ("Etc/UTC", "2040-02-28 10:20:30")


@given("English input and external-configuration isolation are enabled")
def isolation():
    pass


@given(parsers.parse('the timezone-period profile "{name}" has:'))
def profile(name, datatable):
    assert name == "tzdata-2026c-2040"


@when(parsers.parse("I make the generic request {request}"), target_fixture="records")
def generic(request):
    body = json.loads(request)
    op = "periods.for-date" if "date" in body else "periods.all"
    return call({"op": op, **body})


@when(parsers.parse("I make the generic period-for-date request {request}"),
      target_fixture="records")
def for_date(request):
    return call({"op": "periods.for-date", **json.loads(request)})


@when(parsers.parse("I make the generic period-list request {request}"),
      target_fixture="records")
def period_list(request):
    body = json.loads(request)
    op = "periods.all" if "year" in body else "periods.list"
    return call({"op": op, **body})


@when(parsers.parse('I read the {selection} periods of "{zone}" for {year:d}, '
                    "edit the reply, and read them again"), target_fixture="copies")
def read_twice(selection, zone, year):
    return call({"op": "periods.copy-check", "selection": selection,
                 "zone": zone, "year": year})


@then(parsers.parse('both readings are exactly "{periods}"'))
def both_readings(copies, periods):
    assert summary(copies["first"]) == periods
    assert summary(copies["second"]) == periods


@then(parsers.parse("exactly {count:d} records are returned"))
def count_is(records, count):
    assert len(records) == count


@then(parsers.parse('the exact reference period summary is "{period}"'))
def reference_summary(records, period):
    assert summary(records) == period


@then(parsers.parse('the ordered period summary is exactly "{period}"'))
def ordered_summary(records, period):
    assert summary(records) == period


@then(parsers.parse('their ordered summaries are exactly "{periods}"'))
def summaries(records, periods):
    assert summary(records) == periods


@then("the records have these wall-clock bounds:")
def wall_bounds(records, datatable):
    assert [[r["wall_start"], r["wall_end"]] for r in records] == datatable[1:]
