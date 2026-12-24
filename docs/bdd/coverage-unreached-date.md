# Unreached statements and branches: Date, Delta, Recur, Obj (2026-12-24)

State: what stays uncovered after the baseline merged run plus the `date-gap2`
scenarios. Line numbers are those of the 7.00 sources. "Run" means a public
call showed it. "Read" means reasoned from the source only, not proven.

Obj has no uncovered statement or branch.

## Measurement artifacts (not behaviour)

- Run: `BEGIN {` lines, Date 697, 2716, 4478; Delta 124. They run at compile time.
- Run: Date 1783 (both arms) and 1816 (false arm). The line executes, but the
  tool records no arm.
- Run: Date 2046 (true arm). Line 2053, inside that arm, executes.

## Date

Proven by running

- 810-832, and the true arms of 809, 816, 823, 830 (G, W, L or U given twice):
  the year or month "specified multiple times" test answers first.
- 2628, 2627 true: a date set to "Etc/GMT" does not take this path.
- 2881-2883 (both arms of 2881): a zone given as an offset calls a method that
  does not exist at 2879 and dies (scenarios DG2-SET-003 to 005).
- 581 true, 1063 false: "%s %Z" with an unreadable zone is refused by another
  path, or reads a shorter abbreviation.

Read

- 242-244: the second reader returns the weekday name that it was given.
- 256, 457: no call leaves an empty string, or an error, at these points.
- 625, 634 false: a year field together with G or L is refused as a second year.
- 1084 false, 1090 and 1091, 1108: the zone was already resolved or checked.
- 1136 true: a period with the wrong offset is excluded before this test.
- 1422: every caller names a pattern.
- 1455-1514 false: every language file defines AM/PM words and separators.
- 1922 false: the pattern cannot match without a year and a month.
- 2128, 2135 and 2164 false, 2137 true: these need a zone lookup to fail with an
  abbreviation that is also a zone name. No such text was found.
- 2209, 2357 true: the pattern admits no value that reaches the return.
- 2489-2493: the one-digit year form stores its digit in another capture, so the
  year here never has one digit (see DG2-PAR-007, a suspected bug).
- 2633-2657, 4050-4052: a date that was accepted also converts, including the
  first and last days of the supported years (DG2-CNV-001, 002).
- 2775, 2812 true: no stored default flag is set when a field is replaced.
- 3902-3906: the period lookup finds a wall-clock time with either flag.
- 4168, 4171: a day is stored only with at least one holiday name.
- 4675: the day of week is 1 to 7, never 0.
- 4932 false, 5049: the year table is filled for every year asked, and the
  "done" mark that 5049 tests is never written.
- 4961 false: a listing form that is not known does not reach this test
  (DG2-EVT-003 ran one).
- 4962, 4990 true: equal sort keys were run (DG2-EVT-001, 002), but the tool
  records one arm only.
- 5096, and the false arm of 5090: a one-part dated event always has a length.
- False arms of `elsif` chains 1169, 1424, 1914, 2114, 4925: the values are
  exhaustive.

## Delta

Read

- 534 false: the mode always has a value by this line.
- 848 false: a second field is served from the cache; the tool records one arm
  (DG2-DUR-002 formats the same value three times).
- 1074-1075, 1087-1088: "estimated" is the least exact type, so no conversion to a
  more exact type can name it.

## Recur

Read

- 313, 321 false: every alternative of the frequency pattern captures both parts.
- 582, 633, 641 false: each field type has only one value type.
- 938, 991: the same checks passed a moment before in `next` and `prev`.
- 1047: a range whose end search fails instead dies (DG2-END-001 to 003).
- 1199 true, 1204: a start date is always passed in by the caller first.
- 1221 true, 1223: a pattern with no interval returns before the base date is made.
- 1437-1604 true: `frequency` has already refused every value that these
  lookups can refuse.
- 2064-2174 and 2268-2373 (the unmodified-date searches: `n++`, the attempt
  limit, and the false arm of "date defined"): the interval date is always an
  object, even when it is invalid.
- 2217 true: the forward search stored a later date before this loop.
- 2247, 2252 false: a pattern without a step does not reach the estimate.
- 2427 true: not reached; the empty unmodified ranges that were tried return
  before this test.
- 2630-2669 true: the same values were already checked by `frequency`. A year
  range that contains 0 is the one exception, and it is covered at 2638.
- False arms of `elsif` chains 692, 1267, 1407, 1774, 2503: exhaustive.
