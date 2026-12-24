# edge-arithmetic

Dates plus and minus intervals, differences, and intervals among themselves.

Features: `bdd/features/edge-arithmetic/` (785 cases, all portable; 3 files).
Steps `bdd/steps/edge_arithmetic.py` (shared sentences in `bdd/steps/edge_cz_common.py` and
`bdd/support/edge_cz.py`), adapter `adapters/perl/ops/edge-arithmetic.pl` (shared code in
`adapters/perl/ops/edge-cz-lib.pl`). Each scenario is one session; each action in it
has a 20 s limit, and an action over the limit is a refusal.

Run: `BDD_JOBS=8 bdd/remote.sh HOST SLOT test_edge_arithmetic.py -q`.

No file in `bdd/perl_features/`: every case has a language-neutral meaning. Perl
carriers (list and scalar returns, warnings, error texts) are in the older families.

## Public API map

`Date::calc` (date with date, date with delta, subtract 0, 1 and 2, every mode),
`Delta::parse`, `set`, `value`, `type`, `calc`, `cmp`, `convert`. Working time is in
`edge-business.md`.

## Partitions

A case id names a row of a feature file. "Script" is a scenario without rows.

| Partition | Covered by |
| --- | --- |
| Exact, day and month steps x skipped and repeated hour x zone | ARI-DST-001..146 |
| Start on a chosen side of a repeated hour | ARI-DST-147..160 |
| Exact, semi and approximate differences over a change | ARI-DST-161..180 |
| Differences between two zones | ARI-DST-181..189 |
| Zero interval | ARI-DST-129, 159, 160 and rows of ARI-MON |
| Months from days 28 to 31 to every month length | ARI-MON-001..080 |
| Years from February 28 and 29, centuries | ARI-MON-081..133 |
| Mixed units, mixed signs, order of the units | ARI-MON-134..234 |
| Add then subtract; three single steps against one step | ARI-MON-235..277 |
| Subtract mode 2 (find the start) | ARI-MON-278..319 |
| Differences at month ends, reversed and inverted | ARI-MON-320..378 |
| A difference added back | ARI-MON-340..366 |
| Results at and past the supported ends | ARI-MON-379..400, 1 script |
| Normal form, signs, omitted fields | ARI-INT-001..057 |
| Fractions | ARI-INT-058..073 |
| Size limits and one past them | ARI-INT-074..092 |
| Malformed text and recovery | ARI-INT-093..110, 1 script |
| Interval with interval, comparison, change of kind | ARI-INT-111..191 |
| Mode guessing of the old functional calls | Not here: `arithmetic.md` |

## Independent check

A second implementation in Python: months and years first with the day clamped, then
weeks and days on the calendar, then elapsed time through universal time by `zoneinfo`.
Where a search was involved (subtract mode 2, adding a difference back) the property was
checked instead of the value. The interval rows from ARI-INT-058 (fractions, limits,
change of kind) are observed and read through, not recomputed.

## Disagreements (tag `@suspected-bug`)

- ARI-DST-129, 159, 160: adding an interval of zero to a date gives a date whose zone
  cannot be read; asking for it dies.
- ARI-MON-389..397 and one script: a step past the supported range dies with "Can't use
  an undefined value as an ARRAY reference" instead of reporting an error.
- ARI-DST-180 and ARI-MON-366: from 2040-02-11 02:30 to 2040-03-11 03:30 in New York the
  approximate difference is 1 month 2 hours, and adding it gives 05:30. The month step
  ends in the skipped hour, and the two routines leave it in different directions.
- ARI-DST-186..189: semi and approximate differences between two zones are taken in
  universal time. The manual says the second date is first carried to the zone of the
  first one.

## Not covered

- Interval output formats (`rendering.md`, `edge-format`).
- Business intervals outside `edge-business`.
