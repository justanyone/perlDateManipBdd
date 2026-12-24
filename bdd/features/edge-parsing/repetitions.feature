@edge-parsing @portable @reference-observed
Feature: Repetitions written in English
  Each row lists the dates inside a short range.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EP-REC Repetitions written in English, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then the dates are "<dates>"

    Examples:
      | case | text | from | to | dates |
      | EP-REC-001 | every day | 2041-02-26 | 2041-03-02 | 2041-02-26, 2041-02-27, 2041-02-28, 2041-03-01, 2041-03-02 |
      | EP-REC-002 | every day | 2040-02-27 | 2040-03-01 | 2040-02-27, 2040-02-28, 2040-02-29, 2040-03-01 |
      | EP-REC-003 | each day | 2041-12-30 | 2042-01-02 | 2041-12-30, 2041-12-31, 2042-01-01, 2042-01-02 |
      | EP-REC-004 | every 2 days | 2041-12-30 | 2042-01-04 | 2041-12-30, 2042-01-01, 2042-01-03 |
      | EP-REC-006 | every 2nd day | 2041-02-27 | 2041-03-05 | 2041-02-27, 2041-03-01, 2041-03-03, 2041-03-05 |
      | EP-REC-007 | every second day | 2041-02-27 | 2041-03-05 | 2041-02-27, 2041-03-01, 2041-03-03, 2041-03-05 |
      | EP-REC-008 | every 10th day | 2041-02-20 | 2041-03-20 | 2041-02-20, 2041-03-02, 2041-03-12 |
      | EP-REC-011 | day | 2041-01-01 | 2041-01-04 | 2041-01-01, 2041-01-02, 2041-01-03, 2041-01-04 |
      | EP-REC-015 | every 1st day | 2041-01-01 | 2041-01-03 | 2041-01-01, 2041-01-02, 2041-01-03 |
      | EP-REC-016 | every 1 day | 2041-01-01 | 2041-01-03 | 2041-01-01, 2041-01-02, 2041-01-03 |
      | EP-REC-021 | every Tuesday in October 2041 | 2041-01-01 | 2041-12-31 | 2041-10-01, 2041-10-08, 2041-10-15, 2041-10-22, 2041-10-29 |
      | EP-REC-022 | every Tuesday of every month | 2041-10-01 | 2041-10-31 | 2041-10-01, 2041-10-08, 2041-10-15, 2041-10-22, 2041-10-29 |
      | EP-REC-023 | every Tuesday of October 2041 | 2041-01-01 | 2041-12-31 | 2041-10-01, 2041-10-08, 2041-10-15, 2041-10-22, 2041-10-29 |
      | EP-REC-025 | every 5th Tuesday of every month | 2041-09-01 | 2041-12-31 | 2041-10-29, 2041-12-31 |
      | EP-REC-026 | 5th Tuesday of every month | 2041-09-01 | 2041-12-31 | 2041-10-29, 2041-12-31 |
      | EP-REC-027 | 5th Tuesday in every month | 2041-09-01 | 2041-12-31 | 2041-10-29, 2041-12-31 |
      | EP-REC-028 | fifth Tuesday of every month | 2041-09-01 | 2041-12-31 | 2041-10-29, 2041-12-31 |
      | EP-REC-029 | last Tuesday of every month | 2041-09-01 | 2041-12-31 | 2041-09-24, 2041-10-29, 2041-11-26, 2041-12-31 |
      | EP-REC-030 | last Tuesday of each month | 2041-09-01 | 2041-12-31 | 2041-09-24, 2041-10-29, 2041-11-26, 2041-12-31 |
      | EP-REC-031 | 1st Tuesday of every month | 2041-09-01 | 2041-12-31 | 2041-09-03, 2041-10-01, 2041-11-05, 2041-12-03 |
      | EP-REC-033 | Tuesday of every month | 2041-09-01 | 2041-10-31 | 2041-09-03, 2041-09-10, 2041-09-17, 2041-09-24, 2041-10-01, 2041-10-08, 2041-10-15, 2041-10-22, 2041-10-29 |
      | EP-REC-034 | last day of every month | 2039-12-31 | 2040-04-01 | 2039-12-31, 2040-01-31, 2040-02-29, 2040-03-31 |
      | EP-REC-035 | last day of each month | 2041-01-01 | 2041-04-01 | 2041-01-31, 2041-02-28, 2041-03-31 |
      | EP-REC-037 | 31st day of every month | 2041-01-01 | 2041-06-01 | 2041-01-31, 2041-03-31, 2041-05-31 |
      | EP-REC-038 | 30th day of every month | 2041-01-01 | 2041-04-30 | 2041-01-30, 2041-03-30, 2041-04-30 |
      | EP-REC-039 | 29th day of every month | 2040-01-01 | 2040-04-01 | 2040-01-29, 2040-02-29, 2040-03-29 |
      | EP-REC-040 | 1st day of every month | 2041-01-01 | 2041-04-01 | 2041-01-01, 2041-02-01, 2041-03-01, 2041-04-01 |
      | EP-REC-043 | every 1st Tuesday of October 2041 | 2041-01-01 | 2041-12-31 | 2041-10-01 |
      | EP-REC-044 | 1st Tuesday of October 2041 | 2041-01-01 | 2041-12-31 | 2041-10-01 |
      | EP-REC-053 | EVERY DAY | 2041-01-01 | 2041-01-03 | 2041-01-01, 2041-01-02, 2041-01-03 |
      | EP-REC-054 | Every day | 2041-01-01 | 2041-01-03 | 2041-01-01, 2041-01-02, 2041-01-03 |
      | EP-REC-055 | every  day | 2041-01-01 | 2041-01-03 | 2041-01-01, 2041-01-02, 2041-01-03 |
      | EP-REC-058 | every day{U+0020} | 2041-01-01 | 2041-01-03 | 2041-01-01, 2041-01-02, 2041-01-03 |
      | EP-REC-059 | every 13th day | 2041-01-01 | 2041-02-01 | 2041-01-01, 2041-01-14, 2041-01-27 |
      | EP-REC-060 | every 31st day | 2041-01-01 | 2041-03-10 | 2041-01-01, 2041-02-01, 2041-03-04 |
      | EP-REC-061 | every 32nd day | 2041-01-01 | 2041-03-10 | 2041-01-01, 2041-02-02, 2041-03-06 |
      | EP-REC-062 | every 100 days | 2041-01-01 | 2041-12-31 | 2041-01-01, 2041-04-11, 2041-07-20, 2041-10-28 |
      | EP-REC-063 | every third day | 2041-12-30 | 2042-01-06 | 2041-12-30, 2042-01-02, 2042-01-05 |
      | EP-REC-064 | 2nd day of every month | 2041-02-02 | 2041-04-02 | 2041-02-02, 2041-03-02, 2041-04-02 |
      | EP-REC-066 | every day | 2041-01-01 | 2041-01-01 | 2041-01-01 |

  @observed-compatibility
  Scenario Outline: EP-REC Repetitions written in English - readings that differ from plain expectation (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then it is refused

    Examples:
      | case | text | from | to | note |
      | EP-REC-005 | every other day | 2041-12-30 | 2042-01-04 | this wording is not known |
      | EP-REC-009 | every week | 2041-02-20 | 2041-03-10 | this wording is not known |
      | EP-REC-036 | 31st of every month | 2041-01-01 | 2041-06-01 | this wording is not known |

  Scenario Outline: EP-REC Repetitions written in English (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then it is refused

    Examples:
      | case | text | from | to |
      | EP-REC-010 | every | 2041-01-01 | 2041-03-31 |
      | EP-REC-012 | daily | 2041-01-01 | 2041-01-04 |
      | EP-REC-013 | weekly | 2041-01-01 | 2041-01-31 |
      | EP-REC-017 | every month | 2041-01-31 | 2041-05-31 |
      | EP-REC-018 | every year | 2040-02-29 | 2044-02-29 |
      | EP-REC-019 | every hour | 2041-01-01 | 2041-01-01 03:00:00 |
      | EP-REC-024 | every Tuesday in 2041 | 2041-12-01 | 2041-12-31 |
      | EP-REC-032 | 6th Tuesday of every month | 2041-09-01 | 2041-12-31 |
      | EP-REC-041 | 32nd day of every month | 2041-01-01 | 2041-04-01 |
      | EP-REC-042 | every 31st | 2041-01-01 | 2041-04-01 |
      | EP-REC-045 | every 2nd month | 2041-01-01 | 2041-07-01 |
      | EP-REC-046 | every 2 months | 2041-01-01 | 2041-07-01 |
      | EP-REC-047 | every 2 weeks | 2041-01-01 | 2041-02-01 |
      | EP-REC-048 | every 2 years | 2041-01-01 | 2045-02-01 |
      | EP-REC-049 | every 2 weeks on Tuesday | 2041-01-01 | 2041-02-01 |
      | EP-REC-050 | every weekday | 2041-01-01 | 2041-01-08 |
      | EP-REC-051 | every business day | 2041-01-01 | 2041-01-08 |
      | EP-REC-052 | every Tuesday and Thursday | 2041-10-01 | 2041-10-10 |
      | EP-REC-056 | every tag | 2041-01-01 | 2041-01-03 |
      | EP-REC-057 | every day at 5pm | 2041-01-01 | 2041-01-03 |

  @suspected-bug
  Scenario Outline: EP-REC Repetitions written in English - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then the dates are "<dates>"

    Examples:
      | case | text | from | to | dates | note |
      | EP-REC-014 | every 0 days | 2041-01-01 | 2041-01-04 | 2041-01-01, 2041-01-02, 2041-01-03, 2041-01-04 | an interval of zero is read as one |

  @suspected-bug
  Scenario Outline: EP-REC Repetitions written in English - suspected defects (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then it is refused

    Examples:
      | case | text | from | to | note |
      | EP-REC-020 | every Tuesday | 2041-10-01 | 2041-10-31 | a weekday without a month is refused although {U+0022}every day{U+0022} is known; expected 2041-10-01, 2041-10-08, 2041-10-15, 2041-10-22, 2041-10-29 |

  Scenario Outline: EP-REC Repetitions written in English (no dates), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then there are no dates

    Examples:
      | case | text | from | to |
      | EP-REC-065 | every day | 2041-01-02 | 2041-01-01 |
