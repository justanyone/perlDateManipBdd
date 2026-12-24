@edge-parsing @portable @reference-observed
Feature: Clock text at the limits of each field
  The time is put onto a given date, so that only the clock text decides.
  Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
  blank there) and {nothing} is empty text.

  Scenario Outline: EP-CLOCK Clock text put onto an existing date, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result |
      | EP-CLOCK-001 | 00:00 | 2039-03-04 01:02:03 | 2039-03-04 00:00:00 |
      | EP-CLOCK-002 | 00:00:00 | 2039-03-04 01:02:03 | 2039-03-04 00:00:00 |
      | EP-CLOCK-003 | 0:00 | 2039-03-04 01:02:03 | 2039-03-04 00:00:00 |
      | EP-CLOCK-004 | 00:00:01 | 2039-03-04 01:02:03 | 2039-03-04 00:00:01 |
      | EP-CLOCK-007 | 9:59 | 2039-03-04 01:02:03 | 2039-03-04 09:59:00 |
      | EP-CLOCK-008 | 09:59:59 | 2039-03-04 01:02:03 | 2039-03-04 09:59:59 |
      | EP-CLOCK-009 | 9:59:59 | 2039-03-04 01:02:03 | 2039-03-04 09:59:59 |
      | EP-CLOCK-010 | 23:59 | 2039-03-04 01:02:03 | 2039-03-04 23:59:00 |
      | EP-CLOCK-011 | 23:59:59 | 2039-03-04 01:02:03 | 2039-03-04 23:59:59 |
      | EP-CLOCK-030 | 12 | 2039-03-04 01:02:03 | 2039-03-04 12:00:00 |
      | EP-CLOCK-033 | 00 | 2039-03-04 01:02:03 | 2039-03-04 00:00:00 |
      | EP-CLOCK-034 | 24 | 2039-03-04 01:02:03 | 2039-03-04 00:00:00 |
      | EP-CLOCK-036 | 1234 | 2039-03-04 01:02:03 | 2039-03-04 12:34:00 |
      | EP-CLOCK-039 | 123456 | 2039-03-04 01:02:03 | 2039-03-04 12:34:56 |
      | EP-CLOCK-040 | 2400 | 2039-03-04 01:02:03 | 2039-03-04 00:00:00 |
      | EP-CLOCK-041 | 240000 | 2039-03-04 01:02:03 | 2039-03-04 00:00:00 |
      | EP-CLOCK-048 | -34 | 2039-03-04 01:02:03 | 2039-03-04 10:34:00 |
      | EP-CLOCK-049 | --56 | 2039-03-04 01:02:03 | 2039-03-04 10:20:56 |
      | EP-CLOCK-050 | -34:56 | 2039-03-04 01:02:03 | 2039-03-04 10:34:56 |
      | EP-CLOCK-051 | -3456 | 2039-03-04 01:02:03 | 2039-03-04 10:34:56 |
      | EP-CLOCK-052 | 12.5 | 2039-03-04 01:02:03 | 2039-03-04 12:30:00 |
      | EP-CLOCK-053 | 12:34.5 | 2039-03-04 01:02:03 | 2039-03-04 12:34:30 |
      | EP-CLOCK-054 | 12,5 | 2039-03-04 01:02:03 | 2039-03-04 12:30:00 |
      | EP-CLOCK-055 | 12:34,25 | 2039-03-04 01:02:03 | 2039-03-04 12:34:15 |

  Scenario Outline: EP-CLOCK Clock text put onto an existing date (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EP-CLOCK-005 | 0:0 | 2039-03-04 01:02:03 |
      | EP-CLOCK-006 | 0:0:0 | 2039-03-04 01:02:03 |
      | EP-CLOCK-012 | 23:59:60 | 2039-03-04 01:02:03 |
      | EP-CLOCK-013 | 23:60 | 2039-03-04 01:02:03 |
      | EP-CLOCK-014 | 24:00:01 | 2039-03-04 01:02:03 |
      | EP-CLOCK-015 | 24:01 | 2039-03-04 01:02:03 |
      | EP-CLOCK-016 | 25:00 | 2039-03-04 01:02:03 |
      | EP-CLOCK-017 | 99:99 | 2039-03-04 01:02:03 |
      | EP-CLOCK-018 | -1:00 | 2039-03-04 01:02:03 |
      | EP-CLOCK-019 | +1:00 | 2039-03-04 01:02:03 |
      | EP-CLOCK-020 | 1:2:3 | 2039-03-04 01:02:03 |
      | EP-CLOCK-021 | 1:23:4 | 2039-03-04 01:02:03 |
      | EP-CLOCK-022 | 1:234 | 2039-03-04 01:02:03 |
      | EP-CLOCK-023 | 001:23 | 2039-03-04 01:02:03 |
      | EP-CLOCK-025 | 12:34:5678 | 2039-03-04 01:02:03 |
      | EP-CLOCK-026 | 12:34: | 2039-03-04 01:02:03 |
      | EP-CLOCK-027 | :34 | 2039-03-04 01:02:03 |
      | EP-CLOCK-028 | :34:56 | 2039-03-04 01:02:03 |
      | EP-CLOCK-029 | 12::34 | 2039-03-04 01:02:03 |
      | EP-CLOCK-031 | 7 | 2039-03-04 01:02:03 |
      | EP-CLOCK-032 | 0 | 2039-03-04 01:02:03 |
      | EP-CLOCK-035 | 25 | 2039-03-04 01:02:03 |
      | EP-CLOCK-037 | 123 | 2039-03-04 01:02:03 |
      | EP-CLOCK-038 | 12345 | 2039-03-04 01:02:03 |
      | EP-CLOCK-042 | 235960 | 2039-03-04 01:02:03 |
      | EP-CLOCK-043 | 2360 | 2039-03-04 01:02:03 |
      | EP-CLOCK-047 | T | 2039-03-04 01:02:03 |
      | EP-CLOCK-056 | 12h34 | 2039-03-04 01:02:03 |
      | EP-CLOCK-057 | 12h | 2039-03-04 01:02:03 |
      | EP-CLOCK-058 | 12h34m | 2039-03-04 01:02:03 |
      | EP-CLOCK-059 | 12h34m56s | 2039-03-04 01:02:03 |
      | EP-CLOCK-060 | 12:34 uhr | 2039-03-04 01:02:03 |
      | EP-CLOCK-061 | {nothing} | 2039-03-04 01:02:03 |

  @suspected-bug
  Scenario Outline: EP-CLOCK Clock text put onto an existing date - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result | note |
      | EP-CLOCK-024 | 12:34:56:78 | 2039-03-04 01:02:03 | 2039-03-04 12:34:56 | the surplus field is ignored; expected a refusal |

  @observed-compatibility
  Scenario Outline: EP-CLOCK Clock text put onto an existing date - readings that differ from plain expectation (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base | note |
      | EP-CLOCK-044 | T1234 | 2039-03-04 01:02:03 | a leading T is part of the joined form only |
      | EP-CLOCK-045 | T12 | 2039-03-04 01:02:03 | a leading T is part of the joined form only |
      | EP-CLOCK-046 | t12:34 | 2039-03-04 01:02:03 | a leading T is part of the joined form only |

  Scenario Outline: EP-HALF Morning and afternoon marks, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result |
      | EP-HALF-001 | 12am | 2039-03-04 01:02:03 | 2039-03-04 00:00:00 |
      | EP-HALF-002 | 12pm | 2039-03-04 01:02:03 | 2039-03-04 12:00:00 |
      | EP-HALF-003 | 12 am | 2039-03-04 01:02:03 | 2039-03-04 00:00:00 |
      | EP-HALF-004 | 12:00 am | 2039-03-04 01:02:03 | 2039-03-04 00:00:00 |
      | EP-HALF-005 | 12:00:00 pm | 2039-03-04 01:02:03 | 2039-03-04 12:00:00 |
      | EP-HALF-006 | 12:59:59 am | 2039-03-04 01:02:03 | 2039-03-04 00:59:59 |
      | EP-HALF-007 | 12:59:59 pm | 2039-03-04 01:02:03 | 2039-03-04 12:59:59 |
      | EP-HALF-008 | 1 am | 2039-03-04 01:02:03 | 2039-03-04 01:00:00 |
      | EP-HALF-009 | 01 am | 2039-03-04 01:02:03 | 2039-03-04 01:00:00 |
      | EP-HALF-010 | 1pm | 2039-03-04 01:02:03 | 2039-03-04 13:00:00 |
      | EP-HALF-011 | 11:59 pm | 2039-03-04 01:02:03 | 2039-03-04 23:59:00 |
      | EP-HALF-012 | 11:59:59pm | 2039-03-04 01:02:03 | 2039-03-04 23:59:59 |
      | EP-HALF-020 | 11 AM | 2039-03-04 01:02:03 | 2039-03-04 11:00:00 |
      | EP-HALF-021 | 11 Pm | 2039-03-04 01:02:03 | 2039-03-04 23:00:00 |
      | EP-HALF-022 | 11 pM | 2039-03-04 01:02:03 | 2039-03-04 23:00:00 |
      | EP-HALF-023 | 11 a.m. | 2039-03-04 01:02:03 | 2039-03-04 11:00:00 |
      | EP-HALF-024 | 11 P.M. | 2039-03-04 01:02:03 | 2039-03-04 23:00:00 |
      | EP-HALF-032 | 11:15   pm | 2039-03-04 01:02:03 | 2039-03-04 23:15:00 |
      | EP-HALF-033 | 11:15{U+0009}pm | 2039-03-04 01:02:03 | 2039-03-04 23:15:00 |
      | EP-HALF-034 | 11:15{U+00A0}pm | 2039-03-04 01:02:03 | 2039-03-04 23:15:00 |
      | EP-HALF-035 | 11:15{U+202F}pm | 2039-03-04 01:02:03 | 2039-03-04 23:15:00 |
      | EP-HALF-041 | at 11:15 pm | 2039-03-04 01:02:03 | 2039-03-04 23:15:00 |
      | EP-HALF-043 | at  11:15 pm | 2039-03-04 01:02:03 | 2039-03-04 23:15:00 |

  Scenario Outline: EP-HALF Morning and afternoon marks (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EP-HALF-013 | 0 am | 2039-03-04 01:02:03 |
      | EP-HALF-014 | 00:00 am | 2039-03-04 01:02:03 |
      | EP-HALF-015 | 0:30 am | 2039-03-04 01:02:03 |
      | EP-HALF-016 | 0:30 pm | 2039-03-04 01:02:03 |
      | EP-HALF-017 | 13:00 am | 2039-03-04 01:02:03 |
      | EP-HALF-018 | 13:00 pm | 2039-03-04 01:02:03 |
      | EP-HALF-019 | 12:60 pm | 2039-03-04 01:02:03 |
      | EP-HALF-025 | 11 p.m | 2039-03-04 01:02:03 |
      | EP-HALF-026 | 11 pm. | 2039-03-04 01:02:03 |
      | EP-HALF-027 | 11 p m | 2039-03-04 01:02:03 |
      | EP-HALF-028 | 11 a | 2039-03-04 01:02:03 |
      | EP-HALF-029 | 11p | 2039-03-04 01:02:03 |
      | EP-HALF-036 | 11:15-pm | 2039-03-04 01:02:03 |
      | EP-HALF-037 | pm 11:15 | 2039-03-04 01:02:03 |
      | EP-HALF-038 | 11:15 pm am | 2039-03-04 01:02:03 |
      | EP-HALF-039 | 11:15 noon | 2039-03-04 01:02:03 |
      | EP-HALF-040 | 1115 pm | 2039-03-04 01:02:03 |
      | EP-HALF-044 | @ 11:15 pm | 2039-03-04 01:02:03 |
      | EP-HALF-045 | on 11:15 pm | 2039-03-04 01:02:03 |
      | EP-HALF-046 | 11:15 pm o'clock | 2039-03-04 01:02:03 |
      | EP-HALF-047 | 11 o'clock | 2039-03-04 01:02:03 |
      | EP-HALF-048 | half past 11 | 2039-03-04 01:02:03 |
      | EP-HALF-049 | quarter to 5 | 2039-03-04 01:02:03 |

  @suspected-bug
  Scenario Outline: EP-HALF Morning and afternoon marks - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result | note |
      | EP-HALF-030 | 11:15a | 2039-03-04 01:02:03 | 2039-03-04 11:15:00 | the final letter is taken as a zone letter, so 11:15 p is a morning time |
      | EP-HALF-031 | 11:15 p | 2039-03-04 01:02:03 | 2039-03-04 11:15:00 | the final letter is taken as a zone letter, so 11:15 p is a morning time |

  @suspected-bug
  Scenario Outline: EP-HALF Morning and afternoon marks - suspected defects (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base | note |
      | EP-HALF-042 | At 11:15 PM | 2039-03-04 01:02:03 | the joining word is read in lower case only; expected 2039-03-04 23:15:00 |

  Scenario Outline: EP-NAMED Named times of day, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result |
      | EP-NAMED-001 | noon | 2039-03-04 01:02:03 | 2039-03-04 12:00:00 |
      | EP-NAMED-002 | NOON | 2039-03-04 01:02:03 | 2039-03-04 12:00:00 |
      | EP-NAMED-003 | Noon | 2039-03-04 01:02:03 | 2039-03-04 12:00:00 |
      | EP-NAMED-004 | midnight | 2039-03-04 01:02:03 | 2039-03-04 00:00:00 |
      | EP-NAMED-005 | MidNight | 2039-03-04 01:02:03 | 2039-03-04 00:00:00 |
      | EP-NAMED-006 | at noon | 2039-03-04 01:02:03 | 2039-03-04 12:00:00 |
      | EP-NAMED-007 | at midnight | 2039-03-04 01:02:03 | 2039-03-04 00:00:00 |

  Scenario Outline: EP-NAMED Named times of day (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the time "<text>" onto "<base>"
    Then it is refused

    Examples:
      | case | text | base |
      | EP-NAMED-008 | 12 noon | 2039-03-04 01:02:03 |
      | EP-NAMED-009 | 12:00 noon | 2039-03-04 01:02:03 |
      | EP-NAMED-010 | 12 midnight | 2039-03-04 01:02:03 |
      | EP-NAMED-011 | midday | 2039-03-04 01:02:03 |
      | EP-NAMED-012 | mid-night | 2039-03-04 01:02:03 |
      | EP-NAMED-013 | mid night | 2039-03-04 01:02:03 |
      | EP-NAMED-015 | noontime | 2039-03-04 01:02:03 |
      | EP-NAMED-016 | afternoon | 2039-03-04 01:02:03 |
      | EP-NAMED-017 | morning | 2039-03-04 01:02:03 |
      | EP-NAMED-018 | now | 2039-03-04 01:02:03 |

  @suspected-bug
  Scenario Outline: EP-NAMED Named times of day - suspected defects, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the time "<text>" onto "<base>"
    Then the result is "<result>"

    Examples:
      | case | text | base | result | note |
      | EP-NAMED-014 | noon pm | 2039-03-04 01:02:03 | 2039-03-04 12:00:00 | the surplus mark is ignored; expected a refusal |

  Scenario Outline: EP-NAMEDFULL Named times beside a date, case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then the result is "<result>"

    Examples:
      | case | text | result |
      | EP-NAMEDFULL-001 | noon 2039-03-04 | 2039-03-04 12:00:00 |
      | EP-NAMEDFULL-002 | 2039-03-04 noon | 2039-03-04 12:00:00 |
      | EP-NAMEDFULL-003 | 2039-03-04 at midnight | 2039-03-04 00:00:00 |
      | EP-NAMEDFULL-004 | midnight tomorrow | 2040-02-29 00:00:00 |
      | EP-NAMEDFULL-005 | tomorrow at midnight | 2040-02-29 00:00:00 |
      | EP-NAMEDFULL-006 | yesterday noon | 2040-02-27 12:00:00 |
      | EP-NAMEDFULL-007 | March 4 2039 at noon | 2039-03-04 12:00:00 |
      | EP-NAMEDFULL-009 | noon EST | 2040-02-28 12:00:00 |
      | EP-NAMEDFULL-013 | Friday noon | 2040-03-02 12:00:00 |

  Scenario Outline: EP-NAMEDFULL Named times beside a date (refused), case <case>
    Given the clock stands at "2040-02-28 10:20:30" in zone "Etc/UTC"
    When I read the text "<text>"
    Then it is refused

    Examples:
      | case | text |
      | EP-NAMEDFULL-008 | noon on March 4 2039 |
      | EP-NAMEDFULL-010 | 12 noon tomorrow |
      | EP-NAMEDFULL-011 | 12:00 noon tomorrow |
      | EP-NAMEDFULL-012 | noon at noon |
