# navigation

190 portable and 22 Perl scenarios, all pass.

## Methods exercised
`Date_GetNext`, `Date_GetPrev` (DM6, DM5), `Date::next`, `Date::prev`, `Date::value`,
`Date::err` (read and clear), `Date::parse`.

## CHANGES
- Draft case tables are now one Scenario Outline per table, so each case is a test.
- Error, exception and warning text moved to `perl_features/navigation/`; portable
  scenarios check only status and whether an error is set.
- No expected value changed. Edge features added.

## Suspected bugs (frozen as compatibility)
- DM6 and DM5 differ for inclusion mode 2 when the clock is equal: DM6 moves a week, DM5 stays.
- DM5 `Date_GetPrev` from 0001-01-01 returns year 0000; DM5 `Date_GetNext` from 9999-12-31
  raises `ERROR: Invalid year (10000)`; hour 24 raises `bad date ''` (next) or returns empty.
- `Date::next/prev` with an hour of 25 or past 9999-12-31 returns status 0 and loses the value.
- `Date::prev([7,0])` from 0001-01-01, and any weekday move with a clock given as text, die
  inside the library instead of reporting an error.
