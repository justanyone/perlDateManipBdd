# parse-cache

Features: `bdd/features/parse-cache/`, native diagnostics in
`bdd/perl_features/parse-cache/`. Tests: `test_parse_cache.py`,
`test_perl_parse_cache.py` (which also reruns the portable sequences to require
that only the two failing observers warn).

## Public API map

`parse`, `parse_date`, `parse_time`, `parse_format`, `value` (parsed, local,
gmt; scalar and list), `err`, `err(1)`.

## CHANGES

Error texts became neutral codes; "Date-Manip 7.00 with tzdata" became "timezone
data release"; the binding feature's warning count line for the other 28
sequences moved into the Perl test module's check. No expected value changed.

## Library bugs (frozen as observed)

- After a converted (local/gmt) value was read, `parse_date` and `parse_time`
  succeed but later converted reads return the old value.
- After a failed complete parse and `err(1)`, a converted read dies with
  "Can't use an undefined value as an ARRAY reference" after eight warnings.

## Not covered

Caches around `set`, `convert`, `calc` and `prev`/`next` (other families).

## Coverage

Measured together with all parsing families; see `parsing.md`.
