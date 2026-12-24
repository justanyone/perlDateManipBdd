# epoch

83 scenarios (`bdd/test_epoch.py`), all pass.

## Methods exercised
`Base::secs_since_1970` (both directions), `Date_SecsSince1970`, `Date_SecsSince1970GMT` (DM6, DM5),
`Date::secs_since_1970_GMT` (read and replace).

Legacy `ConvTZ` settings, short years and calls without `Date_Init` are in
`legacy-settings.feature`.

## CHANGES
No draft literal changed. `epoch-edges.feature` added.

## Observed surprises
- `secs_since_1970` accepts values outside years 0001-9999: -62135596801 gives
  `[1,1,1,0,0,-1]`, 253402300800 gives year 10000; fractional seconds stay in the second field.

## Not covered
The warning text of `secs_since_1970_GMT` on an unset date (the undefined return is covered).
