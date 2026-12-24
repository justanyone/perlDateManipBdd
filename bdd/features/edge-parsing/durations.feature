@edge-parsing @portable @reference-observed
Feature: Duration text at the edges
  Units, signs, carries, fractions and the colon form.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EP-DUR Durations written with units, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the duration "<text>"
    Then the duration is "<duration>" of kind "<kind>"

    Examples:
      | case | text | duration | kind |
      | EP-DUR-001 | 1 year | 1:0:0:0:0:0:0 | standard |
      | EP-DUR-002 | 1 month | 0:1:0:0:0:0:0 | standard |
      | EP-DUR-003 | 1 week | 0:0:1:0:0:0:0 | standard |
      | EP-DUR-004 | 1 day | 0:0:0:1:0:0:0 | standard |
      | EP-DUR-005 | 1 hour | 0:0:0:0:1:0:0 | standard |
      | EP-DUR-006 | 1 minute | 0:0:0:0:0:1:0 | standard |
      | EP-DUR-007 | 1 second | 0:0:0:0:0:0:1 | standard |
      | EP-DUR-008 | 0 seconds | 0:0:0:0:0:0:0 | standard |
      | EP-DUR-009 | 0 years | 0:0:0:0:0:0:0 | standard |
      | EP-DUR-010 | 12 months | 1:0:0:0:0:0:0 | standard |
      | EP-DUR-011 | 13 months | 1:1:0:0:0:0:0 | standard |
      | EP-DUR-012 | 11 months | 0:11:0:0:0:0:0 | standard |
      | EP-DUR-013 | 7 days | 0:0:1:0:0:0:0 | standard |
      | EP-DUR-014 | 59 seconds | 0:0:0:0:0:0:59 | standard |
      | EP-DUR-015 | 60 seconds | 0:0:0:0:0:1:0 | standard |
      | EP-DUR-016 | 61 seconds | 0:0:0:0:0:1:1 | standard |
      | EP-DUR-017 | 59 minutes 60 seconds | 0:0:0:0:1:0:0 | standard |
      | EP-DUR-018 | 23 hours | 0:0:0:0:23:0:0 | standard |
      | EP-DUR-019 | 24 hours | 0:0:0:0:24:0:0 | standard |
      | EP-DUR-020 | 25 hours | 0:0:0:0:25:0:0 | standard |
      | EP-DUR-021 | 3600 seconds | 0:0:0:0:1:0:0 | standard |
      | EP-DUR-022 | 1000000000 seconds | 0:0:0:0:277777:46:40 | standard |
      | EP-DUR-023 | 99999999999 years | 99999999999:0:0:0:0:0:0 | standard |
      | EP-DUR-024 | 1 year 2 months 3 weeks 4 days 5 hours 6 minutes 7 seconds | 1:2:3:4:5:6:7 | standard |
      | EP-DUR-027 | 1 year 7 seconds | 1:0:0:0:0:0:7 | standard |
      | EP-DUR-030 | 1 year,2 months | 1:2:0:0:0:0:0 | standard |
      | EP-DUR-033 | 1y 2m | 1:2:0:0:0:0:0 | standard |
      | EP-DUR-034 | 2m | 0:2:0:0:0:0:0 | standard |
      | EP-DUR-035 | 2mn | 0:0:0:0:0:2:0 | standard |
      | EP-DUR-036 | 2 M | 0:2:0:0:0:0:0 | standard |
      | EP-DUR-037 | 2mon | 0:2:0:0:0:0:0 | standard |
      | EP-DUR-038 | 2 Years | 2:0:0:0:0:0:0 | standard |
      | EP-DUR-039 | 2 YEARS | 2:0:0:0:0:0:0 | standard |
      | EP-DUR-040 | two years | 2:0:0:0:0:0:0 | standard |
      | EP-DUR-050 | + 4 hours 3 minutes | 0:0:0:0:4:3:0 | standard |
      | EP-DUR-051 | +4 hours 3 minutes | 0:0:0:0:4:3:0 | standard |
      | EP-DUR-052 | -4 hours 3 minutes | 0:0:0:0:-4:3:0 | standard |
      | EP-DUR-053 | -4 hours -3 minutes | 0:0:0:0:-4:3:0 | standard |
      | EP-DUR-054 | -4 hours +3 minutes | 0:0:0:0:-3:57:0 | standard |
      | EP-DUR-055 | 4 hours -3 minutes | 0:0:0:0:3:57:0 | standard |
      | EP-DUR-056 | 1 month -1 day | 0:1:0:-1:0:0:0 | standard |
      | EP-DUR-057 | -1 month 1 day | 0:-1:0:1:0:0:0 | standard |
      | EP-DUR-060 | 4 hours ago | 0:0:0:0:-4:0:0 | standard |
      | EP-DUR-061 | -4 hours ago | 0:0:0:0:4:0:0 | standard |
      | EP-DUR-062 | in 4 hours | 0:0:0:0:4:0:0 | standard |
      | EP-DUR-064 | 4 hours from now | 0:0:0:0:4:0:0 | standard |
      | EP-DUR-065 | 4 hours later | 0:0:0:0:4:0:0 | standard |
      | EP-DUR-068 | 4 hours earlier | 0:0:0:0:-4:0:0 | standard |
      | EP-DUR-070 | 4 hours past | 0:0:0:0:-4:0:0 | standard |
      | EP-DUR-071 | 4 business days | 0:0:0:4:0:0:0 | business |
      | EP-DUR-072 | business 4 days | 0:0:0:4:0:0:0 | business |
      | EP-DUR-073 | 4 days business | 0:0:0:4:0:0:0 | business |
      | EP-DUR-074 | 4 BUSINESS days | 0:0:0:4:0:0:0 | business |
      | EP-DUR-077 | exactly 4 days | 0:0:0:4:0:0:0 | standard |
      | EP-DUR-078 | approximately 4 days | 0:0:0:4:0:0:0 | standard |
      | EP-DUR-079 | 9 business hours | 0:0:0:1:0:0:0 | business |
      | EP-DUR-082 | 4 d | 0:0:0:4:0:0:0 | standard |
      | EP-DUR-083 | 4 h | 0:0:0:0:4:0:0 | standard |
      | EP-DUR-086 | 4{U+00A0}hours | 0:0:0:0:4:0:0 | standard |
      | EP-DUR-087 | 4{U+0009}hours | 0:0:0:0:4:0:0 | standard |
      | EP-DUR-088 | {U+0020}4 hours{U+0020} | 0:0:0:0:4:0:0 | standard |
      | EP-DUR-089 | 4{U+000A}hours | 0:0:0:0:4:0:0 | standard |

  Scenario Outline: EP-DUR Durations written with units (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the duration "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EP-DUR-025 | 7 seconds 6 minutes |
      | EP-DUR-026 | 1 year 1 year |
      | EP-DUR-028 | 1 year, 2 months, and 3 days |
      | EP-DUR-029 | 1 year and 2 months |
      | EP-DUR-031 | 1year2months |
      | EP-DUR-042 | twenty one days |
      | EP-DUR-043 | hundred days |
      | EP-DUR-044 | a day |
      | EP-DUR-045 | an hour |
      | EP-DUR-046 | one and a half hours |
      | EP-DUR-047 | half a day |
      | EP-DUR-048 | day |
      | EP-DUR-049 | days |
      | EP-DUR-058 | --4 hours |
      | EP-DUR-059 | 4 - hours |
      | EP-DUR-063 | in 4 hours ago |
      | EP-DUR-069 | 4 hours before |
      | EP-DUR-075 | 4 businessdays |
      | EP-DUR-076 | exact 4 days |
      | EP-DUR-080 | 4 fortnights |
      | EP-DUR-081 | 4 quarters |
      | EP-DUR-084 | 4 hours; |
      | EP-DUR-085 | 4 hours. |

  @observed-compatibility
  Scenario Outline: EP-DUR Durations written with units - readings that differ from plain expectation (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the duration "<text>"
    Then it is refused

    Examples:
      | case | text | note |
      | EP-DUR-032 | 1y2mon3w4d5h6mn7s | single letters without blanks are not a duration |

  @observed-compatibility
  Scenario Outline: EP-DUR Durations written with units - readings that differ from plain expectation, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the duration "<text>"
    Then the duration is "<duration>" of kind "<kind>"

    Examples:
      | case | text | duration | kind | note |
      | EP-DUR-041 | twenty-one days | 0:0:3:0:0:0:0 | standard | seven days are carried into weeks |

  @suspected-bug
  Scenario Outline: EP-DUR Durations written with units - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the duration "<text>"
    Then the duration is "<duration>" of kind "<kind>"

    Examples:
      | case | text | duration | kind | note |
      | EP-DUR-066 | 4 hours hence | 0:0:0:0:-4:0:0 | standard | hence points to the future; expected 0:0:0:0:4:0:0 |
      | EP-DUR-067 | 4 days hence | 0:0:0:-4:0:0:0 | standard | hence points to the future; expected 0:0:0:4:0:0:0 |

  Scenario Outline: EP-DURFRAC Fractions inside a duration, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the duration "<text>"
    Then the duration is "<duration>" of kind "<kind>"

    Examples:
      | case | text | duration | kind |
      | EP-DURFRAC-001 | 1.5 hours | 0:0:0:0:1:30:0 | standard |
      | EP-DURFRAC-003 | .5 hours | 0:0:0:0:0:30:0 | standard |
      | EP-DURFRAC-004 | 0.5 hours | 0:0:0:0:0:30:0 | standard |
      | EP-DURFRAC-005 | 5. hours | 0:0:0:0:5:0:0 | standard |
      | EP-DURFRAC-006 | 1.5 days | 0:0:0:1:12:0:0 | standard |
      | EP-DURFRAC-007 | 0.5 weeks | 0:0:0:3:12:0:0 | standard |
      | EP-DURFRAC-008 | 1.5 weeks | 0:0:1:3:12:0:0 | standard |
      | EP-DURFRAC-009 | 0.5 years | 0:6:0:0:0:0:0 | standard |
      | EP-DURFRAC-010 | 1.25 years | 1:3:0:0:0:0:0 | standard |
      | EP-DURFRAC-011 | 1.5 months | 0:1:2:1:5:14:33 | standard |
      | EP-DURFRAC-012 | 0.1 years | 0:1:0:6:2:5:49 | standard |
      | EP-DURFRAC-013 | 0.5 minutes | 0:0:0:0:0:0:30 | standard |
      | EP-DURFRAC-014 | 0.5 seconds | 0:0:0:0:0:0:0 | standard |
      | EP-DURFRAC-015 | 0.999 seconds | 0:0:0:0:0:0:0 | standard |
      | EP-DURFRAC-016 | 0.1 minutes | 0:0:0:0:0:0:6 | standard |
      | EP-DURFRAC-017 | 1.1 hours | 0:0:0:0:1:6:0 | standard |
      | EP-DURFRAC-018 | 0.7 hours | 0:0:0:0:0:42:0 | standard |
      | EP-DURFRAC-019 | 0.29 hours | 0:0:0:0:0:17:24 | standard |
      | EP-DURFRAC-020 | 2.3 hours | 0:0:0:0:2:18:0 | standard |
      | EP-DURFRAC-022 | 1.0 hours | 0:0:0:0:1:0:0 | standard |
      | EP-DURFRAC-023 | -1.5 hours | 0:0:0:0:-1:30:0 | standard |
      | EP-DURFRAC-024 | 1.5 hours ago | 0:0:0:0:-1:30:0 | standard |
      | EP-DURFRAC-025 | 1.5 business days | 0:0:0:1:4:30:0 | business |
      | EP-DURFRAC-026 | 0.5 business days | 0:0:0:0:4:30:0 | business |
      | EP-DURFRAC-030 | 1.5:0:0 | 0:0:0:0:1:30:0 | standard |
      | EP-DURFRAC-031 | 0:1.5:0 | 0:0:0:0:0:1:30 | standard |
      | EP-DURFRAC-032 | 0.0000001 hours | 0:0:0:0:0:0:0 | standard |

  Scenario Outline: EP-DURFRAC Fractions inside a duration (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the duration "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EP-DURFRAC-002 | 1,5 hours |
      | EP-DURFRAC-027 | 1.5.5 hours |
      | EP-DURFRAC-028 | 1e3 seconds |
      | EP-DURFRAC-029 | 0x10 seconds |

  @suspected-bug
  Scenario Outline: EP-DURFRAC Fractions inside a duration - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the duration "<text>"
    Then the duration is "<duration>" of kind "<kind>"

    Examples:
      | case | text | duration | kind | note |
      | EP-DURFRAC-021 | 4.35 hours | 0:0:0:0:4:20:59 | standard | binary rounding loses one second; expected 0:0:0:0:4:21:0 |

  @suspected-bug
  Scenario Outline: EP-COLON Durations written with colons - suspected defects (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the duration "<text>"
    Then it is refused

    Examples:
      | case | text | note |
      | EP-COLON-001 | 0 | a zero duration cannot be written as 0 |

  Scenario Outline: EP-COLON Durations written with colons, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the duration "<text>"
    Then the duration is "<duration>" of kind "<kind>"

    Examples:
      | case | text | duration | kind |
      | EP-COLON-002 | 5 | 0:0:0:0:0:0:5 | standard |
      | EP-COLON-003 | -5 | 0:0:0:0:0:0:-5 | standard |
      | EP-COLON-004 | +5 | 0:0:0:0:0:0:5 | standard |
      | EP-COLON-005 | 1:2 | 0:0:0:0:0:1:2 | standard |
      | EP-COLON-006 | 1:2:3 | 0:0:0:0:1:2:3 | standard |
      | EP-COLON-007 | 1:2:3:4 | 0:0:0:1:2:3:4 | standard |
      | EP-COLON-008 | 1:2:3:4:5 | 0:0:1:2:3:4:5 | standard |
      | EP-COLON-009 | 1:2:3:4:5:6 | 0:1:2:3:4:5:6 | standard |
      | EP-COLON-010 | 1:2:3:4:5:6:7 | 1:2:3:4:5:6:7 | standard |
      | EP-COLON-012 | 0:0:0:0:0:0:0 | 0:0:0:0:0:0:0 | standard |
      | EP-COLON-014 | ::3 | 0:0:0:0:0:0:3 | standard |
      | EP-COLON-015 | 1::3 | 0:0:0:0:1:0:3 | standard |
      | EP-COLON-016 | 1: | 0:0:0:0:0:1:0 | standard |
      | EP-COLON-017 | :1 | 0:0:0:0:0:0:1 | standard |
      | EP-COLON-018 | 1:2:3: | 0:0:0:1:2:3:0 | standard |
      | EP-COLON-019 | -1:2:3 | 0:0:0:0:-1:2:3 | standard |
      | EP-COLON-020 | -1:+2:3 | 0:0:0:0:0:-57:57 | standard |
      | EP-COLON-021 | -1:-2:3 | 0:0:0:0:-1:2:3 | standard |
      | EP-COLON-022 | 1:-2:3 | 0:0:0:0:0:57:57 | standard |
      | EP-COLON-023 | 0:11:0:0:0:0:0 | 0:11:0:0:0:0:0 | standard |
      | EP-COLON-024 | 0:12:0:0:0:0:0 | 1:0:0:0:0:0:0 | standard |
      | EP-COLON-025 | 0:-12:0:0:0:0:0 | -1:0:0:0:0:0:0 | standard |
      | EP-COLON-026 | 1:-12:0:0:0:0:0 | 0:0:0:0:0:0:0 | standard |
      | EP-COLON-027 | 1:-13:0:0:0:0:0 | 0:-1:0:0:0:0:0 | standard |
      | EP-COLON-028 | 0:0:0:0:0:59:60 | 0:0:0:0:1:0:0 | standard |
      | EP-COLON-029 | 0:0:0:0:0:0:-3600 | 0:0:0:0:-1:0:0 | standard |
      | EP-COLON-030 | 0:0:0:6:23:59:59 | 0:0:0:6:23:59:59 | standard |
      | EP-COLON-031 | 0:0:0:0:24:0:0 | 0:0:0:0:24:0:0 | standard |
      | EP-COLON-032 | 01:02:03 | 0:0:0:0:1:2:3 | standard |
      | EP-COLON-036 | 1:2:3 business | 0:0:0:0:1:2:3 | business |
      | EP-COLON-037 | business 0:0:1:0:0:0:0 | 0:0:1:0:0:0:0 | business |
      | EP-COLON-038 | 0:0:0:1:0:0:0 business | 0:0:0:1:0:0:0 | business |

  Scenario Outline: EP-COLON Durations written with colons (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the duration "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EP-COLON-011 | 1:2:3:4:5:6:7:8 |
      | EP-COLON-013 | :::::: |
      | EP-COLON-033 | 1 : 2 : 3 |
      | EP-COLON-034 | 1:2:x |
      | EP-COLON-035 | 1;2;3 |
      | EP-COLON-039 | 1:2:3 ago |
      | EP-COLON-040 | in 1:2:3 |
      | EP-COLON-041 | P1Y2M3DT4H5M6S |
      | EP-COLON-042 | PT5M |
      | EP-COLON-043 | P2W |
