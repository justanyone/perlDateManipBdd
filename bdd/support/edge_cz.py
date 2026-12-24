"""Sentences of the edge-calendar, -zones, -arithmetic, -recurrence, -business families.

A scenario is one session: settings and holidays first, then an ordered list of
actions on a working date, a second date, an interval, a second interval and a
recurrence. ACTIONS turns a Given/When sentence into actions; QUESTIONS turns
the subject of a Then sentence into one action whose answer is compared.
"""
import re

DATE, OTHER, SPAN, SPAN2, RULE = "date", "second date", "interval", "second interval", "recurrence"
SETTINGS = ("first weekday|week-one rule|work week|work hours|all-day work|prefer later day|"
            "recurrence range|maximum attempts|number order|omitted time|clock|"
            "forget holidays|forget events")


def split_list(text, separator=", "):
    return [] if text == "none" else text.split(separator)


def closures(text):
    """Holidays given only as dates; each gets a plain name."""
    return [[day, f"Closure {n}"] for n, day in enumerate(split_list(text), 1)]


def clean(action):
    return {k: v for k, v in action.items() if v is not None and v != "none"}


def whole(text):
    return int(text) if re.fullmatch(r"-?\d+", text) else float(text)


ACTIONS = []
QUESTIONS = []


def action(pattern):
    def keep(function):
        ACTIONS.append((re.compile(pattern), function))
        return function
    return keep


def question(pattern):
    def keep(function):
        QUESTIONS.append((re.compile(pattern), function))
        return function
    return keep


# ---- settings (session preamble)

@action(rf'the (?P<name>{SETTINGS}) is "(?P<value>[^"]*)"')
def _(name, value):
    return {"settings": [[name, value]]}


@action(r'the holidays are "(?P<days>[^"]*)"')
def _(days):
    return {"holidays": closures(days)}


# ---- values

@action(r'the (?P<second>second )?date "(?P<text>[^"]*)"')
def _(second, text):
    return [{"do": "read", "name": OTHER if second else DATE, "text": text}]


@action(r'the (?P<second>second )?interval "(?P<text>[^"]*)"(?P<plain> kept as written)?')
def _(second, text, plain):
    return [{"do": "interval", "name": SPAN2 if second else SPAN, "text": text,
             "plain": 1 if plain else 0}]


@action(r'the recurrence "(?P<rule>[^"]*)"(?: adjusted by "(?P<adjust>[^"]*)")?'
        r'(?: anchored at "(?P<anchor>[^"]*)")?(?: from "(?P<start>[^"]*)")?(?: to "(?P<end>[^"]*)")?'
        r'(?P<early> limited before adjustment)?')
def _(rule, adjust, anchor, start, end, early):
    return [clean({"do": "recurrence", "name": RULE, "rule": rule, "adjust": adjust,
                   "anchor": anchor, "from": start, "to": end, "early": 1 if early else None})]


# ---- actions on the working values

@action(r'I read the date "(?P<text>[^"]*)"')
def _(text):
    return [{"do": "read", "name": DATE, "text": text}]


@action(r'the date is made from (?P<seconds>-?\d+) epoch seconds')
def _(seconds):
    return [{"do": "from epoch", "name": DATE, "seconds": int(seconds)}]


@action(r'I (?P<how>add|subtract|find the date that reaches it by adding) "(?P<text>[^"]*)"')
def _(how, text):
    how = {"add": "add", "subtract": "subtract"}.get(how, "inverse")
    return [{"do": "interval", "name": SPAN, "text": text},
            {"do": "move", "name": DATE, "interval": SPAN, "how": how, "into": DATE}]


@action(r'I add the interval to the date')
def _():
    return [{"do": "move", "name": DATE, "interval": SPAN, "how": "add", "into": DATE}]


@action(r'I keep the (?P<mode>exact|semi|approx|business|bsemi|bapprox) difference to the second date as the interval')
def _(mode):
    return [{"do": "difference", "name": DATE, "other": OTHER, "mode": mode, "into": SPAN}]


@action(r'I convert the date to "(?P<zone>[^"]*)"')
def _(zone):
    return [{"do": "change zone", "name": DATE, "zone": zone}]


@action(r'I set the (?P<field>year|month|day|hour|minute|second|zone) to "(?P<value>[^"]*)"'
        r'(?: in (?P<kind>daylight|standard) time)?')
def _(field, value, kind):
    value = value if field == "zone" else whole(value)
    return [clean({"do": "update", "name": DATE, "field": field, "values": [value],
                   "daylight": {"daylight": "yes", "standard": "no"}.get(kind)})]


@action(r'I set the (?P<field>time|date|zone and date) to "(?P<value>[^"]*)"(?: in "(?P<zone>[^"]*)")?'
        r'(?: in (?P<kind>daylight|standard) time)?')
