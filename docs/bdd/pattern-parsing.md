# pattern-parsing

Features: `bdd/features/pattern-parsing/`, list-context captures in
`bdd/perl_features/pattern-parsing/`. Tests: `test_pattern_parsing.py`,
`test_perl_pattern_parsing.py`.

## Public API map

| Public call | Scenarios |
| --- | --- |
| `Date::Manip::Date::parse_format` (scalar) | all |
| `parse_format` (list, captures) | `named-captures` |
| `DM6::ParseDateFormat` | all |
| `config` DateFormat, Use_POSIX_Printf, Language; `value`, `err` | `explicit-patterns`, `edges` |

## CHANGES

- Pattern error strings became `pattern-error/<reason>` codes; error texts
  became neutral codes. Outcome wording "pattern error X" is now "rejected pattern X".
- PTN-53/54 moved to the Perl features (list-context result).
- The POSIX-setting scenario's When step gained "under that setting".
- No expected value changed.

## Library bugs found (frozen as observed, reproducers in `edges.feature`)

- **Format cache key.** `_format_regexp` consumes the pattern and then caches
  under the *remaining* text. After `%Y-%y-%m-%d` is rejected, the different
  pattern `-%m-%d` on the same object is rejected with the same error, though a
  fresh object accepts it.
- **Duplicate-field errors are overwritten** by later completeness checks
  (`%M %M` reports time not specified); `%G %W %G` reports a duplicate year.
- `%s %Z` rejects every zone name or abbreviation tried (`%s %z` works).
- `%s` with text `0` is rejected as empty.
- A pattern without month or day (`%Y`) returns today's date and ignores the year.
- Patterns are unanchored: leading and trailing text is ignored, and `%Z`
  accepts `X` out of `XYZ`.

## Not covered

Every directive in every language; `%z` colon variants; `%Z` abbreviation
disambiguation beyond EST/EDT.

## Coverage

Measured together with all parsing families; see `parsing.md`.
