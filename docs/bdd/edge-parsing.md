# edge-parsing

Text for dates, times, relative wording, durations and repetitions in English, and reading
by an explicit pattern.

Features: `bdd/features/edge-parsing/` (1869 rows and 21 single scenarios, portable) and
`bdd/perl_features/edge-parsing/` (25 Perl-only cases). The Perl-only steps are in
`bdd/steps/perl_edge_parsing.py`, operations in `edge-parsing-native.pl`.
Steps `bdd/steps/edge_parsing.py` (shared sentences in `bdd/steps/edge_text_common.py`),
adapter `adapters/perl/ops/edge-parsing.pl` (shared code in `edge-text-lib.pl`).
Each scenario is one session with a fixed clock. A session runs in a child process that is
stopped at its time limit: 60 s, or 10 s where the scenario says so.

Run: `BDD_JOBS=8 bdd/remote.sh HOST SLOT test_edge_parsing.py -q`.

Case ids are `<group>-<number>`; a group is one or more outlines of the named file. Tags:
`@suspected-bug` (the result disagrees with an independent expectation, given in the
`note` column), `@hang` (no answer in the time limit), `@observed-compatibility` (a choice
of the library that a plain reading would not predict).

## Public API map

`Date::parse` with its options, `parse_time`, `parse_date`, `parse_format`, `value`, `err`;
`Delta::parse`; `Recur::parse` and `dates`; `printf` in the Perl-only file.

## Partitions

| Partition | Covered by |
| --- | --- |
| Month ends, day 0 and 1 past the end, leap and century years, ordinal days 0/1/59/60/365/366/367 | EP-DAY |
| Earliest and latest supported moment, year 0000 | EP-LIMIT, EP-DAY |
| Week dates: weeks 00/01/52/53/54, weekdays 0/1/7/8, first and last week of the year kinds | EP-WEEK |
| Shortened and omitted date fields, half-written forms | EP-PART, EP-CLOCKPART |
| Joined date and time, T, blank, basic and extended form | EP-JOIN |
| Fraction of hour, minute, second; point and comma; long fractions | EP-FRAC |
| Clock limits (24:00, 24:00:01, 23:59:60), field widths, surplus fields | EP-CLOCK |
| 12-hour clock 0/1/11/12/13, spellings and case of the half-day mark, "at" | EP-HALF |
| Named times alone and in a whole date | EP-NAMED, EP-NAMEDFULL |
| Offsets: sign, width, half and quarter hours, limits, beyond the limits | EP-OFF |
| Abbreviations, letter zones and zone names; clock changes; case | EP-ABBR |
| Zones at the ends of the calendar | EP-SHIFT |
| Every ordinal day 1st to 31st in figures and words | EP-ORD |
| Order of day, month and year; marks between them; missing year | EP-FORM |
| Weekday that agrees or contradicts, full, short and misspelled | EP-DOW |
| Numbered and last weekday in a month and a year, absent fifth, 53rd | EP-NTH, EP-YEAREND |
| Weekday and week number in words | EP-WKTEXT |
| Upper, lower and mixed case of whole texts | EP-CASE |
| Numeric order × separator × width × weekday × zone | EP-SEP |
| Two-digit years 00 to 99 × clock year (window edges) | EP-YY; settings in edge-config EC-YY |
| now, today, tomorrow, yesterday × ends of day, month, year, leap day | EP-REL |
| Relative weekdays from each day of the week | EP-RELDOW |
| Offsets: sign, unit, ago/in/later, month-end clamp, zero, very large | EP-OFFSET |
| Offsets across a clock change | EP-RELDST |
| Offsets in working time | EP-RELBUS |
| Counted seconds: 0, 1, before 0, 2^31, calendar ends, overflow | EP-EPOCH |
| Duration units, spelled numbers, signs that carry, surplus words | EP-DUR |
| Fractions of each unit | EP-DURFRAC |
| Colon form: 1 to 8 fields, empty fields, signs, carry limits | EP-COLON |
| Repetition wording and its limits (0 days, 5th weekday, 31st) | EP-REC |
| Malformed: empty, blanks, control characters, marks, joined words, look-alikes, trailing text, overlong | EP-BAD |
| Digits of other scripts, full-width marks | EP-UDIG |
| Pattern directives at field limits, inconsistent and missing fields | EP-PAT |
| Pattern literals, composites, escapes, empty and broken patterns, named groups | EP-PATLIT |
| Reading routes switched off, alone and together, unknown option | EP-OPT |
| Valid → refused → valid on one receiver, partial date and time updates, moving clock | `recovery.feature` |
| Undefined, number, reference, object, character and byte strings; list and scalar context; caller's variables; message text | `perl_features/edge-parsing/native.feature` |

