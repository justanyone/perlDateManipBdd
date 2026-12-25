# Legacy and current one-call engines: unreached code

DM5.pm and DM6.pm of Date::Manip 7.00, after the dm-gap2 scenarios. 'From source'
means reasoned from the source, not proved by a run. Line numbers are of the pinned files.

| Module | Stmt before | Stmt after | Stmt, listed items excluded | Branch before | Branch after | Branch, listed items excluded |
|---|---|---|---|---|---|---|
| DM5.pm | 97.66 | 98.03 | 99.95 | 90.30 | 91.35 | 99.90 |
| DM6.pm | 98.72 | 98.72 | 100.00 | 95.74 | 96.81 | 100.00 |

## DM5: Trace output that cannot be switched on

- 3773, 3835, 3917, 4018, 5008, 5284, 5844, 5916, 5987, 6064, 6181, 6265, 6354, 6446, 6545, 6628, 6724, 6912, 7023, 7102 (from source): Trace lines of functions that run only inside Date_Init: Date_Init clears the trace switch on entry and sets it just before it returns.

## DM5: Local zone lookup

- 3451-3456, 3459 (from source): VMS branch inside a block that is entered only when the system is not VMS.
- 3464-3467, 3469, 3474, 3484-3487, 3489, 3494 (from source): A backtick command returns a defined string even when it fails, so the undefined-result paths never run.
- 3500-3507, 3510, 3513-3522, 3525 (from source): Read only when the host has a non-empty /etc/TIMEZONE or /etc/timezone; no public call can supply these files (the test host has neither).
- 3425 (from source): The zone setting always holds a string.

## DM5: Helper options that no caller passes

- 3780, 3783, 3788, 3795-3798, 3801, 3804, 3843, 3849-3850, 3864, 3868-3869, 3878, 3883, 3888, 3894, 3897, 3923-3924, 3930, 3941 (from source): The three table builders are called only by Date_Init with fixed option strings; the other options and list shapes have no caller.
- 4022-4023, 4027-4028, 4030-4039, 4042-4047, 4050, 4055, 4057, 4060-4062, 4064, 4068-4069, 4071, 4075-4078, 4080, 4086, 4088, 4090, 4093, 4095 (from source): _Date_Regexp has two callers, both passing a string, the same fixed options and 'keys'.
- 4289, 4292-4293, 4299 (from source): No caller asks _CheckTime for the two-digit-hour form, and its pattern requires two minute digits.
- 4211, 4213 (from source): No caller passes a default sign or the exact flag to _Delta_Split.
- 5173 (from source): No caller forces a second reading of the events.

## DM5: File path helpers (one caller: the personal file search)

- 7287, 7310, 7333 (from source): The argument tested for being undefined is always supplied.
- 7386-7388, 7390-7391, 7395, 7401, 7404, 7406-7408, 7415 (from source): _FixPath is always called with full paths, mode 'r' and no error flag.
- 7441-7442 (from source): The search is never given suffixes.

## DM5: Guards against values that callers never produce

- 921, 977 (from source): The ISO flag is only 0 or 1, never negative.
- 940, 1058, 1064, 1071, 1077, 1088, 1096, 1107, 1115, 1126, 1134 (from source): The hour is set to 0 or to a matched number before these tests.
- 1235 (from source): Commas are removed earlier, so the weekday-comma form cannot match.
- 1638, 1649, 1662 (from source): The delta patterns are all optional and their sign groups admit only +, - and spaces.
- 1700 (proved by running): UnixDate parses its date first, and parsing initialises the library; formatting before any set-up was run.
- 1741, 1750 (from source): Week 0 occurs only in the first days of January, where the day minus 7 is always below 1.
- 1781 (from source): An hour above 12 has already had 12 subtracted once; no hour stays above 12.
- 1811-1815 (from source): The week number was raised to at least 1 just above.
- 2072-2073, 2081, 2740 (from source): The recurrence pattern admits exactly seven fields, and shorter left-hand sides have left the loop earlier.
- 4123-4129, 4148-4149, 4185-4189, 4216 (from source): Delta fields reach these lines as signed strings that are never empty, never '-0' and always integers.
- 4247 (from source): Every caller supplies all six date fields.
- 4403 (from source): Easter is asked only with the four-digit year of a stored date.
- 4448 (from source): The dates handed to the week-of-month helper are its caller's own valid dates.
- 4777 (from source): Internal consistency check of working-day arithmetic.
- 4920 (from source): The day was limited to the month length a few lines earlier and leap years only lengthen it.
- 4956-4958 (proved by running): A year above 9999 dies earlier in Date_LeapYear; a year below 0 is a zero-padded string that compares as 0 (both run).
- 5071, 5074-5077, 5095-5096 (from source): The only caller passes parsed, ordered dates, and stored events never hold both an end and a duration.
- 5300 (from source): The erase-holidays flag is only ever stored as empty or 0.
- 5307, 5329 (from source): A file section is only ever variables, holidays or events.
- 5317, 5345 (from source): Both values come from captures or initialised variables.
- 5434 (from source): The weekday word was matched by the pattern built from the same table.
- 5492, 5499, 5514-5516, 7209 (from source): No caller omits the week number, passes the flag, or passes a zero modulus.

## DM5: Coverage counter artefacts (the path runs)

- 936 (proved by running): A compact date with an hour below 24 parses correctly, so the false side ran; the counter for this compound test does not record it.
- 7283, 7337 (from source): Compound `or` tests with an early return; the missing side is believed to be a counter artefact, not proved.

## DM6: Current engine

- 403, 416-417, 419, 425, 438-439, 441 (from source): Delta parsing always records the mode as given ('standard' when none), so a delta without an explicit mode does not exist.
- 282 (from source): The scope letter is one of d, h, t.
- 721 (from source): Event names are always defined.
- 839 (from source): The converted value is an array reference and therefore always true.

## Still open (not justified as unreachable)

- 1593: 'later' word no longer than the 'future' word in one duration; Turkish and Russian attempts did not reach it.
- 4382: Stop on an empty stored date; no public input found that produces one here.
- 4383: Stop on an empty stored date; no public input found that produces one here.
- 4945: Zero-padding of a year under 1000 while stepping forward; needs a numeric year at that point. Attempts did not reach it.
