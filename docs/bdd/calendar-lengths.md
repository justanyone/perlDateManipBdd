# calendar-lengths

195 portable and 231 Perl scenarios, all pass.

## Methods exercised
`Base::days_in_month`, `Base::days_in_year`, `Date_DaysInMonth`, `Date_DaysInYear` (DM6, DM5),
`Date_Init` / `config` with `YYtoYYYY`.

## CHANGES
- Rows that observe the whole month list use the operation name `calendar.days-in-month-all`
  (the draft told them apart only by partition name).
- Perl tables got explicit columns that the drafts carried in the case ID: short-year setting,
  and operation and arguments for the error-observer table. No expected value changed.
- `edge-lengths.feature` added.

## Observed surprises
Invalid months give values instead of errors (for example month "x" gives 32 in Base and DM6);
DM5 returns 0 or undef, or raises `ERROR: Invalid year`.