Not covered here:

- Token lists and the text left over: `gaps-current` and the older parsing families.
- Every directive × every directive in patterns: chosen pairs only.
- Repetition fields, bases and modifiers: `edge-recurrence`.
- Clock gaps and overlaps per zone: `edge-zones`.
- The older engine of Date::Manip 6: this family runs on the current engine only.

## Independent check

Calendar facts, week numbers, conversions and offsets were computed with Python `datetime`,
`calendar` and `zoneinfo` before the first observation. Wording was judged by its plain
English meaning.

## Suspected bugs

| Cases | Example | Result | Why it looks wrong |
| --- | --- | --- | --- |
| EP-DAY-058, 059 | `20401301` | 2040-10-21 13:22:11 | an impossible digit date becomes an offset in seconds |
| EP-WEEK-025, 026, 029, 030, 031, 032, 033, 034 | `2036-W53-7` | 2037-01-04 00:00:00 | the year has only 52 weeks |
| EP-PART-010, 019 | `060` | 2040-02-28 10:21:30 | half-written or senseless digits become an offset in seconds |
| EP-FRAC-009 | `2039-03-04T05:06:07.x` | 2039-03-04 05:06:07 | text after the seconds point is not checked |
| EP-CLOCK-024 | `12:34:56:78 ¦ 2039-03-04 01:02:03` | 2039-03-04 12:34:56 | the surplus field is ignored |
| EP-HALF-030, 031 | `11:15a ¦ 2039-03-04 01:02:03` | 2039-03-04 11:15:00 | the final letter is taken as a zone letter, so 11:15 p is a morning time |
| EP-HALF-042; EP-NTH-078; EP-CASE-003, 004, 006, 007, 009, 011 | `At 11:15 PM ¦ 2039-03-04 01:02:03` | refused | the joining word is read in lower case only |
| EP-NAMED-014 | `noon pm ¦ 2039-03-04 01:02:03` | 2039-03-04 12:00:00 | the surplus mark is ignored |
| EP-OFF-027, 045, 046 | `2039-03-04 12:00 -13:00` | 2039-03-04 12:00:00 / 2039-03-05 01:00:00 | the sign of Etc/GMT names is reversed: Etc/GMT+5 lies west of Greenwich |
| EP-SHIFT-028, 029 | `Etc/GMT+12 ¦ 9999-12-31 12:00:00` | 9999-12-31 12:00:00 / 9999-12-31 00:00:00 | the sign of Etc/GMT names is reversed: Etc/GMT+5 lies west of Greenwich (and the range check follows the reversed sign) |
| EP-SHIFT-030; EP-LIMIT-002, 003, 006, 007 | `Etc/UTC ¦ 9999-12-31 23:59:59` | refused | a time inside the documented range of years is refused |
| EP-FORM-077 | `Oct 17,2041` | refused | the comma between digits is taken as a fraction mark |
| EP-DOW-038 | `Thurs Oct 17 2041` | refused | a usual English abbreviation is missing |
| EP-NTH-008, 026, 035, 044, 053, 062 | `53rd Monday in 2041` | 2042-01-06 00:00:00 | the count runs into the next year |
| EP-NTH-018 | `last Tuesday in 2041` | 2041-12-24 00:00:00 | a year that ends on the asked weekday gives the day one week early |
| EP-WKTEXT-008, 009; EP-PAT-070, 071, 072 | `Sunday week 53 in 2041` | 2042-01-05 00:00:00 | the week does not exist in that year |
| EP-SEP-011 | `US ¦ 3:4:2041` | 2040-02-28 13:58:31 | a colon date is read as a clock offset |
| EP-OFFSET-013, 015; EP-EPOCH-011, 015; EP-PATLIT-047, 048 | `in 7960 years` | the call raises | the call raises instead of reporting a refusal |
| EP-OFFSET-027, 029 | `in 1.5 hours` | refused | the clock parser takes the decimal number first |
| EP-OFFSET-039, 040, 046, 050, 053, 057, 060 | `in 3 d` | 2040-02-28 10:20:33 | the unit letter after a blank is taken as a zone letter and the number as seconds |
| EP-OFFSET-069; EP-DUR-066, 067 | `3 days hence` | 2040-02-25 10:20:30 | hence points to the future |
| EP-EPOCH-016 | `epoch 99999999999999999999` | 1969-12-31 23:59:59 / 1969-12-31 23:59:59 | a count beyond the range becomes one second before 1970 |
| EP-DURFRAC-021 | `4.35 hours` | 0:0:0:0:4:20:59 | binary rounding loses one second |
| EP-COLON-001 | `0` | refused | a zero duration cannot be written as 0 |
| EP-REC-014 | `every 0 days ¦ 2041-01-01 ¦ 2041-01-04` | 2041-01-01, 2041-01-02, 2041-01-03, 2041-01-04 | an interval of zero is read as one |
| EP-REC-020 | `every Tuesday ¦ 2041-10-01 ¦ 2041-10-31` | refused | a weekday without a month is refused although "every day" is known |
| EP-BAD-024; EP-UDIG-001, 002, 003, 004, 005, 006, 010, 011 | `Oct 1７ 2041` | 2041-10-01 00:00:00 | a digit of another script is matched, then dropped |
| EP-BAD-054, 055 | `:` | 2040-02-28 10:20:30 | text without any number or word is read as the present moment |
| EP-BAD-065, 066, 067, 085, 086 | `-0` | 2040-02-28 10:20:30 | digits without a date meaning become an offset in seconds |
| EP-BAD-090, 097 | `{20000 x SPACE}x` | no answer in 10 s | the call does not come back in reasonable time |
| EP-YEAREND-001, 002, 003, 004, 005, 006 | `last Sunday in 2034` | 2034-12-24 00:00:00 | the day one week too early is given |
| EP-PAT-031 | `%Y-%m-%d %H:%M ¦ 2041-10-17 24:01` | 2041-10-18 00:00:00 | minutes after hour 24 are dropped |
| EP-PAT-046 | `%Y-%m-%d %I:%M %p ¦ 2041-10-17 00:30 AM` | 2041-10-17 00:30:00 | hour 00 is accepted on the 12-hour clock |
| EP-PAT-068 | `%G-W%W-%w ¦ 2043-W53-4` | refused | only the first day of a week can be read with its weekday |
| EP-PAT-075 | `%s ¦ -1` | 1970-01-01 00:00:01 | the minus sign is ignored |
| EP-PAT-080 | `%Y-%m-%d %H:%M %Z ¦ 2041-10-17 05:06 Nowhere/City` | 2041-10-17 05:06:00 | an unknown zone name is ignored |
| EP-PATLIT-007 | `%x ¦ 10/17/2041` | 2020-10-17 00:00:00 | the four-digit year is cut to two digits |
| EP-PATLIT-019 | `%J ¦ 2041-W42-4` | refused | week 42 with its weekday cannot be read back |
| EP-PATLIT-020, 021 | `%l ¦ Oct 17 05:06` | 2040-02-28 00:00:00 | the text is matched but its fields are ignored |
| EP-PATLIT-039, 042, 046, 049 | `{nothing} ¦ 2041-10-17` | 2040-02-28 00:00:00 | a pattern without any field gives the present day |

