# nth-weekdays

43 portable and 28 Perl scenarios, all pass.

## Methods exercised
`Base::nth_day_of_week` (month and year forms). No DM5/DM6 function exists for it.

## CHANGES
No draft literal changed. `edge-occurrences.feature` added.

## Observed surprises
Occurrence 0, weekday 0 or 8, and month 13 return dates instead of errors; fractional
occurrences are accepted.
