# year-day-conversions

55 portable and 48 Perl scenarios, all pass.

## Methods exercised
`Base::day_of_year` (both forms), `Date_DayOfYear`, `Date_NthDayOfYear` (DM6, DM5), constructor,
`config`, `Date_Init`, `version`, `tzdata`, `tzcode`, `DateManipVersion`.

## CHANGES
No value changed. The "(eval 42) line 1" suffix of the DM5 deprecation warning is not compared.
Perl tables got profile/callable/argument and short-year columns. `edges.feature` added.

## Suspected bugs
Ordinal 366 of a common year gives month 13 (Base, DM6; DM5 returns nothing);
ordinal 0.5 gives day 0.
