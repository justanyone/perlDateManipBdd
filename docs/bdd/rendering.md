# rendering

177 portable and 13 Perl scenarios, all pass (Date::Manip 7.00, run on trillian).

## Methods exercised
| Function | Where |
|---|---|
| `Date::printf` | native, extended-posix, week-numbering, zone, language, edges |
| DM6 and DM5 `UnixDate` | rendering features, compatibility, legacy-week-edges |
| `Delta::printf` | duration-rendering |
| DM6 and DM5 `Delta_Format` | duration-function-rendering |
| `Obj::config` (rendering settings), `Obj::new_date` | all rendering features |

`Date_DaySuffix` is in the day-ordinal family, not here.

## CHANGES
No draft literal changed. Steps were reworded into regular phrasings. The legacy
basic baseline leaves out `%N`, as the draft does.

## Observed surprises
- `printf` loses a trailing "0": the pattern "0" gives "", "%Y0" gives "2040".
- A directive already rendered keeps its cached text after `use_posix_printf`
  changes on the same value.
- POSIX `%g` gives "0g" for years below 1000; `%y` gives " 1" for year 1.
- DM5 `Delta_Format` reads "exact" as the decimals argument (its signature is
  `[approx,] decimals, formats`).

## Caution for feature writers
pytest-bdd keeps only the last of two scenarios with the same name in one file.
No error is shown. Two sets of duration-function scenarios were lost this way;
the names now include the profile.

## Not covered
Debug trace paths.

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