def _(field, value, zone, kind):
    values = ([zone] if zone else []) + [[int(x) for x in re.split(r"[- :]", value)]]
    return [clean({"do": "update", "name": DATE, "field": field, "values": values,
                   "daylight": {"daylight": "yes", "standard": "no"}.get(kind)})]


def clock(text):
    """"09:30" gives the leading fields; "*" leaves a field open."""
    return None if text is None else [None if x == "*" else int(x) for x in text.split(":")]


@action(r'I seek (?P<direction>forward|back) (?P<rule>strictly|inclusively|by time)'
        r'(?: to (?P<weekday>[A-Z][a-z]+))?(?: at "(?P<time>[^"]*)")?')
def _(direction, rule, weekday, time):
    return [clean({"do": "seek", "name": DATE, "direction": direction, "weekday": weekday,
                   "rule": {"strictly": "strict", "inclusively": "inclusive"}.get(rule, rule),
                   "time": clock(time)})]


@action(r'I step (?P<direction>forward|back) (?P<count>-?\d+) workdays?(?P<clock> checking the clock)?')
def _(direction, count, clock):
    return [{"do": "step workdays", "name": DATE, "direction": direction, "count": int(count),
             "clock": 1 if clock else 0}]


@action(r'I go to the nearest workday(?: preferring the (?P<prefer>earlier|later) side)?')
def _(prefer):
    return [clean({"do": "nearest workday", "name": DATE, "prefer": prefer})]


@action(r'I convert the interval to "(?P<kind>[^"]*)"')
def _(kind):
    return [{"do": "change interval kind", "name": SPAN, "kind": kind}]


@action(r'I change the (?P<part>rule|adjust|from|to|anchor) part of the recurrence to "(?P<value>[^"]*)"')
def _(part, value):
    return [{"do": "change recurrence", "name": RULE, "part": part, "value": value}]


@action(rf'I change the (?P<name>{SETTINGS}) setting to "(?P<value>[^"]*)"')
def _(name, value):
    return [{"do": "configure", "settings": [[name, value]]}]


@action(r'I define the holidays "(?P<days>[^"]*)"')
def _(days):
    return [{"do": "define", "holidays": closures(days)}]


# ---- questions about the calendar

CIVIL = r"-?\d+-\d+-\d+(?: \d+:\d+:\d+)?"


@question(rf'the weekday of (?P<date>{CIVIL})')
def _(date):
    return {"do": "weekday", "date": date}


@question(rf'the day of the year of (?P<date>{CIVIL})')
def _(date):
    return {"do": "ordinal", "date": date}


@question(r'day (?P<day>-?[\d.]+) of the year (?P<year>\d+)')
def _(day, year):
    return {"do": "ordinal date", "year": int(year), "day": whole(day)}


@question(rf'the day number of (?P<date>{CIVIL})')
def _(date):
    return {"do": "day number", "date": date}


@question(r'the date with day number (?P<number>-?\d+)')
def _(number):
    return {"do": "numbered day", "number": int(number)}


@question(r'(?P<weekday>[A-Z][a-z]+) number (?P<n>-?\d+) of (?P<year>\d+)(?:-(?P<month>\d\d))?')
def _(weekday, n, year, month):
    return {"do": "nth weekday", "weekday": weekday, "occurrence": int(n), "year": int(year),
            "month": int(month or 0)}


@question(r'the number of weeks in (?P<year>\d+)')
def _(year):
    return {"do": "weeks in year", "year": int(year)}


@question(rf'the week of (?P<date>{CIVIL})')
def _(date):
    return {"do": "week of", "date": date}


@question(r'the start of week (?P<week>-?\d+) of (?P<year>\d+)')
def _(week, year):
    return {"do": "week start", "year": int(year), "week": int(week)}


@question(r'the existence of (?P<date>-?\d+-\d+-\d+ \d+:\d+:\d+)')
def _(date):
    return {"do": "valid date", "date": date}


@question(r'the length of month (?P<year>\d+)-(?P<month>\d\d)')
def _(year, month):
    return {"do": "days in month", "year": int(year), "month": int(month)}


# ---- questions about values

@question(r'the (?P<second>second )?date(?: in (?P<kind>universal|local) time)?')
def _(second, kind):
    return {"do": "show", "name": OTHER if second else DATE, "as": kind or "own"}


@question(r'the date with its zone')
def _():
    return {"do": "describe", "name": DATE}


@question(r'the date compared with the second date')
def _():
    return {"do": "compare", "name": DATE, "other": OTHER}


@question(r'the epoch second of the date')
def _():
    return {"do": "epoch seconds", "name": DATE}


@question(r'the (?P<mode>exact|semi|approx|business|bsemi|bapprox) difference from the date to the second date'
          r'(?P<how> reversed| inverted)?')
