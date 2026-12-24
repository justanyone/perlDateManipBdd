"""Steps for transition boundaries. Records are only formatted here."""
import pytest
from pytest_bdd import given, parsers, then, when

from support import adapter

FAMILY = "zone-transition-boundaries"


@pytest.fixture
def case():
    return {}


def call(request):
    (result,) = adapter.run(FAMILY, [request])
    assert result["completed"], result
    return result["value"]


def described(records):
    if not records:
        return "no records"
    return "; ".join(
        f"{r['utc_start']} UTC/{r['wall_start']} local/{r['offset']}/"
        f"{r['abbreviation']}/{r['dst']} through {r['utc_end']} UTC/"
        f"{r['wall_end']} local" for r in records)


@given("an English ASCII date-time context")
@given("numeric dates use month/day/year order")
def context():
    pass


@given(parsers.parse('the configured local zone is "{zone}"'))
def local_zone(zone):
    assert zone == "Etc/UTC"


@given(parsers.parse('the fixed reference date-time is "{clock}"'))
def clock_is(clock):
    assert clock == "2040-02-28 10:20:30 Etc/UTC"


@given(parsers.parse("the pinned 7.00 reference profile with time-zone data {version}"))
def pinned(version):
    assert version == "2026c"


@given(parsers.parse('observation case "{observation}" uses named zone "{zone}"'))
@given(parsers.parse('observation case "{observation}" and named zone "{zone}"'))
def zone_case(case, observation, zone):
    case["zone"] = zone


@given(parsers.parse('observation case "{observation}", named zone "{zone}", and UTC year {year:d}'))
def year_case(case, observation, zone, year):
    case.update(zone=zone, year=year)


@given(parsers.parse('the UTC date-time is "{utc}"'))
def utc_is(case, utc):
    case["utc"] = utc.removesuffix(" Etc/UTC")


@when("I convert that UTC value to the named zone")
def convert(case):
    case["reply"] = call({"op": "boundary.convert-instant",
                          "utc": case["utc"], "zone": case["zone"]})


@when(parsers.parse('a fresh date-time parses the same UTC value and is converted to "{zone}"'))
def parsed(case, zone):
    assert zone == case["zone"]


@then("the conversion succeeds")
def succeeded(case):
    assert case["reply"]["status"] == 0


@then(parsers.parse('the civil date-time is "{local}"'))
def local_is(case, local):
    assert case["reply"]["local"] == local


@then(parsers.parse('the offset is "{offset}"'))
def offset_is(case, offset):
    assert case["reply"]["offset"] == offset


@then(parsers.parse("the daylight-saving flag is {dst:d}"))
def dst_is(case, dst):
    assert case["reply"]["dst"] == dst


@then(parsers.parse('the abbreviation is "{abbreviation}"'))
def abbreviation_is(case, abbreviation):
    assert case["reply"]["abbreviation"] == abbreviation


@then("absolute period lookup for that UTC value returns the same offset, "
      "abbreviation, and daylight-saving flag")
def period_agrees(case):
    reply = case["reply"]
    for key in ("offset", "abbreviation", "dst"):
        assert reply["period"][key] == reply[key]


@then("parsing and conversion each return status 0 with an empty error")
def both_ok(case):
    reply = case["reply"]
    assert (reply["parse_status"], reply["parse_error"]) == (0, "")
    assert (reply["convert_status"], reply["convert_error"]) == (0, "")


@then("before conversion its numeric fields equal the UTC date-time fields")
def before_fields(case):
    assert case["reply"]["before"] == case["utc"]


@then(parsers.parse('rendering it with pattern "{pattern}" returns "{rendered}"'))
def rendered_is(case, pattern, rendered):
    assert case["reply"]["rendered"] == rendered


@then(parsers.parse('its numeric fields are "{fields}"'))
def fields_are(case, fields):
    assert case["reply"]["fields"] == [int(f) for f in fields.split(",")]


def wall_period(zone, wall, selector):
    return call({"op": "boundary.wall-period", "zone": zone, "wall": wall,
                 "selector": selector})


@when(parsers.parse('I request the wall-clock period for "{wall}" with daylight selector {selector:d}'))
def request_wall(case, wall, selector):
    case["records"] = wall_period(case["zone"], wall, selector)


@then("no period is returned")
def no_period(case):
    assert case["records"] == []


@then(parsers.parse('the period offset is "{offset}"'))
def period_offset(case, offset):
    assert [r["offset"] for r in case["records"]] == [offset]


@then(parsers.parse('its abbreviation is "{abbreviation}"'))
def period_abbreviation(case, abbreviation):
    assert case["records"][0]["abbreviation"] == abbreviation


@then(parsers.parse("its daylight-saving flag is {dst:d}"))
def period_dst(case, dst):
    assert case["records"][0]["dst"] == dst


@when("I list periods that begin in that year")
def begin(case):
    case["lists"] = call({"op": "boundary.periods", "zone": case["zone"],
                          "year": case["year"]})
    case["current"] = "beginning"


@when("I list every period that intersects that year")
def intersect(case):
    case["current"] = "intersecting"


@then(parsers.parse('the ordered period records are exactly "{expected}"'))
def exact(case, expected):
    assert described(case["lists"][case["current"]]) == expected


@when(parsers.parse('I request wall-clock periods for "{first}", "{second}", and "{third}"'))
def three(case, first, second, third):
    case["records"] = [r for wall in (first, second, third)
                       for r in wall_period(case["zone"], wall, 0)]
    assert len(case["records"]) == 3


@then(parsers.parse('every request returns offset "{offset}", abbreviation '
                    '"{abbreviation}", and daylight-saving flag {dst:d}'))
def every(case, offset, abbreviation, dst):
    for r in case["records"]:
        assert (r["offset"], r["abbreviation"], r["dst"]) == (offset, abbreviation, dst)


@then(parsers.parse('each result is the period from "{start} UTC" through "{end} UTC"'))
def each(case, start, end):
    for r in case["records"]:
        assert (r["utc_start"], r["utc_end"]) == (start, end)
