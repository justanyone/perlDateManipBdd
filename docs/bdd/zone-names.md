# Zone names, aliases, abbreviations and discovery

Scenarios run and passed: 111 portable, 56 Perl-only.

## Running

`bdd/remote.sh trillian zones test_zone_names.py test_perl_zone_names.py -q` (never on jeltz). The scenarios run
against Date::Manip 7.00 in `local/` with its bundled tzdata2026c.

## Public method map

| Method | Exercised by |
| --- | --- |
| `TZ.zone` | abbreviations, aliases, resolution, compatibility |
| `TZ.define_alias`, `TZ.define_abbrev`, `TZ.define_offset` | aliases, abbreviations, offset-preferences |
| `TZ.curr_zone`, `TZ.curr_zone_methods` | discovery (portable and Perl) |
| `TZ.tzdata`, `TZ.tzcode` | "data versions" request |
| `tz`, `setdate`, `forcedate` settings | date-settings |

## CHANGES

- The Perl-binding draft table (33 cases, 75 expectations) is now one scenario
  per case in `bdd/perl_features/zone-names/native-carriers.feature`.
- Warning texts have the trailing " at FILE line N." location removed.
- Draft status tags were tidied.
- Discovery tables write a quote as `'` and a NUL character as `<NUL>`:
  pytest-bdd doubles backslashes in table cells, so no cell may hold one.
  The adapter turns `<NUL>` back into a NUL for the fake registry.

## Observed behaviour that looks wrong (frozen as observed)

- `TZ.zone` never accepts a civil date given as text.
- Current-zone discovery never selects a zone from an offset result (offset
  text, gmtoff): it falls back to Etc/GMT with a warning.
- A `cmdfield` method that names a missing field ends discovery with the
  configured zone and an uninitialized-value warning.
- `forcedate` in an overlap ignores the dst/std flag for the current instant.
- A forced date inside a DST gap, or a `dstonly`/`stdonly` flag that does not
  fit the date, is reported as "invalid zone in SetDate".

## Not covered

- Windows registry and VMS discovery methods (platform only; the Windows
  registry is faked for the parts reachable on Unix).
- `curr_zone_methods` under taint mode.

## Coverage

Devel::Cover over all five timezone and business-day families together (the
figures are not separable per family: the families share the same modules).

| File (subs counted) | Statement | Branch |
| --- | --- | --- |
| TZ.pm (all) | 946/967 97.8% | 517/548 94.3% |
| TZ_Base.pm (all) | 163/191 85.3% | 76/110 69.1% |
| Date.pm (conversion, business-day, holiday, event subs) | 529/534 99.1% | 186/198 93.9% |
| DM6.pm (business-day, holiday, event, conversion subs) | 109/109 100% | 51/54 94.4% |
| DM5.pm (the same subs and their helpers) | 383/431 88.9% | 244/296 82.4% |

Generated data modules, counted apart: 283 `TZ/*.pm` files loaded, 2547/2547
statements; 20 `Offset/*.pm` files loaded, 180/180 statements; they have no
branches. 366 entries exist under `TZ/`, so not every zone module is loaded.

The targets (99% statement, 95% branch) are met for DM6 statements and Date.pm
statements only. What is left is mostly platform code (Windows, VMS, taint
mode), host probes (`date`, `/etc/timezone`), "Impossible error" guards and the
configuration-file code in `TZ_Base.pm`.

