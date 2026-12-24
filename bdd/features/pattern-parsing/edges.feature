@pattern-parsing @edges
Feature: Explicit-pattern boundaries, rejected patterns and zones

  Background:
    Given the explicit-pattern profile uses English names and ASCII text
    And its local zone is "Etc/UTC"
    And its numeric date order is "US month/day/year"
    And its fixed current date-time is "2040-02-28 10:20:30 Etc/UTC"
    And omitted clock fields default to midnight

  Scenario Outline: Read <text> with pattern <pattern>
    When I parse text "<text>" with explicit pattern "<pattern>"
    Then both routes give local date-time "<result>" and universal date-time "<utc>"

    Examples:
      | pattern | text | result | utc |
      | %m-%d | 02-29 | 2040-02-29 00:00:00 | 2040-02-29 00:00:00 |
      | %Y-%m-%d %H:%M | 2040-02-29 24:00 | 2040-03-01 00:00:00 | 2040-03-01 00:00:00 |
      | %H:%M | 23:59 | 2040-02-28 23:59:00 | 2040-02-28 23:59:00 |
      | %I:%M %p | 12:00 AM | 2040-02-28 00:00:00 | 2040-02-28 00:00:00 |
      | %I:%M %p | 12:00 PM | 2040-02-28 12:00:00 | 2040-02-28 12:00:00 |
      | %i:%M %p | 4:05 pm | 2040-02-28 16:05:00 | 2040-02-28 16:05:00 |
      | %j | 060 | 2040-02-29 00:00:00 | 2040-02-29 00:00:00 |
      | %j | 366 | 2040-12-31 00:00:00 | 2040-12-31 00:00:00 |
      | %b %E | Feb 29th | 2040-02-29 00:00:00 | 2040-02-29 00:00:00 |
      | %b %E %Y | Mar 1st 2040 | 2040-03-01 00:00:00 | 2040-03-01 00:00:00 |
      | %y-%m-%d | 51-01-02 | 1951-01-02 00:00:00 | 1951-01-02 00:00:00 |
      | %y-%m-%d | 50-01-02 | 2050-01-02 00:00:00 | 2050-01-02 00:00:00 |
      | %G-W%W | 2040-W09 | 2040-02-27 00:00:00 | 2040-02-27 00:00:00 |
      | %G-%W | 2040-53 | 2040-12-31 00:00:00 | 2040-12-31 00:00:00 |
      | %L-W%U | 2040-W09 | 2040-02-26 00:00:00 | 2040-02-26 00:00:00 |
      | %Y-%m-%d %v | 2040-02-29 W | 2040-02-29 00:00:00 | 2040-02-29 00:00:00 |
      | %a %Y-%m-%d | Wednesday 2040-02-29 | 2040-02-29 00:00:00 | 2040-02-29 00:00:00 |
      | %Y-%m-%d %H:%M %Z | 2040-02-29 16:05 EST | 2040-02-29 16:05:00 | 2040-02-29 21:05:00 |
      | %Y-%m-%d %H:%M %z | 2040-02-29 16:05 -0500 | 2040-02-29 16:05:00 | 2040-02-29 21:05:00 |
      | %s %z | 0 -0500 | 1969-12-31 19:00:00 | 1970-01-01 00:00:00 |
      | %s %N | 0 -05:00:00 | 1969-12-31 19:00:00 | 1970-01-01 00:00:00 |
      | %o %Z | 0 EST | 1970-01-01 00:00:00 | 1970-01-01 05:00:00 |

  @observed-compatibility
  Scenario Outline: Surprising reading of <text> with pattern <pattern>
    When I parse text "<text>" with explicit pattern "<pattern>"
    Then both routes give local date-time "<result>" and universal date-time "<utc>"

    Examples:
      | pattern | text | result | utc |
      | %Y | 2039 | 2040-02-28 00:00:00 | 2040-02-28 00:00:00 |
      | %Y-%m-%d % | 2040-02-29 z | 2040-02-29 00:00:00 | 2040-02-29 00:00:00 |
      | %Y-%m-%d% | 2040-02-29 | 2040-02-29 00:00:00 | 2040-02-29 00:00:00 |
      | %Y-%m-%d | x2040-02-29y | 2040-02-29 00:00:00 | 2040-02-29 00:00:00 |
      | %Y-%m-%d | 2040-02-29 rubbish | 2040-02-29 00:00:00 | 2040-02-29 00:00:00 |
      | %Y-%m-%d %H:%M %Z | 2040-02-29 16:05 XYZ | 2040-02-29 16:05:00 | 2040-02-29 05:05:00 |

  Scenario Outline: Reject the impossible value <text>
    When I parse text "<text>" with explicit pattern "<pattern>"
    Then the request fails with status 1 and error "<error>"

    Examples:
      | pattern | text | error |
      | %Y-%m-%d | 2039-02-29 | pattern/invalid-date |
      | %Y-%m-%d | 2040-13-01 | pattern/invalid-date |
      | %Y-%m-%d %H:%M | 2040-02-29 25:00 | pattern/invalid-date |
      | %Y-%m-%d %a | 2040-02-29 Thu | pattern/wrong-weekday |
      | %Y-%m-%d %v | 2040-02-29 T | pattern/wrong-weekday |
      | %v | W | pattern/wrong-weekday |
      | %G-W%W-%w %H:%M | 2040-W09-3 16:05 | pattern/wrong-weekday |
      | %s | 0 | pattern/empty |

  Scenario: An empty text is rejected before matching
    When I parse an empty text with explicit pattern "%Y-%m-%d"
    Then the request fails with status 1 and error "pattern/empty"

  Scenario Outline: An anchored or unrelated pattern does not match <text>
    When I parse text "<text>" with explicit pattern "<pattern>"
    Then the text does not match the pattern

    Examples:
      | pattern | text |
      | ^%Y-%m-%d$ | x2040-02-29 |
      | %Y-%m-%d | next tuesday |

  Scenario Outline: Reject the pattern <pattern> before reading any text
    When I parse text "x" with explicit pattern "<pattern>"
    Then the pattern is rejected as "pattern-error/<reason>"

    Examples:
      | pattern | reason |
      | %Y %y | year-twice |
      | %d %m %m | month-twice |
      | %m %d %d | day-twice |
      | %H:%M %H | hour-twice |
      | %H %M %M | minute-twice |
      | %H %M %S %S | second-twice |
      | %a %w | weekday-twice |
      | %I %M %p %p | meridiem-twice |
      | %Z %z | zone-twice |
      | %m-%Y | date-incomplete |
      | %d | date-incomplete |
      | %Y-%d | date-incomplete |
      | %E | date-incomplete |
      | %A %d | date-incomplete |
      | %H | time-incomplete |
      | %M | time-incomplete |
      | %p | time-incomplete |
      | %Y-%m-%d %p | time-incomplete |
      | %G | iso-week-incomplete |
      | %W | iso-week-incomplete |
      | %y-W%W-%w | iso-week-incomplete |
      | %L | sunday-week-incomplete |
      | %U | sunday-week-incomplete |

  @observed-compatibility
  Scenario Outline: A later completeness check hides the duplicate reported for <pattern>
    When I parse text "x" with explicit pattern "<pattern>"
    Then the pattern is rejected as "pattern-error/<reason>"

    Examples:
      | pattern | reason |
      | %m %b | date-incomplete |
      | %d %e | date-incomplete |
      | %H %I | time-incomplete |
      | %M %M | time-incomplete |
      | %S %S | time-incomplete |
      | %p %p | time-incomplete |
      | %G %G | iso-week-incomplete |
      | %L %L | sunday-week-incomplete |

  @observed-compatibility
  Scenario Outline: The duplicate field <pattern> is reported under another field name
    When I parse text "x" with explicit pattern "<pattern>"
    Then the pattern is rejected as "pattern-error/<reason>"

    Examples:
      | pattern | reason |
      | %G %W %G | year-twice |
      | %G %W %W | month-twice |
      | %L %U %L | year-twice |
      | %L %U %U | month-twice |

  @observed-compatibility @suspected-bug
  Scenario: A rejected pattern poisons a later, different pattern on the same receiver
    When I reuse one receiver for pattern "%Y-%y-%m-%d" and then pattern "-%m-%d" on text "-02-29"
    Then the first request reports "pattern-error/year-twice"
    And the second request reports "pattern-error/year-twice"

  Scenario: The same later pattern is accepted on a fresh receiver
    When I parse text "-02-29" with explicit pattern "-%m-%d"
    Then both routes give local date-time "2040-02-29 00:00:00" and universal date-time "2040-02-29 00:00:00"

  Scenario: Day-month order applies to the locale date directive
    Given its numeric date order is "non-US day/month/year"
    When I parse text "29/02/40" with explicit pattern "%x"
    Then both routes give local date-time "2040-02-29 00:00:00" and universal date-time "2040-02-29 00:00:00"

  Scenario Outline: Names of <language> are read by <pattern>
    Given its language is "<language>"
    When I parse text "<text>" with explicit pattern "<pattern>"
    Then both routes give local date-time "<result>" and universal date-time "<result>"

    Examples:
      | language | pattern | text | result |
      | French | %e %B %Y | 29 février 2040 | 2040-02-29 00:00:00 |
      | French | %A %e %b %Y | mercredi 29 févr 2040 | 2040-02-29 00:00:00 |
      | German | %E %B %Y | 29. Februar 2040 | 2040-02-29 00:00:00 |
      | German | %d. %B %Y | 29. März 2040 | 2040-03-29 00:00:00 |
      | Spanish | %e de %B de %Y | 29 de Febrero de 2040 | 2040-02-29 00:00:00 |
      | French | %H:%M %Y-%m-%d | 16:05 2040-02-29 | 2040-02-29 16:05:00 |

  Scenario: French has no English meridiem word
    Given its language is "French"
    When I parse text "04:05 pm 2040-02-29" with explicit pattern "%I:%M %p %Y-%m-%d"
    Then the text does not match the pattern

  @observed-compatibility
  Scenario Outline: An epoch with the zone text <zone> is rejected as an unknown zone
    When I parse text "0 <zone>" with explicit pattern "%s %Z"
    Then the pattern is rejected as "pattern-error/unknown-zone"

    Examples:
      | zone |
      | EST |
      | America/New_York |
      | XYZ |

  Scenario Outline: Local daylight-saving rules apply to <text>
    Given its local zone is "America/New_York"
    When I parse text "<text>" with explicit pattern "<pattern>"
    Then both routes give local date-time "2040-11-04 01:30:00" and universal date-time "<utc>"

    Examples:
      | pattern | text | utc |
      | %Y-%m-%d %H:%M | 2040-11-04 01:30 | 2040-11-04 06:30:00 |
      | %Y-%m-%d %H:%M %Z | 2040-11-04 01:30 EDT | 2040-11-04 05:30:00 |
      | %Y-%m-%d %H:%M %Z | 2040-11-04 01:30 EST | 2040-11-04 06:30:00 |

  Scenario: A skipped local time is rejected by pattern parsing
    Given its local zone is "America/New_York"
    When I parse text "2040-03-11 02:30" with explicit pattern "%Y-%m-%d %H:%M"
    Then the request fails with status 1 and error "pattern/invalid-in-zone"
