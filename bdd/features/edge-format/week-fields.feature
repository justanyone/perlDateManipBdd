@edge-format @portable @reference-observed
Feature: Week fields at the ends of a year
  The fourteen kinds of year: each first weekday, common and leap.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  @suspected-bug
  Scenario Outline: EF-WK Week fields at both ends of each of the fourteen kinds of year - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written | note |
      | EF-WK-001 | 2016-01-01 | %G %W / %L %U / %J | 2015 53 / 2015 53 / 2015-W53-5 | both halves of one Sunday-based week must have the same number; expected 2015 53 / 2015 52 / 2015-W53-5 |
      | EF-WK-027 | 2025-12-31 | %G %W / %L %U / %J | 2026 01 / 2026 01 / 2026-W01-3 | both halves of one Sunday-based week must have the same number; expected 2026 01 / 2025 53 / 2026-W01-3 |
      | EF-WK-028 | 2026-01-01 | %G %W / %L %U / %J | 2026 01 / 2025 52 / 2026-W01-4 | both halves of one Sunday-based week must have the same number; expected 2026 01 / 2025 53 / 2026-W01-4 |
      | EF-WK-034 | 2032-01-01 | %G %W / %L %U / %J | 2032 01 / 2031 52 / 2032-W01-4 | both halves of one Sunday-based week must have the same number; expected 2032 01 / 2031 53 / 2032-W01-4 |
      | EF-WK-038 | 2036-12-29 | %G %W / %L %U / %J | 2037 01 / 2037 01 / 2037-W01-1 | both halves of one Sunday-based week must have the same number; expected 2037 01 / 2036 53 / 2037-W01-1 |
      | EF-WK-039 | 2036-12-31 | %G %W / %L %U / %J | 2037 01 / 2037 01 / 2037-W01-3 | both halves of one Sunday-based week must have the same number; expected 2037 01 / 2036 53 / 2037-W01-3 |

  Scenario Outline: EF-WK Week fields at both ends of each of the fourteen kinds of year, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written |
      | EF-WK-002 | 2016-01-07 | %G %W / %L %U / %J | 2016 01 / 2016 01 / 2016-W01-4 |
      | EF-WK-003 | 2016-12-31 | %G %W / %L %U / %J | 2016 52 / 2016 52 / 2016-W52-6 |
      | EF-WK-004 | 2017-01-01 | %G %W / %L %U / %J | 2016 52 / 2017 01 / 2016-W52-7 |
      | EF-WK-005 | 2017-01-07 | %G %W / %L %U / %J | 2017 01 / 2017 01 / 2017-W01-6 |
      | EF-WK-006 | 2017-12-31 | %G %W / %L %U / %J | 2017 52 / 2018 01 / 2017-W52-7 |
      | EF-WK-007 | 2018-01-01 | %G %W / %L %U / %J | 2018 01 / 2018 01 / 2018-W01-1 |
      | EF-WK-008 | 2018-01-07 | %G %W / %L %U / %J | 2018 01 / 2018 02 / 2018-W01-7 |
      | EF-WK-009 | 2018-12-31 | %G %W / %L %U / %J | 2019 01 / 2019 01 / 2019-W01-1 |
      | EF-WK-010 | 2019-01-01 | %G %W / %L %U / %J | 2019 01 / 2019 01 / 2019-W01-2 |
      | EF-WK-011 | 2019-12-29 | %G %W / %L %U / %J | 2019 52 / 2020 01 / 2019-W52-7 |
      | EF-WK-012 | 2019-12-31 | %G %W / %L %U / %J | 2020 01 / 2020 01 / 2020-W01-2 |
      | EF-WK-013 | 2020-01-01 | %G %W / %L %U / %J | 2020 01 / 2020 01 / 2020-W01-3 |
      | EF-WK-014 | 2020-01-07 | %G %W / %L %U / %J | 2020 02 / 2020 02 / 2020-W02-2 |
      | EF-WK-015 | 2020-12-31 | %G %W / %L %U / %J | 2020 53 / 2020 53 / 2020-W53-4 |
      | EF-WK-016 | 2021-01-01 | %G %W / %L %U / %J | 2020 53 / 2020 53 / 2020-W53-5 |
      | EF-WK-017 | 2021-01-07 | %G %W / %L %U / %J | 2021 01 / 2021 01 / 2021-W01-4 |
      | EF-WK-018 | 2021-12-31 | %G %W / %L %U / %J | 2021 52 / 2021 52 / 2021-W52-5 |
      | EF-WK-019 | 2022-01-01 | %G %W / %L %U / %J | 2021 52 / 2021 52 / 2021-W52-6 |
      | EF-WK-020 | 2022-12-29 | %G %W / %L %U / %J | 2022 52 / 2022 52 / 2022-W52-4 |
      | EF-WK-021 | 2022-12-31 | %G %W / %L %U / %J | 2022 52 / 2022 52 / 2022-W52-6 |
      | EF-WK-022 | 2024-01-01 | %G %W / %L %U / %J | 2024 01 / 2024 01 / 2024-W01-1 |
      | EF-WK-023 | 2024-01-07 | %G %W / %L %U / %J | 2024 01 / 2024 02 / 2024-W01-7 |
      | EF-WK-024 | 2024-12-31 | %G %W / %L %U / %J | 2025 01 / 2025 01 / 2025-W01-2 |
      | EF-WK-025 | 2025-01-01 | %G %W / %L %U / %J | 2025 01 / 2025 01 / 2025-W01-3 |
      | EF-WK-026 | 2025-01-07 | %G %W / %L %U / %J | 2025 02 / 2025 02 / 2025-W02-2 |
      | EF-WK-029 | 2026-12-29 | %G %W / %L %U / %J | 2026 53 / 2026 52 / 2026-W53-2 |
      | EF-WK-030 | 2026-12-31 | %G %W / %L %U / %J | 2026 53 / 2026 52 / 2026-W53-4 |
      | EF-WK-031 | 2028-01-01 | %G %W / %L %U / %J | 2027 52 / 2027 52 / 2027-W52-6 |
      | EF-WK-032 | 2028-12-29 | %G %W / %L %U / %J | 2028 52 / 2028 52 / 2028-W52-5 |
      | EF-WK-033 | 2028-12-31 | %G %W / %L %U / %J | 2028 52 / 2029 01 / 2028-W52-7 |
      | EF-WK-035 | 2032-12-29 | %G %W / %L %U / %J | 2032 53 / 2032 52 / 2032-W53-3 |
      | EF-WK-036 | 2032-12-31 | %G %W / %L %U / %J | 2032 53 / 2032 52 / 2032-W53-5 |
      | EF-WK-037 | 2036-01-01 | %G %W / %L %U / %J | 2036 01 / 2036 01 / 2036-W01-2 |
      | EF-WK-040 | 2040-01-01 | %G %W / %L %U / %J | 2039 52 / 2040 01 / 2039-W52-7 |
      | EF-WK-041 | 2040-01-07 | %G %W / %L %U / %J | 2040 01 / 2040 01 / 2040-W01-6 |
      | EF-WK-042 | 2040-12-31 | %G %W / %L %U / %J | 2041 01 / 2041 01 / 2041-W01-1 |
