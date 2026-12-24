# recurrence

Features: `bdd/features/recurrence/` (portable, 483 tests) and
`bdd/perl_features/recurrence/` (Perl error texts, diagnostics, warnings,
67 tests). All pass against Date::Manip 7.00; no skips.

Run: `bdd/remote.sh HOST SLOT test_recurrence.py test_perl_recurrence.py`.

## Public API map

| Public call | Where exercised |
| --- | --- |
| `Recur::new_recur` (empty, with text), `Date::new_recur`, `is_recur`, `err`, `config` (RecurRange, MaxRecurAttempts, TomorrowFirst, FirstDay, holidays) | lifecycle, frequency-grammar, modifiers |
| `Recur::frequency` (interval and rtime layouts, fixed, written forms, range checks) | frequency-grammar, arguments-and-written-forms |
| `Recur::start`, `end`, `basedate` (text, date value, unusable value, unmodified flag) | frequency-grammar, retrieval, modifiers |
| `Recur::modifiers` (every modifier, order, append, replace, reject) | modifiers |
| `Recur::parse` (serialized text and positional arguments) | lifecycle, arguments-and-written-forms |
| `Recur::nth`, `next`, `prev`, `dates` | retrieval, mixed-ranges |
| `DM6::ParseRecur`, `DM5::ParseRecur` | compatibility-routes |

## Coverage

| Code | Statement | Branch |
| --- | --- | --- |
| `Recur.pm` (whole file) | 96.7 | 89.1 |
| `DM6::ParseRecur` | 100 | 94.4 |
| `DM5::ParseRecur`, `_Recur_Split` | 39.0 | 31.0 |

Target 99/95 not reached. Method: see `arithmetic.md`.
What is left in `Recur.pm` is mostly (a) the "Unable to find an interval"
exits of the later search loops in `_locate_n`, which need a recurrence that has
events on one side of a window only, and (b) repeated range and `if ($err)`
checks behind values that `frequency` has already validated.
The legacy recurrence engine is exercised only through the draft cases and a few
written, bounded and invalid calls; its own frequency grammar is not covered.

## CHANGES against the drafts

No expected event, stored value or status changed. Representation only:

- Object and lookup error texts moved to `perl_features/`; portable scenarios
  assert "reports an error" / "the lookup is refused".
- `lookup error zero` / `0` is "the lookup is accepted".
- `in "Etc/UTC"` is dropped (the zone is in the Background).
- The ordered modifier list `fd1, ibd` is written `fd1,ibd`: it is passed as one
  string, and with the space the library rejects the second token.
- `dm5`/`dm6` are "legacy"/"current"; the grammar outline with an optional anchor
  is split in two outlines.

## Observed behavior worth a decision (frozen unless noted)

- **Hang, not in any scenario:** frequency `0:0:0:0:0:0:0` (or `::::::`, stored as
  `0:0:0:0:0:0:1`) with an anchor: `dates()` did not return within 15 s.
- **Hang, not in any scenario:** `prev` on an impossible selection
  (`1*2:0:30:0:0:0`) did not return within 15 s with `MaxRecurAttempts` 1 or 3.
- `next` on the same selection dies with "Can't use an undefined value as an
  ARRAY reference" instead of reporting the attempt limit.
- A negative index landing on a missing day returns nothing and warns
  (monthly from 03-31, index -1; yearly from 02-29, index -1), while positive
  indexes clamp to the month end.
- An event past year 9999 dies with the same ARRAY diagnostic.
- `parse` with a date string as first extra argument returns status 0 and leaves
  a modifier error; a skipped (empty) first argument shifts the other positions.
- `parse` accepts an unreadable date *value* as anchor with status 0.
- Uppercase modifiers work as one comma string, fail as separate arguments.
- A rejected modifier leaves the error set until the frequency is replaced.
- A lookup on a recurrence without a frequency returns nothing with no error.
- Legacy and current `ParseRecur` differ in endpoint inclusion, the effect of
  modifiers at bounds, and the normalized text of written forms.

## Not covered

Languages other than English for written forms; zones other than the DST cases;
`new_recur` with more than one constructor argument.
