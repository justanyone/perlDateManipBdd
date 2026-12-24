# partial-parsing

Features: `bdd/features/partial-parsing/`, Perl carriers in
`bdd/perl_features/partial-parsing/`. Tests: `test_partial_parsing.py`,
`test_perl_partial_parsing.py`.

## Public API map

| Public call | Scenarios |
| --- | --- |
| `Date::Manip::Date::parse_date` (gates) | `date-and-time-parts`, `edges` |
| `Date::Manip::Date::parse_time` (gates) | `date-and-time-parts`, `edges` |
| `DM6::ParseDate`, `DM5::ParseDate` (text, scalar reference, list, unsupported reference) | `leading-tokens`, `unsupported-carriers` |
| `err`, `err(1)`, `value("local")` | both |

## CHANGES

Error texts became neutral codes. The unsupported-reference feature moved to
`perl_features/partial-parsing/unsupported-carriers.feature`. No expected value changed.

## Observed

`parse_date` with `nospecial, nodelta` still accepts `tomorrow`; `"0"` counts as
empty; `parse_time` rejects `7` but accepts `07`; `24:00:00` keeps the date.
An unset receiver gets midnight from `parse_date` even with a current default
time, with one warning (not asserted).

## Not covered

Every localized time phrase of the 16 languages (French, German, Swedish, Dutch
sampled).

## Coverage

Measured together with all parsing families; see `parsing.md`.
