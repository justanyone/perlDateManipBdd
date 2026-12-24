# Zone periods

Scenarios run and passed: 59 portable, 39 Perl-only.

## Running

`bdd/remote.sh trillian zones test_zone_periods.py test_perl_zone_periods.py -q` (never on jeltz). The scenarios run
against Date::Manip 7.00 in `local/` with its bundled tzdata2026c.

## Public method map

| Method | Exercised by |
| --- | --- |
| `TZ.date_period` | period-for-date, edges |
| `TZ.periods` | period-lists, edges |
| `TZ.all_periods` | period-lists |
| `TZ.zone` (name resolution before the lookup) | fixed-zone-compatibility |

## CHANGES

- The draft SHA-256 list hashes all matched; none changed.
- Perl warning texts have the probe path and line removed and the `TZ.pm` path
  is relative (module line numbers are kept).

## Observed behaviour that looks wrong (frozen as observed)

- `date_period` for a UTC instant before the first data (0001-01-01) or at
  9999-12-31 23:59:59 warns "Impossible error" and gives no period. A wall-clock
  lookup before the data gives nothing without a warning.

## Data surprises (tzdata2026c)

- Africa/Casablanca settles at +00 from 2026-09-20.
- Europe/Dublin reports the winter period as daylight time (negative DST).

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

