# gaps-current

178 portable and 12 Perl scenarios, all pass (Date::Manip 7.00, run on
trillian). They cover paths of the current engine that the other families leave
unexercised. All calls go through public entry points. Expected values were
observed first and then written as literals.

## Operations

One operation, `script.run`: a list of actions on named values, run in one
process. Each assertion step replays the whole list, so no state crosses
processes. `adapters/perl/ops/gaps-current.pl` maps the neutral action names to
public calls.

## Features

| File | Topic |
|---|---|
| recurrence-ranges | dates inside ranges, skipped local times, modifiers |
| recurrence-failures | attempt limit, unreadable bounds |
| parsing-texts, parsing-formats | date text and pattern forms at the edges |
| date-arithmetic | inverse duration addition, month-end differences |
| values | duration fields, split and join, zone conversion |
| zone-rules | rules used after the last listed year, zone lookup |
| events | event listings from definitions |
| one-call | one-call functions with unusual input |
| perl_features/native | warnings, exceptions, code reference argument |

## Suspected defects (observed behaviour is frozen)

- A pattern with the ISO week year, week and a weekday (`%G %W %a`, `%w`)
  accepts only the first day of the week; other valid days give "Day of week
  invalid" (GAP-FMT-005, 006).
- `%s %Z` and `%o %Z` with a zone name give "Invalid zone" (GAP-FMT-013).
- The year digit of `-9-W02-3` is not read; the current year is used
  (GAP-PAR-049).
- A pattern accepts 02:30 on the day when the zone skips that hour
  (GAP-FMT-014).
- "next week Sunday" fails when weeks start on Sunday (GAP-PAR, "next week").
- A listing of fixed dates is empty after the modifiers change (GAP-REC-017).
- `following` returns a date outside the stored range when the range holds no
  date (GAP-REC-012).
- Reading universal time after a rejected year-1 or year-9999 parse raises
  instead of reporting an error (GAP-PL-007).
- A monthly range counted from both ends with a weekday filter gives Perl
  "uninitialized value" warnings (GAP-PL-009).
- A replace with a numeric zone offset raises on a missing method (GAP-PL-008).
- The event definitions `Mar` and `Feb;Mar` (month with no year) are refused
  (GAP-PL-006 shows `Mar`).

## Inputs that hang (not in the suite)

| Input | Condition |
|---|---|
| recurrence `0:0:0:0:0:0:0` (all-zero interval), base and range given | any zone |
| recurrence `0:1*0:10--22:2:30:0`, base 2041-03-10, range 2041-01-01 to 2041-02-20 or 2041-03-20 | local zone America/New_York |

Read from the source: the slow listing loop in `Recur.pm` (`_locate_n`) does
`next` on an undefined date without moving its index. That explains the second
input. The first was not traced.

## Not reached

Read from the source; "dead" means that no public input can select the path.

| Module | What remains |
|---|---|
| Base | private helpers used only by the zone-data generator (`_calc_date_time_strings`, date without time in `_calc_date_ymwd`); non-Unix system names; private `_method`, `_section` reads; language tables that lack an element; a rule flag `dom` that no zone uses; "already loaded" early returns |
| DM6 | the branch that sets the mode of a duration parsed without a mode: parsing always records one |
| Date | checks for G, W, L, U given twice (an earlier year or month check fires first); the year-digit branch of the week-date default (the digit is never passed); errors of universal or local conversion (dates near the year limits are refused at parse); invalid offset in replace (raises first); second daylight retry after a skipped time; `BEGIN` blocks |
| Recur | error returns of rule values already checked when the frequency is set; empty-interval counts in unmodified searches (an interval date is always an object); the base taken from a stored start; an interval list of length zero |
| Delta | conversion to `estimated` from a less exact type (no type is less exact) |
| TZ | non-Unix method lists; taint mode (needs `perl -T`); the offset method on a month boundary (depends on today's date); registry errors; "impossible" three-period case |
| TZ_Base | private clock reads and private two-digit year paths; an open that fails after the readability test |

Not settled (no input found, not shown to be impossible): `Date.pm` 580-581
(zone name with epoch seconds in a pattern), 1091 (zone named in the "unable to
determine" error), 1940 (truncated-date fallthrough); `Recur.pm` 2205 (empty
interval in the end search of a range counted from both ends); several
single-sided branches in every module.

From this reading, 99 % statement is out of reach for Recur, TZ, Base and
TZ_Base. For Date it is very unlikely.

## Coverage

Measured 2026-12-24 on trillian: this family's run combined, line by line, with
the first-round database of the whole suite. Statement / branch, percent.

| Module | Before | After |
|---|---|---|
| Base | 96.6 / 92.4 | 97.4 / 93.8 |
| DM6 | 98.7 / 94.0 | 98.7 / 95.7 |
| Date | 97.8 / 93.2 | 98.6 / 95.4 |
| Delta | 99.1 / 97.4 | 99.3 / 97.8 |
| Obj | 100.0 / 100.0 | 100.0 / 100.0 |
| Recur | 96.8 / 89.4 | 98.7 / 93.5 |
| TZ | 97.8 / 94.5 | 98.3 / 95.4 |
| TZ_Base | 92.7 / 88.2 | 92.7 / 88.2 |

The "before" figures differ by up to 1.2 points from the `cover` summary,
because lines marked uncoverable count as covered here.
