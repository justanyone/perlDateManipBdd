# leap-years

84 portable scenarios (pilot cycle file plus two bound here) and 125 Perl scenarios, all pass.

## Methods exercised
`Base::leapyear`, `Date_LeapYear` (DM6, DM5), `YYtoYYYY` settings.

## CHANGES
No value changed. The "(eval 42) line 1" warning suffix is not compared.
The pilot steps now pass a short-year setting when one is given.

## Observed surprises
DM5 `Date_LeapYear(-4)` is 0 (the year is read as the text "19-4"); Base gives 1.
