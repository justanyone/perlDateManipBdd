@edge-format @portable @reference-observed
Feature: Directives with their common Unix meaning
  The expected text was computed apart from the library.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  @hang @suspected-bug
  Scenario Outline: EF-POSIX The common Unix meaning of a directive at its limits - calls that do not come back (no result), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    And the setting "Use_POSIX_Printf" is "1"
    And at most 10 seconds are allowed for a call
    When I write "<date>" with the pattern "<pattern>"
    Then it gives no result

    Examples:
      | case | date | pattern | note |
      | EF-POSIX-001 | 0001-01-02 00:00:00 | %C | the call does not come back in reasonable time |

  @suspected-bug
  Scenario Outline: EF-POSIX The common Unix meaning of a directive at its limits - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    And the setting "Use_POSIX_Printf" is "1"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written | note |
      | EF-POSIX-002 | 0100-01-01 00:00:00 | %C | 10 | the century of a year below 1000 is not padded; expected 01 |
      | EF-POSIX-019 | 0001-01-02 00:00:00 | %g | 0g | the two digits of a one-digit year are not padded with 0; expected 01 |
      | EF-POSIX-024 | 0001-01-02 00:00:00 | %y | {U+0020}1 | the two digits of a one-digit year are not padded with 0; expected 01 |
      | EF-POSIX-030 | 2041-01-01 00:00:00 | %U | 52 | days before the first week belong to week 00; expected 00 |
      | EF-POSIX-032 | 2039-01-01 00:00:00 | %U | 52 | days before the first week belong to week 00; expected 00 |
      | EF-POSIX-034 | 2040-12-31 00:00:00 | %U | 01 | the last days of the year keep counting in the same year; expected 53 |
      | EF-POSIX-035 | 2000-12-31 00:00:00 | %U | 01 | the last days of the year keep counting in the same year; expected 53 |
      | EF-POSIX-037 | 2041-01-01 00:00:00 | %W | 52 | days before the first week belong to week 00; expected 00 |
      | EF-POSIX-039 | 2040-01-01 00:00:00 | %W | 52 | days before the first week belong to week 00; expected 00 |
      | EF-POSIX-041 | 2040-12-31 00:00:00 | %W | 01 | the last days of the year keep counting in the same year; expected 53 |

  Scenario Outline: EF-POSIX The common Unix meaning of a directive at its limits, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    And the setting "Use_POSIX_Printf" is "1"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written |
      | EF-POSIX-003 | 1999-12-31 13:00:00 | %C | 19 |
      | EF-POSIX-004 | 2000-02-29 12:00:01 | %C | 20 |
      | EF-POSIX-005 | 9999-12-31 00:00:00 | %C | 99 |
      | EF-POSIX-006 | 0001-01-02 00:00:00 | %F | 0001-01-02 |
      | EF-POSIX-007 | 2041-09-09 09:09:09 | %F | 2041-09-09 |
      | EF-POSIX-008 | 9999-12-31 00:00:00 | %F | 9999-12-31 |
      | EF-POSIX-009 | 1970-01-01 00:00:00 | %l | 12 |
      | EF-POSIX-010 | 2000-12-31 00:59:59 | %l | 12 |
      | EF-POSIX-011 | 1900-03-01 01:00:00 | %l | {U+0020}1 |
      | EF-POSIX-012 | 2000-02-29 12:00:01 | %l | 12 |
      | EF-POSIX-013 | 1999-12-31 13:00:00 | %l | {U+0020}1 |
      | EF-POSIX-014 | 0099-12-31 23:59:59 | %l | 11 |
      | EF-POSIX-015 | 1970-01-01 00:00:00 | %P | am |
      | EF-POSIX-016 | 1899-12-31 11:59:59 | %P | am |
      | EF-POSIX-017 | 2000-02-29 12:00:01 | %P | pm |
      | EF-POSIX-018 | 0099-12-31 23:59:59 | %P | pm |
      | EF-POSIX-020 | 1999-12-31 13:00:00 | %g | 99 |
      | EF-POSIX-021 | 2039-01-01 00:00:00 | %g | 38 |
      | EF-POSIX-022 | 2040-12-31 00:00:00 | %g | 41 |
      | EF-POSIX-023 | 9999-12-31 00:00:00 | %g | 99 |
      | EF-POSIX-025 | 1000-01-01 00:30:00 | %y | 00 |
      | EF-POSIX-026 | 2000-02-29 12:00:01 | %y | 00 |
      | EF-POSIX-027 | 1999-12-31 13:00:00 | %G | 1999 |
      | EF-POSIX-028 | 2039-01-01 00:00:00 | %G | 2038 |
      | EF-POSIX-029 | 2040-12-31 00:00:00 | %G | 2041 |
      | EF-POSIX-031 | 2041-01-06 00:00:00 | %U | 01 |
      | EF-POSIX-033 | 2039-01-02 00:00:00 | %U | 01 |
      | EF-POSIX-036 | 1999-12-31 13:00:00 | %U | 52 |
      | EF-POSIX-038 | 2041-01-07 00:00:00 | %W | 01 |
      | EF-POSIX-040 | 2040-01-02 00:00:00 | %W | 01 |
      | EF-POSIX-042 | 2000-12-31 00:00:00 | %W | 52 |
      | EF-POSIX-043 | 1999-12-31 13:00:00 | %W | 52 |
      | EF-POSIX-044 | 2041-01-01 00:00:00 | %V | 01 |
      | EF-POSIX-045 | 2039-01-01 00:00:00 | %V | 52 |
      | EF-POSIX-046 | 2041-01-01 00:00:00 | %u | 2 |
      | EF-POSIX-047 | 2041-01-06 00:00:00 | %u | 7 |
      | EF-POSIX-048 | 2041-01-01 00:00:00 | %w | 2 |

  @observed-compatibility
  Scenario Outline: EF-POSIX The common Unix meaning of a directive at its limits - readings that differ from plain expectation, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    And the setting "Use_POSIX_Printf" is "1"
    When I write "<date>" with the pattern "<pattern>"
    Then the written text is "<written>"

    Examples:
      | case | date | pattern | written | note |
      | EF-POSIX-049 | 2041-01-06 00:00:00 | %w | 7 | the library documents 7 for Sunday in this mode too |
