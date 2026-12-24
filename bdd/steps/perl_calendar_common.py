"""Perl-only helpers: one native call in scalar and list context."""
import re

from support import adapter

PROFILES = {"base": "service", "dm6": "current", "dm5": "legacy",
            "calendar service": "service", "current functional": "current",
            "legacy functional": "legacy"}
METHODS = {
    "calendar.days-in-month": ("days_in_month", "Date_DaysInMonth"),
    "calendar.days-in-year": ("days_in_year", "Date_DaysInYear"),
    "calendar.validate-date": ("check", None),
    "calendar.validate-time": ("check_time", None),
}


def request(profile, function, args, **extra):
    item = {"op": "native.call", "profile": PROFILES.get(profile, profile),
            "function": function, "args": args}
    item.update({k: v for k, v in extra.items() if v is not None})
    return item


def run(requests):
    results = adapter.run("perl-calendar", requests)
    assert all(r["completed"] for r in results), results
    return [r["value"] for r in results]


def native(profile, function, args, **extra):
    return run([request(profile, function, args, **extra)])[0]


def method(profile, operation):
    return METHODS[operation][0 if PROFILES.get(profile, profile) == "service" else 1]


def bare(message):
    """First line of a diagnostic, without the source location."""
    return re.sub(r" at (?:\(eval \d+\)|\S+) line \d+.*", "", message.split("\n")[0])


def located(message):
    """Diagnostic with a library location kept relative and any other removed."""
    line = message.split("\n")[0]
    if "Date/Manip/" in line and "probe" not in line:
        return re.sub(r" at \S*?(Date/Manip/\S+) line (\d+).*", r" at \1 line \2.", line)
    return bare(line)
