# arithmetic

Features: `bdd/features/arithmetic/` (portable, 671 tests) and
`bdd/perl_features/arithmetic/` (Perl error texts, warnings, contexts, 91 tests).
All pass against Date::Manip 7.00; no skips.

Run: `bdd/remote.sh HOST SLOT test_arithmetic.py test_perl_arithmetic.py`.

## Public API map

| Public call | Where exercised |
| --- | --- |
| `Date::Manip::Date::calc` (date-date, date-delta; every mode, subtract 0/1/2) | calculation-modes, dst-business-edges |
| `Date::Manip::Delta::calc` (delta-delta, delta-date, invalid operands) | arithmetic-and-delta, interval-changes |
| `Delta::parse`, `value`, `input`, `type`, `set`, `convert`, `cmp`, `printf`, `config`, `new_delta` | arithmetic-and-delta, delta-grammar-and-format-matrix, interval-changes |
| `Base::calc_date_date`, `calc_date_days`, `calc_date_delta`, `calc_date_time`, `calc_time_time` | arithmetic feature files ("civil" steps) |
| `Date::is_business_day`, `next_business_day`, `prev_business_day`, `nearest_business_day` | dst-business-edges (more in `features/zones-business`, another family) |
| `DM6::DateCalc`, `ParseDateDelta`, `Delta_Format` | compatibility-routes |
| `DM5::DateCalc`, `ParseDateDelta`, `Delta_Format` | compatibility-routes |

## Coverage (Devel::Cover, this family's and the recurrence family's tests together)

| Code | Statement | Branch |
| --- | --- | --- |
| `Delta.pm` (whole file) | 99.1 | 96.6 |
| `Date.pm` calc routines (9 subs) | 93.7 | 93.2 |
| `Date.pm` business-day routines (7 subs) | 100 | 97.2 |
| `Base.pm` calc, delta split/check and normalize routines (20 subs) | 95.6 | 88.5 |
| `DM6.pm` DateCalc, ParseDateDelta, Delta_Format | 95.0 | 88.4 |
| `DM5.pm` DateCalc, ParseDateDelta, Delta_Format and helpers | 79.7 | 62.9 |

Below the 99/95 target everywhere except `Delta.pm` (and business statements).
Coverage was taken by logging the adapter requests of a normal test run and
replaying them, one cover database per process, then merging (running pytest
with `BDD_COVER_DB` took too long on a loaded host, and `remote.sh` does not
pass the variable on).

## CHANGES against the drafts

No expected value changed. Representation only:

- Exact error texts moved to `perl_features/`; the portable scenarios assert
  rejection or status (DELTA-PARSE-INVALID-ORDER, DELTA-GRAMMAR-MIXED and
  LEGACY-ACCURACY error column, ARITH-DST-GAP, BUSINESS-INVALID-OBJECT).
- `text "X"` is written `X`; `empty text` is written `""`.
- DM6/DM5 are named "current"/"legacy" profile; the OO `omitted` option is `add`.
- Steps reworded into fewer phrasings.

## Observed behavior worth a decision (frozen)

- Date difference mode names are accepted in any case but computed only in lower
  case: `EXACT` gives `0:0:0:0:0:0:0`.
- Adding an estimated and an approximate delta gives `approx` (the code looks for
  `estimate`, not `estimated`).
- A date plus a delta that leaves years 0-9999 dies with "Can't use an undefined
  value as an ARRAY reference" instead of returning an error.
- Inverse subtraction (subtract=2) often has no answer (clamped month ends, leap
  day, negative months, outside business hours, DST gap).
- Parse option `type=` is ignored; an unknown value is accepted silently.
- `-1 day 25 hours` gives fields with two different signs.
- A positional parse word that is not known selects business mode.
- Converting to an unknown type warns and changes the value's fields.
- Previous/next business day with offset 0 from a non-working day moves forward.
- Legacy `DateCalc` ignores the mode; legacy `Delta_Format` list form returns an
  extra empty element for some patterns; legacy rejects `1.5 hours`.

## Not covered

- The inverse approximate-calculation correction loops in `Date.pm`
  (`__calc_date_delta_inverse`): no input found that enters them.
- Legacy helpers beyond the paths listed; languages other than English; zones
  other than the DST cases; legacy business functions (`Date_NextWorkDay` etc.,
  not part of this family).
