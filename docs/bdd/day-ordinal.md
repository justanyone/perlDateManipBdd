# day-ordinal

909 portable and 21 Perl scenarios, all pass.

## Methods exercised
`Date_DaySuffix` (DM6 in 16 languages, DM5 in its declared languages).

## CHANGES
No literal changed. The legacy Catalan setup-failure scenario, tagged
excluded-from-portable-handoff in the draft, moved to `perl_features/day-ordinal/`.

## Suspected bugs
Day 0 gives "31st" and day -1 gives "30th" (array index wrap); DM5 Catalan cannot be configured.
