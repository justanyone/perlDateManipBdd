# calendar (calendar, calendar-positions, calendar-validation, edges)

154 scenarios (`bdd/test_calendar.py`), Date::Manip 7.00, all pass on 2026-12-24.

## Methods exercised
Base: `leapyear`, `days_in_year`, `days_in_month` (scalar, list), `day_of_week`, `day_of_year`
(forward, inverse), `days_since_1BC` (both directions), `nth_day_of_week`, `check`, `check_time`,
`week1_day1`, `weeks_in_year`.
DM6 and DM5: `Date_DayOfWeek`, `Date_DayOfYear`, `Date_NthDayOfYear`, `Date_DaysSince1BC`,
`Date_DaysInYear`.

Also `week1_day1` and `weeks_in_year` under `Week1ofYear` / `FirstDay` settings and repeated
(cached) calls (`calendar-settings.feature`).

## CHANGES
No draft literal changed. `@draft` tags removed. Edge cases added in `calendar-edges.feature`.

## Observed surprises
- `Date_DaysSince1BC` in the legacy profile counts a year 0000: 0001-01-01 is 367 (current: 1).
- `week1_day1(2)` is 0001-12-31.

## Not covered here
`week_of_year` / `Date_WeekOfYear` belong to the week-count families.

## Coverage (2026-12-24, all calendar families together)
Statement and branch figures for the calendar functions only: `Base` calendar methods,
the DM5/DM6 calendar, ordinal, epoch and previous/next functions, and `Date::next`, `prev`,
`secs_since_1970_GMT`. Statements 531/531 (100%), branches 335/350 (95.7%).
Condition coverage must be on, or Devel::Cover reports most branches as never run.
The `day-ordinal` portable module was left out of the measured run (its DM5/DM6
function is covered by the other modules).
Uncovered branches, all in DM5: the `Debug =~ /trace/` print of each function (debug output,
not public behaviour); `Date_GetPrev`/`Date_GetNext` before `Date_Init` (public, not yet
exercised); one `Date_GetNext` inclusion-mode-2 adjustment (line 2977).
Whole-file percentages for Base, DM5, DM6 and Date are low because other families own the rest.