Also in `recovery.feature`: 24:00 put onto a date gives 00:00 of the same day, while the
same time in a whole text gives the next day. In `native.feature`: the first text outside ASCII
that a process reads clears a pending `$@` of the caller; later ones do not.

The three `@hang` rows of this family and edge-format need a time guard in any program that
reads text from strangers: a run of 20,000 blanks inside a date is enough.

## Choices of the library worth knowing

- a leading T is part of the joined form only: EP-CLOCK-044, EP-CLOCK-045, EP-CLOCK-046
- New Zealand's outlying islands use +12:45 only in the southern winter: EP-OFF-017
- an offset hour needs two digits: EP-OFF-023, EP-OFF-024, EP-OFF-025, EP-OFF-040
- letter zones have the reversed signs of RFC 822: EP-ABBR-008, EP-ABBR-010, EP-ABBR-011
- the joining word is required: EP-NTH-075
- list words are not known: EP-OFFSET-018
- the rare words are known: EP-OFFSET-084, EP-OFFSET-085
- single letters without blanks are not a duration: EP-DUR-032
- seven days are carried into weeks: EP-DUR-041
- this wording is not known: EP-REC-005, EP-REC-009, EP-REC-036
- a pattern is not anchored: EP-PATLIT-041
- `UTF-8 bytes with the wide flag` (Perl-only): the same bytes are read when the wide flag is
  off and refused when it is on.
