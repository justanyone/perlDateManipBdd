# edge-format

Writing dates and durations with patterns.

Features: `bdd/features/edge-format/` (461 rows, all portable).
Steps `bdd/steps/edge_format.py` (shared sentences in `bdd/steps/edge_text_common.py`),
adapter `adapters/perl/ops/edge-format.pl` (shared code in `edge-text-lib.pl`).
Each scenario is one session with a fixed clock. A session runs in a child process that is
stopped at its time limit: 60 s, or 10 s where the scenario says so.

Run: `BDD_JOBS=8 bdd/remote.sh HOST SLOT test_edge_format.py -q`.

Case ids are `<group>-<number>`; a group is one or more outlines of the named file. Tags:
`@suspected-bug` (the result disagrees with an independent expectation, given in the
`note` column), `@hang` (no answer in the time limit), `@observed-compatibility` (a choice
of the library that a plain reading would not predict).

## Public API map

`Date::printf`; `Delta::printf`; setting `Use_POSIX_Printf`.

## Partitions

| Partition | Covered by |
| --- | --- |
| Every directive × first and last year, one-digit fields, midnight, noon, 12-hour edges, last second, leap day | EF-DIR |
| Week and week-year fields × fourteen kinds of year × both year ends | EF-WK |
| Directives with their common Unix meaning, same limits | EF-POSIX |
| Offset, zone name, counted seconds × half and quarter hour zones × summer, winter, both passes of a repeated hour | EF-ZONE |
| Zone typed in the text | EF-TEXTZONE |
| Literal text, doubled percent, unknown directive, lone percent at the end, line ends, other scripts, long patterns | EF-LIT |
| Form that changes with the distance from the clock (six-month edges) | EF-LS |
| Order of numeric fields after a change of numeric order | EF-ORDER |
| Duration fields: sign, width, padding, precision, sums over unit ranges, business kind | EF-DUR |
| Writing in 16 languages | edge-language, group OUT |
| Unset value, list and scalar results | `perl_features/edge-parsing/native.feature` |

Not covered here: every directive × every zone; week rules other than the default
(edge-config EC-WEEK); extended date directives in groups beyond the rows of EF-LIT.

## Independent check

Expected texts were computed with Python (`strftime`, `isocalendar`, `zoneinfo`).

## Suspected bugs

| Cases | Example | Result | Why it looks wrong |
| --- | --- | --- | --- |
| EF-DIR-007, 130, 149 | `0001-01-02 00:00:00 ¦ %y` |  1 | the last two digits of a one-digit year are padded with a blank |
| EF-WK-001, 027, 028, 034, 038, 039 | `2016-01-01 ¦ %G %W / %L %U / %J` | 2015 53 / 2015 53 / 2015-W53-5 | both halves of one Sunday-based week must have the same number |
| EF-POSIX-001 | `0001-01-02 00:00:00 ¦ %C` | no answer in 10 s | the call does not come back in reasonable time |
| EF-POSIX-002 | `0100-01-01 00:00:00 ¦ %C` | 10 | the century of a year below 1000 is not padded |
| EF-POSIX-019, 024 | `0001-01-02 00:00:00 ¦ %g` | 0g | the two digits of a one-digit year are not padded with 0 |
| EF-POSIX-030, 032, 037, 039 | `2041-01-01 00:00:00 ¦ %U` | 52 | days before the first week belong to week 00 |
| EF-POSIX-034, 035, 041 | `2040-12-31 00:00:00 ¦ %U` | 01 | the last days of the year keep counting in the same year |
| EF-ZONE-028, 029, 030, 031, 032, 033 | `Etc/GMT+12 ¦ 2041-07-15 12:00:00 ¦ %z %Z` | +1200 GMT+12 | the sign of Etc/GMT names is reversed |
| EF-LIT-022, 026 | `2041-10-17 05:06:07 ¦ %Y0` | 2041 | a final 0 disappears |

## Choices of the library worth knowing

- the library documents 7 for Sunday in this mode too: EF-POSIX-049
- the zone text is written back as it was typed: EF-TEXTZONE-003, EF-TEXTZONE-004
