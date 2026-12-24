# object-lifecycle

58 portable and 5 Perl scenarios, all pass (Date::Manip 7.00, run on trillian).

## Methods exercised
| Function | Where |
|---|---|
| `Obj::new`, `new_config`, `new_date`, `new_delta`, `new_recur` | creation-and-context, services |
| `Obj::base`, `tz` | services, creation-and-context |
| `Obj::config`, `get_config` | creation-and-context, services, kinds-and-metadata |
| `Obj::err`, `is_date`, `is_delta`, `is_recur`, `version` | value-state-and-errors, kinds-and-metadata |
| `Date::is_date`, Recur getters and setters | value-state-and-errors, kinds-and-metadata |

Perl-only method availability is in `bdd/perl_features/object-lifecycle`.

## CHANGES
No draft value changed. Drafts were reworded into an action-step form, and OBJ
cases were split by kind. A date's stored text shows in library form
("2040022916:05:09"), not the draft's "YYYY-MM-DD HH:MM:SS" presentation. The
CFG cases that the OBJ drafts extend are not repeated here; they are in
`bdd/features/configuration/object-lifecycle.feature`. OBJ-021 to OBJ-026 are
new.

## Observed surprises
- A zone service built from another one without new settings keeps sharing its
  calendar settings: changing the copy changes the source. A calendar service
  copy is independent.
- `get_config` gives the number 0 for "printable" but text for "dateformat".
- A service given an extra constructor argument only warns
  ("[new] invalid arguments").

## Not covered
Recur occurrence methods (recurrence family).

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
