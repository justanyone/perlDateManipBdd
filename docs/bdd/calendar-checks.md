# calendar-checks

52 portable and 36 Perl scenarios, all pass.

## Methods exercised
`Base::check`, `Base::check_time`, `Base::err` (observer).

## CHANGES
No draft literal changed. Diagnostics are compared without their source location.
`edge-validation.feature` added.

## Suspected bug
`check_time(['24','00','00'])` is 0 while `check_time([24,0,0])` is 1: the end-of-day test is
`$mn || $s`, and the text "00" is true in Perl.
