# edge-business

Workdays, working time, holidays and events.

Features: `bdd/features/edge-business/` (653 cases, all portable; 5 files).
Steps `bdd/steps/edge_business.py` (shared sentences in `bdd/steps/edge_cz_common.py` and
`bdd/support/edge_cz.py`), adapter `adapters/perl/ops/edge-business.pl` (shared code in
`adapters/perl/ops/edge-cz-lib.pl`). Each scenario is one session; each action in it
has a 20 s limit, and an action over the limit is a refusal.

Run: `BDD_JOBS=8 bdd/remote.sh HOST SLOT test_edge_business.py -q`.

No file in `bdd/perl_features/`: every case has a language-neutral meaning. Perl
carriers (list and scalar returns, warnings, error texts) are in the older families.

## Public API map

`Date::is_business_day`, `next_business_day`, `prev_business_day`,
`nearest_business_day`, `calc` in the modes business, bsemi and bapprox, `holiday`,
`list_holidays`, `list_events`; settings `WorkWeekBeg`, `WorkWeekEnd`, `WorkDayBeg`,
`WorkDayEnd`, `WorkDay24Hr`, `TomorrowFirst`, `EraseHolidays`, `EraseEvents`; the holiday
and event sections of a config file.

## Partitions

A case id names a row of a feature file. "Script" is a scenario without rows.

| Partition | Covered by |
| --- | --- |
| Closed start x count 0, 1, 4 x direction x clock checked or not | BUS-STP-001..096 |
| Opening and closing instants, one second beside them | BUS-STP-133..142 and the steps above |
| Long closure over weekends and the year end; nearest-day tie | BUS-STP-097..132 |
| Working time sums over closures, whole and partial days | BUS-SUM-001..138 |
| Work weeks of 2 to 7 days, short and odd hours | BUS-SUM-139..202, BUS-DIF-075..086 |
| Full-day work | BUS-SUM-203..226, BUS-DIF-087..090 |
| Working time x clock change | BUS-SUM-227..246 |
| Subtract mode 2 in working time | BUS-SUM-247..276 |
| Holiday x working hours x zero offset | Rows with `0 business days` and 0 workdays in BUS-SUM and BUS-STP |
| Business, bsemi, bapprox differences, both directions, added back | BUS-DIF-001..074 |
| Holidays that move, chains, order of definition, previous year | BUS-HOL-001..025, 035..041 |
| Easter holidays at the earliest and latest Easter | BUS-HOL-011..018 |
| Holidays some years lack | BUS-HOL-026..034 |
| Several names on one day | BUS-HOL-042..046 |
| Weekend that is not at the end of the week | BUS-HOL-047..070, by a weekly holiday: the settings only allow a first day before the last one |
| Events: every definition form, overlaps, both ends, year end, leap day | BUS-EVT-001..051 |
| Shared context x change x failure | 7 scripts in `holiday-rules.feature`, 4 in `events.feature` |
| No workday at all | BUS-HOL-078..083 |
| Lunch breaks, night shifts, hours per weekday | Not supported by the library |

## Independent check

A second implementation in Python that walks along an axis of working seconds, day by
day; Easter by the Gregorian computus; events by comparing intervals. Closing time of one
day and opening time of the next are one point of working time. Where the library may
give either form, the check accepts both and the row holds the observed one
(BUS-DIF-024..074, BUS-SUM-247..268). BUS-HOL-026..034 and 042..046 were checked by eye.

## Disagreements (tag `@suspected-bug`)

- Two scripts in `events.feature`: listing events changes the clock of the session.
  "now" becomes January 1, 00:00 of the year listed, and texts without a year take that
  year. The routine sets `ForceDate` and does not restore it.
- BUS-EVT-029, 040, 049, 050: a repeated event of 30 hours is only found when the range
  asked for includes its first instant. On its second day it is not running.
- BUS-EVT-024..028, 039, 048, 051: an event `2040-06-01 10:00:00 ; 2:00:00` is dropped in
  silence. The second part is taken as a clock time, not as a length. The forms `2 hours`
  and `+1:00:00` work, so this can be read as a rule of the notation.
- Script "Holidays defined after the holidays were first used": the new holiday is
  accepted and has no effect. After erasing the holidays it works.

## Inputs without an answer (tag `@hang`)

BUS-HOL-078..083: when every day is a holiday, adding a workday, stepping one workday
and looking for the nearest workday do not return in 20 s.

## Not covered

- Holidays and events in two contexts at once (`object-lifecycle.md`).
- Holiday names in other languages.
