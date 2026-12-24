# completeness

Features: `bdd/features/completeness/`, warnings in
`bdd/perl_features/completeness/`. Tests: `test_completeness.py`,
`test_perl_completeness.py`.

## Public API map

`Date::Manip::Date::complete` with no argument, `m`, `d`, `h`, `mn`, `s`, empty,
0, undefined, `y`, `M`, unknown; after `parse`, `parse_date`, `parse_time`,
`parse_format` and on an empty or failed receiver.

## CHANGES

None to any expected value.

## Observed, suspicious

Relative words, `Feb 2040`, `noon`, `now`, epoch text and any pattern parse
(even `%Y`) report a complete value; `parse_date` of `2040` reports hour, minute
and second as supplied. `-02-29` is rejected by `parse`.

## Coverage

Measured together with all parsing families; see `parsing.md`.
