# date-set

169 portable and 137 Perl scenarios, all pass (Date::Manip 7.00, run on trillian).

## Methods exercised
| Function | Where |
|---|---|
| `Date::set` (date, time, zdate, zone, y, m, d, h, mn, s) | all date-set features |
| DM6 and DM5 `Date_SetDateField` | individual-fields, edge-cases |
| `Date::value`, `Obj::err` | readings after each set |

## CHANGES
No draft value changed. The 108 draft cases became Scenario Outlines with added
columns for the observed stored, local and reading values.

## Observed surprises
- `set` with a zone offset or an unknown zone name dies (missing method
  `__zone`); a scalar where a list is expected also dies.
- An undefined date is accepted (status 0); the next reading raises.
- A time argument of 0 is silently ignored (status 0).
- The single-field setters accept month 0 and 13, day 0, 31, 32 and -1,
  negative minutes and seconds, and text.
- With the daylight flag omitted, a field or time change keeps the old
  daylight side.

## Not covered
The unknown-zone error return of `set` (the call dies first).

## Coverage
Measured 2026-12-24 on trillian. The adapter requests of the six families
(rendering, value-serialization, replace-time, date-set, date-comparison,
object-lifecycle; 986 scenarios together) were recorded and replayed under
Devel::Cover, one process per family batch, then merged. The figures cover the
functions of this area only, for all six families together. They are not split
by family.

| Module (area functions) | Statement | Branch |
|---|---|---|
| Obj (whole module) | 149/149 100.0% | 56/56 100.0% |
| Base: cmp, split, join and their field checks | 199/204 97.5% | 138/142 97.2% |
| Date: value, cmp, set, printf, input, is_date | 356/364 97.8% | 155/164 94.5% |
| Delta: value, input, printf, cmp | 198/198 100.0% | 83/86 96.5% |
| DM6 one-call functions | 93/93 100.0% | 32/32 100.0% |
| DM5 one-call functions | 264/268 98.5% | 88/102 86.3% |
| Total | 1259/1276 98.7% | 552/582 94.8% |

The branch total is 0.2 points below the 95% target. Read from the source, the
remaining branches are mostly of these kinds: debug trace and
not-yet-initialized guards in DM5; `set` default flags that the object reset
clears before they are read (date and zdate); `%u` with weekday 0; DM5 week 0
for `%J`; conversion failures at the year limits, which raise before the error
branch; and the unknown-zone error, which raises first.
