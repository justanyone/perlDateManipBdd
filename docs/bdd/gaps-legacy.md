# gaps-legacy

Behaviour of the legacy engine that the other families did not reach.
957 cases, all pass (Date::Manip 7.00, run on trillian).

## Layout
| Path | Content |
| --- | --- |
| `bdd/features/gaps-legacy/` | portable scenarios, tagged `@legacy` |
| `bdd/perl_features/gaps-legacy/` | trace and complaint lines, argument references, local-zone discovery, platform defaults, configuration paths |
| `bdd/steps/gaps_legacy.py`, `perl_gaps_legacy.py` | bindings |
| `adapters/perl/ops/gaps-legacy.pl` | one `legacy.session` request: surroundings, settings, ordered calls |

## Functions exercised
All public functions of the legacy engine (`Date_Init`, `ParseDate`,
`ParseDateString`, `ParseDateDelta`, `UnixDate`, `Delta_Format`, `ParseRecur`,
`DateCalc`, `Date_Cmp`, `Date_GetPrev`, `Date_GetNext`, `Date_IsHoliday`,
`Events_List`, `EraseHolidays`, `Date_SetTime`, `Date_SetDateField`, the
`Date_*` calendar and work-day helpers, `Date_ConvTZ`, `Date_TimeZone`,
`DateManipVersion`).

## Expected values
Observed first on the reference, then frozen as literals. A cell is JSON; a
backslash is doubled in the table and the step halves it again. `{"refused":
true}` means the call raised.

## CHANGES
No frozen value was changed after the first observation.

## Observed faults and surprises
The scenarios freeze the behaviour as observed.
- Recurring entries of an `*events` section are never listed: the loop over
  them in the event calculation has an empty body.
- A two-part event "start ; duration" is read as "start ; end": the duration
  text also parses as a date (now plus the duration), so the event runs from
  its start to that moment.
- A sum that goes before year 0000 returns a malformed value
  ("00-1123000:00:00"). A sum that goes past year 9999 raises; the error
  status 3 that the code sets for both is never delivered.
- The zone of an Apache-style stamp (`05/Mar/2040:12:30:45 +0100`) is ignored.
- "13pm" is accepted as 13:00.
- A trailing "T" after a bare ISO date is read as the military zone T.
- The work-day step backwards with a time flag moves forward from a
  non-work day.
- Lists of days in a recurrence keep duplicates (31 and -1 in one month).
- A trailing single "%" in a duration format is dropped.
- `HOME` does not affect "~"; the account record does.
- A week field of separators only hangs: `ParseRecur("0:1:,*1:0:0:0", start,
  start, end)` never returns and its memory grows without limit (stopped by
  hand at 2.5 GB after 5 minutes). No scenario runs it.
- A starred heading that is not `*holiday` or `*events` does not start a new
  section; inside a holiday or event section it refuses the configuration.
- An `IgnoreGlobalCnf` setting with an empty value still ignores the site file.

## Coverage of `Date/Manip/DM5.pm`
| Run | Statement | Branch | Condition outcomes |
| --- | --- | --- | --- |
| whole suite before this family | 3202/3805 = 84.15% | 1504/2196 = 68.49% | 418/856 |
| this family alone | 3029/3805 = 79.61% | 1916/2196 = 87.25% | 612/856 |
| both together | 3716/3805 = 97.66% | 1983/2196 = 90.30% | 628/856 |

The counts are summed from the Devel::Cover run files and the merged database
of the earlier suite (`bin/cover` gives the same "before" figures: 84.1, 68.4).
The targets (99% statement, 95% branch) are not reached.

## What remains, by line of DM5.pm
### Depends on the host or the interpreter start (about half of the statements)
| Lines | Reason |
| --- | --- |
| 3450-3494 | the taint branch needs `perl -T`; `NoTaint` is set when the file is compiled. Not attempted |
| 3452-3459 | VMS code inside a block that the VMS platform never enters |
| 3465-3467, 3484-3487 | backticks give a string, so "not defined" is never true |
| 3500-3525 | `/etc/TIMEZONE`, `/etc/timezone`: files of the host; the run host has neither |
| 3565 | needs every zone source to fail; not arranged |

### Internal helpers that are only called with fixed arguments
| Lines | Reason |
| --- | --- |
| 3773-4095 | table builders: the `escape`, plain-list, `pre`/`post`/`key`/`val` options and the trace lines are never requested (trace is switched off while a language loads) |
| 4123-4247, 4289-4300 | split and join of deltas and dates: callers always give complete values |
| 4363, 4382-4394, 4403 | error paths of the internal date split; callers test the date before |
| 5492-5516 | week-of-year helper: no caller passes the flag or an empty count |
| 7209-7442 | path helpers: modes `e`/`w`, suffix lists and error flag are never passed |
| 5300, 5317, 5329 | config reader: `EraseHolidays` is always 0 here, a name is always captured, there is no other section kind |

### Guarded by earlier code
| Lines | Reason |
| --- | --- |
| 977 | `$iso` is never negative |
| 1004, 1178, 1310, 1323 | the date check cannot fail after the time was already matched |
| 1058-1134 | hour is set to 0 before, so "no hour" never happens |
| 1593, 1603, 1638, 1649, 1662 | the delta patterns admit no other shape |
| 1700 | the date parse before it has already configured the module |
| 1741-1781 | arithmetic bounds: the day is at most 7 there, the hour after `-12` at most 12 |
| 1811-1815 | the week number is adjusted before the test for 0 |
| 2072-2081 | the recurrence splitter always gives seven fields |
| 2740 | earlier blocks leave the loop for fewer fields |
| 3425 | the `TZ` setting always has a value |
| 4777 | consistency check of the business-day sum |
| 5071-5077, 5095-5096 | the event lister has ordered and checked the dates; no stored entry has both an end and a length |
| 5230-5244 | every duration text also parses as a date (see faults) |

### Possibly reachable, not found
298, 324 (second read of a personal file), 1235, 1413, 2401, 4448, 4463,
4801-4977 (carries in date arithmetic, including year padding at 4945 and the
status at 4957, which raises earlier), 5173, 5417, 5434, 7283-7337.

### Recording limits
Lines 900-940 show a branch side or statement as never taken although
statements inside the block ran; Devel::Cover does not record these compound
conditions consistently.
