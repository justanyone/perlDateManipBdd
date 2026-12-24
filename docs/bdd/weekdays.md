# weekdays

190 portable and 190 Perl scenarios, all pass.

## Methods exercised
`Base::day_of_week`, `Date_DayOfWeek` (DM6, DM5), short-year settings.

## CHANGES
No literal changed. The legacy adapter writes a full civil year with four digits
(`"0001"`), as the reference probe did; DM5 reads a shorter year as a short year.
Diagnostics are compared with the library path made relative.
