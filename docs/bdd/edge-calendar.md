# edge-calendar

Calendar validity, day and week numbers, weekday search and field replacement.

Features: `bdd/features/edge-calendar/` (953 cases, all portable; 6 files).
Steps `bdd/steps/edge_calendar.py` (shared sentences in `bdd/steps/edge_cz_common.py` and
`bdd/support/edge_cz.py`), adapter `adapters/perl/ops/edge-calendar.pl` (shared code in
`adapters/perl/ops/edge-cz-lib.pl`). Each scenario is one session; each action in it
has a 20 s limit, and an action over the limit is a refusal.

Run: `BDD_JOBS=8 bdd/remote.sh HOST SLOT test_edge_calendar.py -q`.

No file in `bdd/perl_features/`: every case has a language-neutral meaning. Perl
carriers (list and scalar returns, warnings, error texts) are in the older families.

## Public API map

`Base::day_of_week`, `day_of_year` (both directions), `days_since_1BC` (both
directions), `days_in_month`, `nth_day_of_week`, `weeks_in_year`,
`week_of_year` (both directions), `check`; `Date::parse`, `set`, `next`, `prev`,
`value`; settings `FirstDay`, `Week1ofYear`.

## Partitions

A case id names a row of a feature file. "Script" is a scenario without rows.

| Partition | Covered by |
| --- | --- |
| Every month length; day after the last day | CAL-END-030..122 |
| 4, 100 and 400 year rules | CAL-END-001..029, CAL-POS-001..079 |
| Hour 24, minute 60, second 60, day 0, month 0 and 13 in text | CAL-END-123..145 |
| First and last supported year | CAL-POS-001..105, CAL-SEEK; ends with zones in edge-zones |
| Year zero and negative years | Not as date text: the grammar has no form for them. Day numbers that lead there: CAL-POS-106, 107 |
| Day of the year, both ways, days 1, 60, 365, 366 | CAL-POS-110..159 |
| Day of the year 0, negative, 367 | CAL-POS-160..164 |
| Fractional day of the year | CAL-POS-165..175 |
| Day count, both ways, at ends and leap days | CAL-POS-001..109 |
| Fifth, 52nd and 53rd weekday, absent ones, counts from the end | CAL-NTH-001..192 |
| ISO weeks at the ends of years of every kind | CAL-WEEK-001..078 |
| Week-one rule x first weekday x year boundary | CAL-WEEK-079..210 at centuries and leap years; 2001 to 2014 in full in `week-rules*` |
| Strict and inclusive weekday search, both directions, over year, leap day, century | CAL-SEEK-001..072 |
| Search with a clock time on the present day | CAL-SEEK-073..102 |
| Clock patterns over midnight and year ends | CAL-SEEK-103..170 |
| Field replacement at, below and above each limit | CAL-SET-001..043 |
| Field replacement on days of a clock change | CAL-SET-044..056 |
| State after a failed change, then recovery | 4 scripts in `field-updates.feature` |
| Leap seconds | Second 60 is refused in text (CAL-END-131..145) and taken by field replacement (CAL-SET-010) |

## Independent check

Python `datetime`, `date.isocalendar` and `calendar` gave every expected value except
for searches and the non-ISO week rules, which were computed by walking day by day. The
answers were frozen after the comparison.

## Disagreements (tag `@suspected-bug`)

- CAL-POS-154..159: day 366 of a common year is "month 13, day 1". CAL-POS-160..164:
  day 0, -1, 367 and -365 give dates that do not exist. The list call does not report
  an error.
- CAL-POS-106..109: day numbers 0, -1 and from 3652060 give years 0 and 10000. The
  supported range is 0001-01-02 to 9999-12-30, so this is a missing refusal only.
- CAL-END-146: `2039-W53-1` is read as 2040-01-02 although 2039 has 52 weeks.
  CAL-WEEK-078: week 53 of 2040 starts on 2040-12-31, which is week 1 of 2041.
- CAL-SET-001..016, 040 and two scripts: replacing one field accepts values that make
  no date (2040-02-31, hour 24, hour -1, minute 60, February 29 of a common year). The
  date then prints that text, while its universal time rolls over. Also recorded in
  `date-set.md`.

## Not covered

- Weekday search with every combination of missing clock fields: a sample of patterns.
- Searches that would pass the last supported year.
