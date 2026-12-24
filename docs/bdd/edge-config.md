# edge-config

Setting values, what they change, configuration files, and changes in the middle of a session.

Features: `bdd/features/edge-config/` (478 rows and 30 single scenarios, all portable).
Steps `bdd/steps/edge_config.py` (shared sentences in `bdd/steps/edge_text_common.py`),
adapter `adapters/perl/ops/edge-config.pl` (shared code in `edge-text-lib.pl`).
Each scenario is one session with a fixed clock. A session runs in a child process that is
stopped at its time limit: 60 s, or 10 s where the scenario says so.

Run: `BDD_JOBS=8 bdd/remote.sh HOST SLOT test_edge_config.py -q`.

Case ids are `<group>-<number>`; a group is one or more outlines of the named file. Tags:
`@suspected-bug` (the result disagrees with an independent expectation, given in the
`note` column), `@hang` (no answer in the time limit), `@observed-compatibility` (a choice
of the library that a plain reading would not predict).

## Public API map

`config`, `get_config`; effects seen through `Date::parse`, `printf`, `calc`,
`is_business_day`, `Recur::dates`.

## Partitions

| Partition | Covered by |
| --- | --- |
| Each setting: below, at and above its limits, empty, blank, text for a number, case | EC-VAL |
| Name of the setting: case, unknown, empty | EC-VAL, EC-FILE |
| Century window 0, 89, 99, 100, fixed century, × clock year | EC-YY |
| Time given to a date without one | EC-DEF |
| Month and year without a day × both orders × calendar ends | EC-MMM |
| Period as clock separator | EC-PER |
| First weekday × first-week rule × year ends | EC-WEEK |
| Working hours to the minute, 24 hours, one-day and seven-day weeks | EC-WORK |
| Working day of no length; every day a holiday | EC-ZERO, EC-NOWORK |
| File layout: blanks, comments, empty lines, line ends, order, repeated names, no equals sign | EC-FILE |
| Holiday lines: fixed date, single date, rule, feast rule, same day, same name, name that is a number or a known word, other scripts, impossible date | EC-HOL |
| Language × numeric order | EC-MIX |
| Fixed moment × its zone × calendar ends | EC-CLOCK |
| Impossible fixed moment | EC-BADNOW |
| Range given to a repetition without one | EC-RANGE |
| Attempt limit | EC-TRIES |
| Change after first use, refused change, return to the defaults, file against direct setting, erase and define again | `changes.feature` |

Not covered here:

- The moving clock of `SetDate`: only its values are here; its effect is in the older
  configuration family.
- Zone sources in the environment or the host. The keys `TZ` and `Jan1Week1` are refused by the
  current engine (EC-VAL).
- Event lines: `edge-business` and the older families.
- The output setting `Printable` × every form: `value-serialization`.

## Suspected bugs

| Cases | Example | Result | Why it looks wrong |
| --- | --- | --- | --- |
| EC-VAL-039, 053 | `WorkDayBeg ¦ 17:00` | accepted | the day may end when it begins; every later calculation fails |
| EC-VAL-109, 110, 111, 112, 113, 176, 177 | `MaxRecurAttempts ¦ 0` | accepted | the value is not checked |
| EC-VAL-162, 163 | `Encoding ¦ utf-8;latin1` | accepted | a list of wrong shape is taken as one name |
| EC-VAL-186, 191, 213 | `ForceDate ¦ 2041-02-29-00:00:00` | accepted | an impossible moment is stored |
| EC-MMM-027 | `last ¦ Dec 9999` | refused | the last second of the supported range is refused |
| EC-PER-003 | `1 ¦ 2041-10-17 05.06` | 2041-10-17 05:03:36 | two fields with a period are still read as a decimal hour |
| EC-FILE-010 | `DateFormat=US # trailing words ¦ 3/4/2041` | 2041-04-03 00:00:00 | text after the value becomes part of the value, and any value but US means day first |
| EC-CLOCK-011, 014, 015; EC-ZERO-001, 002, 003 | `0001-01-02 00:00:00 ¦ Etc/UTC ¦ yesterday` | the call raises | the call raises instead of reporting a refusal |
| EC-TRIES-003 | `-1 ¦ last day of every month ¦ 2041-01-01 ¦ 2041-03-05` | refused | a meaningless limit is accepted |
| EC-BADNOW-001, 002, 004, 005 | `2041-02-29-00:00:00 ¦ now` | refused | the impossible moment stays in force |
| EC-BADNOW-008 | `2041-10-17-24:00:00 ¦ tomorrow` | 2041-10-18 00:00:00 | now and tomorrow fall on the same day |
| EC-NOWORK-001, 002, 003 | `2041-10-17 12:00:00 ¦ 0:0:0:1:0:0:0 business` | no answer in 10 s | the call does not come back in reasonable time |

In `changes.feature`:

- `PeriodTimeSep` and `Format_MMMYYYY` have no effect, and cannot be taken back, after the
  first text that needs them was read. The order of calls changes the meaning of a date.
- A holiday added after the first look-up of a name stays unknown. The same is true for a name
  that was erased, looked up and defined again.
- A refused `WorkDayBeg` or `WorkDayEnd` that crosses the other end is reported, but the next
  working-time movement does not come back (`@hang`). Other refused values are harmless.

## Choices of the library worth knowing

- blanks and leading zeros around a number are tolerated: EC-VAL-007, EC-VAL-009, EC-VAL-010, EC-VAL-013, EC-VAL-023
- the end of the day is stored as the next midnight: EC-VAL-189
- an empty file name asks for nothing: EC-VAL-200
- a name that is also a number word is not looked up: EC-HOL-012
- the counted-seconds word is the same in every language: EC-MIX-015
