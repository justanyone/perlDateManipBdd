# Zones: business days, holidays, events and conversion

Scenarios run and passed: 142 portable, 13 Perl-only.

## Running

`bdd/remote.sh trillian zones test_zones_business.py test_perl_zones_business.py -q` (never on jeltz). The scenarios run
against Date::Manip 7.00 in `local/` with its bundled tzdata2026c.

## Public method map

| Method | Exercised by |
| --- | --- |
| `Date.is_business_day`, DM5/DM6 `Date_IsWorkDay` | business-days |
| `Date.next_business_day`, `prev_business_day`, `nearest_business_day`, DM5/DM6 `Date_NextWorkDay`, `Date_PrevWorkDay`, `Date_NearestWorkDay` | business-days |
| `Date.holiday`, DM5/DM6 `Date_IsHoliday` | holiday-definitions |
| `Date.list_holidays` | holiday-lists |
| `Date.list_events`, DM5/DM6 `Events_List` | events |
| DM5/DM6 `Date_ConvTZ`, `Date.convert`, `TZ.convert`, `convert_from_local`, `convert_from_gmt`, `convert_to_local`, `convert_to_gmt` | conversions |
| DM5/DM6 `Date_TimeZone`, `TZ.curr_zone` | conversions (configured zone) |
| DM5 `EraseHolidays` | business-days |

The holiday-list probe cases (`docs/research/holiday-list-family/cases.json`)
are in `holiday-lists.feature`.

## CHANGES

- The draft prose calendar is now `Background` tables, one calendar for the
  current interface and one for the legacy interface.
- "Keep invalid date state" asserts only that an error is stored; the text
  "[parse] Invalid date string" moved to the Perl feature.

## Observed behaviour that looks wrong (frozen as observed)

- `list_holidays(2040.5)` returns the date "2040.5123100:00:00"; a text year
  returns one empty date with empty labels; years 1, negative and 10000 give an
  empty list with many uninitialized-value warnings.
- A partial-date holiday (Feb 29) warns in common years.
- `list_events('soon')` is read as 0 (the whole day).
- A definition such as "2040-03-14 at 14:00 ; 1:30:00" is rejected with a
  message about years.
- Legacy `Date_ConvTZ` returns its input unchanged for zone names such as
  America/New_York.
- The legacy work day excludes 17:00:00; the current one includes it.
- A legacy "13:00 ; 2 hours" event is active from midnight (13 hours).
- Legacy next/previous/nearest die with "bad date ''" for invalid input; the
  current ones return empty text.
- `Date_TimeZone` gives "etc/utc" (current) and "UTC" (legacy).

## Not covered

- DM5 `Date_TimeZone` host probes: VMS variables, `/etc/TIMEZONE`,
  `/etc/timezone`, `date` output and `$main::TZ` depend on the host machine
  (a `$main::TZ` scenario was tried and dropped because the answer came from
  the host).
- `Date::Manip::TZ_Base` config-file and two-digit-year paths belong to the
  configuration families.

## Coverage

Devel::Cover over all five timezone and business-day families together (the
figures are not separable per family: the families share the same modules).

| File (subs counted) | Statement | Branch |
| --- | --- | --- |
| TZ.pm (all) | 946/967 97.8% | 517/548 94.3% |
| TZ_Base.pm (all) | 163/191 85.3% | 76/110 69.1% |
| Date.pm (conversion, business-day, holiday, event subs) | 529/534 99.1% | 186/198 93.9% |
| DM6.pm (business-day, holiday, event, conversion subs) | 109/109 100% | 51/54 94.4% |
| DM5.pm (the same subs and their helpers) | 383/431 88.9% | 244/296 82.4% |

Generated data modules, counted apart: 283 `TZ/*.pm` files loaded, 2547/2547
statements; 20 `Offset/*.pm` files loaded, 180/180 statements; they have no
branches. 366 entries exist under `TZ/`, so not every zone module is loaded.

The targets (99% statement, 95% branch) are met for DM6 statements and Date.pm
statements only. What is left is mostly platform code (Windows, VMS, taint
mode), host probes (`date`, `/etc/timezone`), "Impossible error" guards and the
configuration-file code in `TZ_Base.pm`.

