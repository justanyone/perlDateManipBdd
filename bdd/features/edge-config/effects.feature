@edge-config @portable @reference-observed
Feature: What a setting changes, at its edges
  Century rule, default time, month and year without day, period separator, week rules, repetition range.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EC-YY The century rule at each edge of its window, case <case>
    Given the clock stands at "<clock>" in zone "Etc/UTC"
    And the setting "YYtoYYYY" is "<rule>"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | clock | rule | text | result |
      | EC-YY-001 | 2041-06-15 12:00:00 | 0 | 3/4/41 | 2041-03-04 00:00:00 |
      | EC-YY-002 | 2041-06-15 12:00:00 | 0 | 3/4/40 | 2140-03-04 00:00:00 |
      | EC-YY-003 | 2041-06-15 12:00:00 | 1 | 3/4/40 | 2040-03-04 00:00:00 |
      | EC-YY-004 | 2041-06-15 12:00:00 | 1 | 3/4/39 | 2139-03-04 00:00:00 |
      | EC-YY-005 | 2041-06-15 12:00:00 | 99 | 3/4/42 | 1942-03-04 00:00:00 |
      | EC-YY-006 | 2041-06-15 12:00:00 | 99 | 3/4/41 | 2041-03-04 00:00:00 |
      | EC-YY-007 | 2041-06-15 12:00:00 | 100 | 3/4/41 | 1941-03-04 00:00:00 |
      | EC-YY-008 | 2041-06-15 12:00:00 | 100 | 3/4/40 | 2040-03-04 00:00:00 |
      | EC-YY-009 | 2041-06-15 12:00:00 | c0000 | 3/4/41 | 0041-03-04 00:00:00 |
      | EC-YY-010 | 2041-06-15 12:00:00 | c9999 | 3/4/99 | 9999-03-04 00:00:00 |
      | EC-YY-011 | 2041-06-15 12:00:00 | c1941 | 3/4/40 | 2040-03-04 00:00:00 |
      | EC-YY-012 | 2041-06-15 12:00:00 | c1941 | 3/4/41 | 1941-03-04 00:00:00 |
      | EC-YY-013 | 2041-06-15 12:00:00 | c00 | 3/4/41 | 0041-03-04 00:00:00 |
      | EC-YY-014 | 2041-06-15 12:00:00 | c99 | 3/4/41 | 9941-03-04 00:00:00 |

  Scenario Outline: EC-DEF The time given to a date that has none, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    And the setting "DefaultTime" is "<default>"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | default | text | result |
      | EC-DEF-001 | midnight | October 17 2041 | 2041-10-17 00:00:00 |
      | EC-DEF-002 | curr | October 17 2041 | 2041-10-17 10:20:30 |
      | EC-DEF-003 | midnight | 10/17/2041 | 2041-10-17 00:00:00 |
      | EC-DEF-004 | curr | 10/17/2041 | 2041-10-17 10:20:30 |
      | EC-DEF-005 | midnight | Thursday October 17 2041 | 2041-10-17 00:00:00 |
      | EC-DEF-006 | curr | Thursday October 17 2041 | 2041-10-17 10:20:30 |
      | EC-DEF-007 | midnight | tomorrow | 2040-02-29 00:00:00 |
      | EC-DEF-008 | curr | tomorrow | 2040-02-29 10:20:30 |
      | EC-DEF-009 | midnight | next week | 2040-03-06 00:00:00 |
      | EC-DEF-010 | curr | next week | 2040-03-06 10:20:30 |
      | EC-DEF-011 | midnight | Friday | 2040-03-02 00:00:00 |
      | EC-DEF-012 | curr | Friday | 2040-03-02 10:20:30 |
      | EC-DEF-013 | midnight | last Friday in October 2041 | 2041-10-25 00:00:00 |
      | EC-DEF-014 | curr | last Friday in October 2041 | 2041-10-25 10:20:30 |
      | EC-DEF-015 | midnight | 15th | 2040-02-15 00:00:00 |
      | EC-DEF-016 | curr | 15th | 2040-02-15 10:20:30 |
      | EC-DEF-017 | curr | October 17 2041 noon | 2041-10-17 12:00:00 |
      | EC-DEF-018 | curr | tomorrow at 5pm | 2040-02-29 17:00:00 |
      | EC-DEF-019 | curr | 2041-10-17 | 2041-10-17 00:00:00 |
      | EC-DEF-020 | curr | 20411017 | 2041-10-17 00:00:00 |
      | EC-DEF-021 | curr | 2041-290 | 2041-10-17 00:00:00 |
      | EC-DEF-022 | curr | 2041-W42-4 | 2041-10-17 00:00:00 |
      | EC-DEF-023 | curr | in 1 day | 2040-02-29 10:20:30 |

  Scenario Outline: EC-MMM A month and a year without a day, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    And the setting "Format_MMMYYYY" is "<mode>"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | mode | text | result |
      | EC-MMM-001 | first | February 2040 | 2040-02-01 00:00:00 |
      | EC-MMM-002 | last | February 2040 | 2040-02-29 23:59:59 |
      | EC-MMM-003 | first | February 2041 | 2041-02-01 00:00:00 |
      | EC-MMM-004 | last | February 2041 | 2041-02-28 23:59:59 |
      | EC-MMM-005 | first | February 2100 | 2100-02-01 00:00:00 |
      | EC-MMM-006 | last | February 2100 | 2100-02-28 23:59:59 |
      | EC-MMM-007 | first | April 2041 | 2041-04-01 00:00:00 |
      | EC-MMM-008 | last | April 2041 | 2041-04-30 23:59:59 |
      | EC-MMM-009 | first | December 2041 | 2041-12-01 00:00:00 |
      | EC-MMM-010 | last | December 2041 | 2041-12-31 23:59:59 |
      | EC-MMM-011 | first | January 2042 | 2042-01-01 00:00:00 |
      | EC-MMM-012 | last | January 2042 | 2042-01-31 23:59:59 |
      | EC-MMM-013 | first | 2041 Feb | 2041-02-01 00:00:00 |
      | EC-MMM-014 | last | 2041 Feb | 2041-02-28 23:59:59 |
      | EC-MMM-016 | first | Feb 17 2041 | 2041-02-17 00:00:00 |
      | EC-MMM-017 | last | Feb 2041 5pm | 2041-02-28 17:00:00 |
      | EC-MMM-018 | first | Feb-2041 | 2041-02-01 00:00:00 |
      | EC-MMM-019 | first | Feb/2041 | 2041-02-01 00:00:00 |
      | EC-MMM-021 | last | FEBRUARY 2041 | 2041-02-28 23:59:59 |
      | EC-MMM-022 | {nothing} | Feb 2041 | 2041-02-20 00:00:00 |
      | EC-MMM-026 | first | Feb 0099 | 0099-02-01 00:00:00 |

  Scenario Outline: EC-MMM A month and a year without a day (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    And the setting "Format_MMMYYYY" is "<mode>"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | mode | text |
      | EC-MMM-015 | first | Feb 41 |
      | EC-MMM-020 | first | 2/2041 |
      | EC-MMM-023 | {nothing} | Feb 3041 |
      | EC-MMM-024 | {nothing} | Feb 3141 |
      | EC-MMM-025 | {nothing} | 2041 Feb |

  @suspected-bug
  Scenario Outline: EC-MMM A month and a year without a day - suspected defects (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    And the setting "Format_MMMYYYY" is "<mode>"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | mode | text | note |
      | EC-MMM-027 | last | Dec 9999 | the last second of the supported range is refused |

  Scenario Outline: EC-PER A period between hours and minutes (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    And the setting "PeriodTimeSep" is "<period>"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | period | text |
      | EC-PER-001 | 0 | 2041-10-17 05.06.07 |
      | EC-PER-007 | 1 | 2041-10-17 05.06:07 |

  Scenario Outline: EC-PER A period between hours and minutes, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    And the setting "PeriodTimeSep" is "<period>"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | period | text | result |
      | EC-PER-002 | 1 | 2041-10-17 05.06.07 | 2041-10-17 05:06:07 |
      | EC-PER-004 | 0 | 2041-10-17 05.06 | 2041-10-17 05:03:36 |
      | EC-PER-005 | 1 | 2041-10-17 5.06 pm | 2041-10-17 17:06:00 |
      | EC-PER-006 | 1 | 2041-10-17 05:06.07 | 2041-10-17 05:06:04 |
      | EC-PER-008 | 1 | 05.06.07 | 2040-02-28 05:06:07 |
      | EC-PER-009 | 0 | 05.06.07 | 2007-05-06 00:00:00 |
      | EC-PER-010 | 1 | 10.17.2041 | 2040-02-28 10:17:12 |
      | EC-PER-011 | 0 | 10.17.2041 | 2041-10-17 00:00:00 |
      | EC-PER-012 | 1 | 23.59.59 | 2040-02-28 23:59:59 |
      | EC-PER-013 | 1 | 23.59.60 | 2040-02-28 23:59:36 |
      | EC-PER-014 | 1 | 2041-10-17 05.06.07.5 | 2041-10-17 05:06:07 |
      | EC-PER-015 | 1 | 2041-10-17T05.5 | 2041-10-17 05:30:00 |
      | EC-PER-016 | 1 | October 17 2041 5.06.07 | 2041-10-17 05:06:07 |

  @suspected-bug
  Scenario Outline: EC-PER A period between hours and minutes - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    And the setting "PeriodTimeSep" is "<period>"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | period | text | result | note |
      | EC-PER-003 | 1 | 2041-10-17 05.06 | 2041-10-17 05:03:36 | two fields with a period are still read as a decimal hour; expected 2041-10-17 05:06:00 |

  Scenario Outline: EC-WEEK Which date a numbered week holds, for each start of the week and of the year, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    And the setting "FirstDay" is "<first>"
    And the setting "Week1ofYear" is "<rule>"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | first | rule | text | result |
      | EC-WEEK-001 | 1 | jan4 | Sunday week 10 in 2039 | 2039-03-13 00:00:00 |
      | EC-WEEK-002 | 1 | dow4 | Sunday week 10 in 2039 | 2039-03-13 00:00:00 |
      | EC-WEEK-003 | 6 | jan1 | Wednesday week 1 in 2039 | 2039-01-05 00:00:00 |
      | EC-WEEK-004 | 6 | jan7 | Wednesday week 1 in 2039 | 2039-01-05 00:00:00 |
      | EC-WEEK-005 | 6 | dow1 | Wednesday week 1 in 2039 | 2039-01-05 00:00:00 |
      | EC-WEEK-006 | 6 | dow7 | Wednesday week 1 in 2039 | 2039-01-05 00:00:00 |
      | EC-WEEK-007 | 6 | firstday | Wednesday week 1 in 2039 | 2039-01-05 00:00:00 |
      | EC-WEEK-008 | 7 | jan4 | Saturday week 10 in 2039 | 2039-03-12 00:00:00 |
      | EC-WEEK-009 | 7 | dow4 | Saturday week 10 in 2039 | 2039-03-12 00:00:00 |
      | EC-WEEK-010 | 1 | jan1 | Saturday week 1 in 2040 | 2039-12-31 00:00:00 |
      | EC-WEEK-011 | 1 | jan7 | Saturday week 1 in 2040 | 2040-01-07 00:00:00 |
      | EC-WEEK-012 | 1 | dow1 | Saturday week 1 in 2040 | 2040-01-07 00:00:00 |
      | EC-WEEK-013 | 1 | dow7 | Saturday week 1 in 2040 | 2039-12-31 00:00:00 |
      | EC-WEEK-014 | 1 | firstday | Saturday week 1 in 2040 | 2040-01-07 00:00:00 |
      | EC-WEEK-015 | 6 | jan4 | Saturday week 10 in 2040 | 2040-03-03 00:00:00 |
      | EC-WEEK-016 | 6 | dow4 | Saturday week 10 in 2040 | 2040-03-03 00:00:00 |
      | EC-WEEK-017 | 7 | jan1 | Friday week 1 in 2040 | 2040-01-06 00:00:00 |
      | EC-WEEK-018 | 7 | jan7 | Friday week 1 in 2040 | 2040-01-06 00:00:00 |
      | EC-WEEK-019 | 7 | dow1 | Friday week 1 in 2040 | 2040-01-06 00:00:00 |
      | EC-WEEK-020 | 7 | dow7 | Friday week 1 in 2040 | 2040-01-06 00:00:00 |
      | EC-WEEK-021 | 7 | firstday | Friday week 1 in 2040 | 2040-01-06 00:00:00 |
      | EC-WEEK-022 | 1 | jan4 | Tuesday week 10 in 2041 | 2041-03-05 00:00:00 |
      | EC-WEEK-023 | 1 | dow4 | Tuesday week 10 in 2041 | 2041-03-05 00:00:00 |
      | EC-WEEK-024 | 6 | jan1 | Friday week 1 in 2041 | 2041-01-04 00:00:00 |
      | EC-WEEK-025 | 6 | jan7 | Friday week 1 in 2041 | 2041-01-11 00:00:00 |
      | EC-WEEK-026 | 6 | dow1 | Friday week 1 in 2041 | 2041-01-11 00:00:00 |
      | EC-WEEK-027 | 6 | dow7 | Friday week 1 in 2041 | 2041-01-11 00:00:00 |
      | EC-WEEK-028 | 6 | firstday | Friday week 1 in 2041 | 2041-01-11 00:00:00 |
      | EC-WEEK-029 | 7 | jan4 | Monday week 10 in 2041 | 2041-03-04 00:00:00 |
      | EC-WEEK-030 | 7 | dow4 | Monday week 10 in 2041 | 2041-03-04 00:00:00 |
      | EC-WEEK-031 | 1 | jan1 | Monday week 1 in 2042 | 2041-12-30 00:00:00 |
      | EC-WEEK-032 | 1 | jan7 | Monday week 1 in 2042 | 2042-01-06 00:00:00 |
      | EC-WEEK-033 | 1 | dow1 | Monday week 1 in 2042 | 2042-01-06 00:00:00 |
      | EC-WEEK-034 | 1 | dow7 | Monday week 1 in 2042 | 2041-12-30 00:00:00 |
      | EC-WEEK-035 | 1 | firstday | Monday week 1 in 2042 | 2042-01-06 00:00:00 |
      | EC-WEEK-036 | 6 | jan4 | Monday week 10 in 2042 | 2042-03-10 00:00:00 |
      | EC-WEEK-037 | 6 | dow4 | Monday week 10 in 2042 | 2042-03-03 00:00:00 |
      | EC-WEEK-038 | 7 | jan1 | Sunday week 1 in 2042 | 2041-12-29 00:00:00 |
      | EC-WEEK-039 | 7 | jan7 | Sunday week 1 in 2042 | 2042-01-05 00:00:00 |
      | EC-WEEK-040 | 7 | dow1 | Sunday week 1 in 2042 | 2042-01-05 00:00:00 |
      | EC-WEEK-041 | 7 | dow7 | Sunday week 1 in 2042 | 2042-01-05 00:00:00 |
      | EC-WEEK-042 | 7 | firstday | Sunday week 1 in 2042 | 2042-01-05 00:00:00 |

  Scenario Outline: EC-RANGE The range given to a repetition that names none, case <case>
    Given the clock stands at "<clock>" in zone "Etc/UTC"
    And the setting "RecurRange" is "<range>"
    When I list the repetition "<text>" from "" to ""
    Then the dates are "<dates>"

    Examples:
      | case | clock | range | text | dates |
      | EC-RANGE-001 | 2040-02-29 12:00:00 | day | last day of every month | 2040-02-29 |
      | EC-RANGE-002 | 2040-02-29 12:00:00 | week | last day of every month | 2040-02-29 |
      | EC-RANGE-003 | 2040-02-29 12:00:00 | month | last day of every month | 2040-02-29 |
      | EC-RANGE-005 | 2041-12-31 12:00:00 | day | last day of every month | 2041-12-31 |
      | EC-RANGE-006 | 2041-12-31 12:00:00 | week | last day of every month | 2041-12-31 |
      | EC-RANGE-007 | 2041-12-31 12:00:00 | month | last day of every month | 2041-12-31 |
      | EC-RANGE-009 | 2042-01-01 12:00:00 | week | last day of every month | 2041-12-31 |
      | EC-RANGE-010 | 2042-01-01 12:00:00 | month | last day of every month | 2042-01-31 |
      | EC-RANGE-011 | 2040-07-01 12:00:00 | year | last day of every month | 2040-01-31, 2040-02-29, 2040-03-31, 2040-04-30, 2040-05-31, 2040-06-30, 2040-07-31, 2040-08-31, 2040-09-30, 2040-10-31, 2040-11-30, 2040-12-31 |
      | EC-RANGE-012 | 2041-07-01 12:00:00 | year | last day of every month | 2041-01-31, 2041-02-28, 2041-03-31, 2041-04-30, 2041-05-31, 2041-06-30, 2041-07-31, 2041-08-31, 2041-09-30, 2041-10-31, 2041-11-30, 2041-12-31 |

  Scenario Outline: EC-RANGE The range given to a repetition that names none (no dates), case <case>
    Given the clock stands at "<clock>" in zone "Etc/UTC"
    And the setting "RecurRange" is "<range>"
    When I list the repetition "<text>" from "" to ""
    Then there are no dates

    Examples:
      | case | clock | range | text |
      | EC-RANGE-004 | 2040-02-29 12:00:00 | none | last day of every month |
      | EC-RANGE-008 | 2042-01-01 12:00:00 | day | last day of every month |

  Scenario Outline: EC-TRIES The attempt limit, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    And the setting "MaxRecurAttempts" is "<limit>"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then the dates are "<dates>"

    Examples:
      | case | limit | text | from | to | dates |
      | EC-TRIES-001 | 1 | last day of every month | 2041-01-01 | 2041-03-05 | 2041-01-31, 2041-02-28 |
      | EC-TRIES-002 | 0 | last day of every month | 2041-01-01 | 2041-03-05 | 2041-01-31, 2041-02-28 |
      | EC-TRIES-004 | x | last day of every month | 2041-01-01 | 2041-03-05 | 2041-01-31, 2041-02-28 |

  @suspected-bug
  Scenario Outline: EC-TRIES The attempt limit - suspected defects (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    And the setting "MaxRecurAttempts" is "<limit>"
    When I list the repetition "<text>" from "<from>" to "<to>"
    Then it is refused

    Examples:
      | case | limit | text | from | to | note |
      | EC-TRIES-003 | -1 | last day of every month | 2041-01-01 | 2041-03-05 | a meaningless limit is accepted |

  @suspected-bug
  Scenario Outline: EC-BADNOW Reading words after an impossible fixed moment was given - suspected defects (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    And the setting "ForceDate" is "<moment>"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | moment | text | note |
      | EC-BADNOW-001 | 2041-02-29-00:00:00 | now | the impossible moment stays in force; expected 2040-02-28 10:20:30 |
      | EC-BADNOW-004 | 2041-13-01-00:00:00 | now | the impossible moment stays in force; expected 2040-02-28 10:20:30 |

  @suspected-bug
  Scenario Outline: EC-BADNOW Reading words after an impossible fixed moment was given - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    And the setting "ForceDate" is "<moment>"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | moment | text | result | note |
      | EC-BADNOW-002 | 2041-02-29-00:00:00 | tomorrow | 2041-03-01 00:00:00 | the impossible moment stays in force; expected 2040-02-29 00:00:00 |
      | EC-BADNOW-005 | 2041-13-01-00:00:00 | tomorrow | 2041-01-02 00:00:00 | the impossible moment stays in force; expected 2040-02-29 00:00:00 |
      | EC-BADNOW-008 | 2041-10-17-24:00:00 | tomorrow | 2041-10-18 00:00:00 | now and tomorrow fall on the same day; expected 2041-10-19 00:00:00 |

  Scenario Outline: EC-BADNOW Reading words after an impossible fixed moment was given, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    And the setting "ForceDate" is "<moment>"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | moment | text | result |
      | EC-BADNOW-003 | 2041-02-29-00:00:00 | 2041-10-17 | 2041-10-17 00:00:00 |
      | EC-BADNOW-006 | 2041-13-01-00:00:00 | 2041-10-17 | 2041-10-17 00:00:00 |
      | EC-BADNOW-007 | 2041-10-17-24:00:00 | now | 2041-10-18 00:00:00 |
      | EC-BADNOW-009 | 2041-10-17-24:00:00 | 2041-10-17 | 2041-10-17 00:00:00 |