def _(mode, how):
    return {"do": "difference", "name": DATE, "other": OTHER, "mode": mode,
            "how": {" reversed": "subtract", " inverted": "inverse"}.get(how, "add")}


@question(r'the interval')
def _():
    return {"do": "show interval", "name": SPAN}


@question(r'the kind of the interval')
def _():
    return {"do": "interval kind", "name": SPAN}


@question(r'the (?P<what>sum|remainder) of the interval and the second interval')
def _(what):
    return {"do": "combine intervals", "name": SPAN, "other": SPAN2,
            "how": "add" if what == "sum" else "subtract"}


@question(r'the interval compared with the second interval')
def _():
    return {"do": "compare intervals", "name": SPAN, "other": SPAN2}


@question(r'the interval written as "(?P<pattern>[^"]*)"')
def _(pattern):
    return {"do": "render interval", "name": SPAN, "pattern": pattern}


# ---- questions about zones

def kind_flag(kind):
    return {"daylight": "yes", "standard": "no"}.get(kind)


@question(r'the zone named by "(?P<hints>[^"]*)"')
def _(hints):
    return {"do": "zone name", "hints": hints.split(", ")}


@question(r'"(?P<at>[^"]*)" in "(?P<source>[^"]*)" seen in "(?P<target>[^"]*)"'
          r'(?: counted as (?P<kind>daylight|standard) time)?')
def _(at, source, target, kind):
    return clean({"do": "convert", "at": at, "from": source, "to": target, "daylight": kind_flag(kind)})


@question(r'the rule in "(?P<zone>[^"]*)" at (?P<clock>wall|universal) time "(?P<at>[^"]*)"'
          r'(?: counted as (?P<kind>daylight|standard) time)?')
def _(zone, clock, at, kind):
    return clean({"do": "period", "zone": zone, "at": at, "clock": clock, "daylight": kind_flag(kind)})


@question(r'the list of changes in "(?P<zone>[^"]*)" during (?P<year>\d+)')
def _(zone, year):
    return {"do": "changes", "zone": zone, "year": int(year)}


# ---- questions about working days, holidays and events

@question(r'the date as a workday(?P<clock> with its clock)?')
def _(clock):
    return {"do": "working", "name": DATE, "clock": 1 if clock else 0}


@question(r'the list of holiday names on the date')
def _():
    return {"do": "holiday names", "name": DATE}


@question(r'the list of holidays in (?P<year>\d+)')
def _(year):
    return {"do": "holidays of", "year": int(year)}


SCOPE = {"at that instant": "instant", "during that day": "day", "up to the second date": "span"}


@question(r'the list of (?P<what>events|event changes) '
          r'(?P<scope>at that instant|during that day|up to the second date)')
def _(what, scope):
    return clean({"do": what, "name": DATE, "scope": SCOPE[scope],
                  "other": OTHER if SCOPE[scope] == "span" else None})


# ---- questions about recurrences

@question(r'the list of occurrences(?: from "(?P<start>[^"]*)")?(?: to "(?P<end>[^"]*)")?'
          r'(?P<early> limited before adjustment)?')
def _(start, end, early):
    return clean({"do": "occurrences", "name": RULE, "from": start, "to": end,
                  "early": 1 if early else None})


@question(r'occurrence (?P<number>-?\d+)')
def _(number):
    return {"do": "occurrence", "name": RULE, "number": int(number)}


@question(r'the (?P<way>following|preceding) occurrence')
def _(way):
    return {"do": way, "name": RULE}


def build(table, text):
    found = [(m, f) for pattern, f in table if (m := pattern.fullmatch(text))]
    if len(found) != 1:
        raise LookupError(f"{len(found)} meanings for: {text}")
    match, function = found[0]
    return function(**match.groupdict())


def shown(value):
    """Answers are compared as text: "absent" for no answer, "none" for an empty list."""
    if value is None:
        return "absent"
    if isinstance(value, list):
        return "; ".join(map(shown, value)) or "none"
    if isinstance(value, float) and value == int(value):
        value = int(value)
    return str(value)


class Session:
    """One scenario: the preamble, the actions so far, and which refusals were expected."""

    def __init__(self):
        self.message = {"op": "edge.session", "settings": [], "holidays": [], "events": [],
                        "actions": []}
        self.replies = []
        self.expected_refusals = set()

    def perform(self, text):
        built = build(ACTIONS, text)
        if isinstance(built, dict):
            for part, rows in built.items():
                self.message[part] += rows
        else:
            self.message["actions"] += built

    def ask(self, subject):
        if subject not in ("the request", "the result"):
            self.message["actions"].append(build(QUESTIONS, subject))
        return len(self.message["actions"]) - 1

    def finish(self, run):
        if len(self.replies) != len(self.message["actions"]):
            self.replies = run(self.message)
        return self.replies
