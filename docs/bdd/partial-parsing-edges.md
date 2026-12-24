# partial-parsing-edges

Features: `bdd/features/partial-parsing-edges/`, Perl warnings in
`bdd/perl_features/partial-parsing-edges/`. Tests:
`test_partial_parsing_edges.py`, `test_perl_partial_parsing_edges.py`.

## Public API map

`Date::Manip::Date::parse`, `parse_date`, `parse_time`, `value` (parsed, gmt),
`printf("%Z|%z")`, `err`; `DM6::ParseDate`, `DM5::ParseDate`; `config`
(ConfigFile holidays, ForceDate zone).

## CHANGES

Error texts became neutral codes. No expected value changed. In parsed-zone
literals the zone label is context only: the step compares the civil fields
(offset and abbreviation are asserted separately where the draft did).

## Observed, suspicious

- A list token `x` is accepted as a military zone: `["x","2040-02-29"]` gives
  2040-02-28 13:00:00 in the current profile; the legacy profile rejects it.
- `["Thu","Feb","29","2040"]` consumes only `Thu` (next Thursday).
- `["2039","02","29"]` falls back to the year alone.
- `24:00:00` in `parse_time` resets the clock without advancing the date.

## Coverage

Measured together with all parsing families; see `parsing.md`.
