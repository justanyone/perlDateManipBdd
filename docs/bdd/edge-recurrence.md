# edge-recurrence

Repeated events: selections, adjustments, bounds, lookup and clock changes.

Features: `bdd/features/edge-recurrence/` (489 cases, all portable; 5 files).
Steps `bdd/steps/edge_recurrence.py` (shared sentences in `bdd/steps/edge_cz_common.py` and
`bdd/support/edge_cz.py`), adapter `adapters/perl/ops/edge-recurrence.pl` (shared code in
`adapters/perl/ops/edge-cz-lib.pl`). Each scenario is one session; each action in it
has a 20 s limit, and an action over the limit is a refusal.

Run: `BDD_JOBS=8 bdd/remote.sh HOST SLOT test_edge_recurrence.py -q`.

No file in `bdd/perl_features/`: every case has a language-neutral meaning. Perl
carriers (list and scalar returns, warnings, error texts) are in the older families.

## Public API map

`Recur::frequency`, `modifiers`, `start`, `end`, `basedate`, `dates` (with temporary
bounds and the unmodified flag), `nth`, `next`, `prev`; settings `FirstDay`,
`TomorrowFirst`, `RecurRange`, `MaxRecurAttempts`, holidays.

## Partitions

A case id names a row of a feature file. "Script" is a scenario without rows.

| Partition | Covered by |
| --- | --- |
| Days 29 to 31 and -29 to -31, first and last | REC-SEL-001..018 |
| Fifth weekday from either end, in and out of February | REC-SEL-019..030 |
| Day 366, -366, 365 and February 29, over a century | REC-SEL-031..043 |
| 53rd weekday and week 53 from either end | REC-SEL-044..054 |
| Anchor inside a week x first weekday | REC-SEL-055..093 |
| Plain steps from a month end, before and after the anchor | REC-SEL-094..108 |
| Hours, minutes, seconds over month and year ends | REC-SEL-109..118 |
| Fixed years, lists and ranges of years | REC-SEL-119..134 |
| Bounds on, just before and just after an event | REC-SEL-135..141 |
| Anchor before, inside and after the bounds | REC-SEL-142..153 |
| Supported ends | REC-SEL-154..159 |
| Adjustment order, filters in the middle | REC-ADJ-001..030 |
| Adjustment x holidays x tie preference | REC-ADJ-031..066 |
| Adjustment x bounds, after and before adjustment | REC-ADJ-067..126 |
| Two events on one day, time of day, leap day | REC-ADJ-127..148 |
| Lookup by number, absent positions | REC-POS-001..019 |
| Next and previous, change of direction, state between calls | REC-POS-020..058, 2 scripts |
| Recurrence x clock change x plain, selected and adjusted | REC-DST-001..040 |
| Grammar limits, reversed ranges, duplicates in lists | REC-LIM-001..042 |
| No event ever, attempt limit | REC-LIM-043..058, 068..073 |
| Empty bounds, zero step | REC-LIM-059..067 |
| Change of rule, adjustment, bounds, anchor, settings | 7 scripts in `rules-limits-and-changes.feature` |

## Independent check

A second implementation in Python that lists every position of every step and filters
it, for all features except these observed rows: REC-DST-032..040, REC-LIM-032..075 and
the scripts. In the bounds check before adjustment the independent reading is "the
selected day lies in the bounds".

## Disagreements (tag `@suspected-bug`)

- REC-SEL-094..099, REC-POS-018, 019, REC-DST-024: monthly from January 31 gives the last
  day of short months after the anchor, and leaves them out (or, with weeks and days
  added, lands a day later) before it. The same holds for February 29 and for a
  skipped hour. The list changes with the anchor.
- REC-ADJ-106..126: with bounds that count before adjustment, the library compares the
  date of the step (the first of the month for a month step anchored there), not the
  selected day. The manual says the dates before modification.
- REC-SEL-154, 155: a list close to year 9999 dies. REC-SEL-156, 157: a list at the start
  of year 1 reports the attempt limit although events exist.
- REC-DST-016: Apia skipped 2011-12-30. A daily noon event is listed twice on 12-31.
- REC-LIM-068..071: `next` on a selection that never has an event dies.
- REC-LIM-031: "every 32nd day" is accepted; the manual allows 1 to 31.
- Three scripts: events that were listed once are kept after the holidays, the first
  weekday or the tie preference change.

Differences inside the manual, not tagged: temporary bounds replace the stored ones, while
one paragraph says that they only narrow them; weekday numbers in adjustments run from
Monday 1, while one paragraph says Sunday 1. A position named twice gives two events
(REC-LIM-033, 034, 039, 041). `next` goes on past the upper bound (REC-POS-020..043).

## Inputs without an answer (tag `@hang`)

- REC-LIM-072, 073: `prev` on February 30, with 1 and 3 attempts.
- REC-LIM-074, 075: `0:1*0:10--22:2:30:0` over a skipped hour in New York.
- REC-LIM-066, 067: `0:0:0:0:0:0:0` with the default range "year" or "all". This is one
  event per second, so the list is finite but very long. With close bounds it answers
  (REC-LIM-063, 064).

## Not covered

- Written rules in other languages; the old functional call (`recurrence.md`).
- Adjustment lists longer than three.
