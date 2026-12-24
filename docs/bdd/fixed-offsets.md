# Fixed offsets

Scenarios run and passed: 42 portable, 5 Perl-only.

## Running

`bdd/remote.sh trillian zones test_fixed_offsets.py test_perl_fixed_offsets.py -q` (never on jeltz). The scenarios run
against Date::Manip 7.00 in `local/` with its bundled tzdata2026c.

## Public method map

| Method | Exercised by |
| --- | --- |
| `Date.parse` with offset and abbreviation forms | fixed-offsets, edges |
| `TZ.define_offset` | fixed-offsets, edges |
| `Date.err`, `Date.value` after a rejected parse | Perl diagnostics |

## CHANGES

- The portable rejection no longer asserts the text "[parse] Unable to
  determine timezone" (the contract forbids reading error text). The Perl
  feature `diagnostics.feature` asserts it, and also that a later value read
  gives empty text (scalar) and an empty list, with no warning.
- Added: the `DATE_MANIP_DEBUG_ZONES` and `DATE_MANIP_DEBUG_ABBREVS`
  variables limit which names the parser knows (Perl only).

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

