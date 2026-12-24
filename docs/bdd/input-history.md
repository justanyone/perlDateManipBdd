# input-history

Features: `bdd/features/input-history/`, list-context reads and native error
strings in `bdd/perl_features/input-history/`. Tests: `test_input_history.py`,
`test_perl_input_history.py`.

## Public API map

`Date::Manip::Date::input` (scalar; list in Perl features), `new_date` with text,
`parse`, `parse_date`, `parse_time`, `parse_format`, `set`, `convert`, `err`,
`err(1)`, `value`.

## CHANGES

The portable feature omits the list-context read; the Perl feature is the whole
draft unchanged. Error texts in the portable one are neutral codes. No expected
value changed.

## Observed

`input` returns empty after a successful `parse_date`/`parse_time` on a parsed
date but keeps the old source after their failure.

## Coverage

Measured together with all parsing families; see `parsing.md`.
