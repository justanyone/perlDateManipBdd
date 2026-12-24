@date-comparison @portable @edge
Feature: Edge cases of ordering dates and durations

  Background:
    Given a fresh English ASCII parsing context with local zone "Etc/UTC"
    And numeric dates use month/day/year order
    And the fixed clock is "2040-02-28 10:20:30 Etc/UTC"

  Scenario Outline: Date values at calendar and zone limits: <case>
    Given two fresh date objects with the fixed context
    When I parse "<left>" into the first and "<right>" into the second
    Then the ordered parse statuses are [0, 0]
    When I compare the first object with the second without prior value reads
    Then the comparison result is <result>

    Examples:
      | case | left | right | result |
      | CMPE-FIRST-AND-LAST-YEAR | 0001-01-02 00:00:00 | 9999-12-30 23:59:59 | -1 |
      | CMPE-LAST-AND-FIRST-YEAR | 9999-12-30 23:59:59 | 0001-01-02 00:00:00 | 1 |
      | CMPE-LONDON-AND-GMT-WINTER | 2040-02-29 12:00:00 Europe/London | 2040-02-29 12:00:00 Etc/GMT | 0 |
      | CMPE-OVERLAP-EXPLICIT-OFFSETS | 2040-11-04 01:30:00-04:00 | 2040-11-04 01:30:00-05:00 | -1 |

  @observed-compatibility @suspected-bug
  Scenario: Two instants in one repeated local hour compare as equal
    Given two fresh date objects with the fixed context
    When I parse "2040-11-04 01:30:00 EDT" into the first and "2040-11-04 01:30:00 EST" into the second
    Then the ordered parse statuses are [0, 0]
    When I compare the first object with the second without prior value reads
    Then the comparison result is 0

  Scenario: An unset second value gives no result
    Given two fresh date objects with the fixed context
    When I leave the second unset after parsing the first
    And I compare the first object with the second without prior value reads
    Then the comparison result is null
    And their ordered errors remain ["", ""]

  Scenario: An unset first value gives no result
    Given two fresh date objects with the fixed context
    When I leave the first unset and parse the second
    And I compare the first object with the second without prior value reads
    Then the comparison result is null

  Scenario Outline: A comparison with a <other> instead of a date gives no result
    Given two fresh date objects with the fixed context
    When I compare the first value with a <other> instead of a date
    Then the comparison result is null

    Examples:
      | other |
      | text |
      | duration |

  Scenario Outline: Durations are ordered by their length: <case>
    When I compare duration "<left>" with duration "<right>"
    Then the duration parse statuses are <statuses>
    And the comparison result is <result>

    Examples:
      | case | left | right | statuses | result |
      | CMPD-EQUAL | 1:2:3 | 1:2:3 | [0, 0] | 0 |
      | CMPD-DAY-LONGER | 0:0:0:1:0:0:0 | 0:0:0:0:23:59:59 | [0, 0] | 1 |
      | CMPD-HOURS-SHORTER | 0:0:0:0:23:0:0 | 0:0:0:1:0:0:0 | [0, 0] | -1 |
      | CMPD-YEAR-LONGER-THAN-11-MONTHS | 1:0:0:0:0:0:0 | 0:11:0:0:0:0:0 | [0, 0] | 1 |
      | CMPD-NEGATIVE-SECOND | -0:0:0:0:0:0:1 | 0:0:0:0:0:0:0 | [0, 0] | -1 |
      | CMPD-WEEK-AND-DAYS | 0:0:1:0:0:0:0 | 0:0:0:7:0:0:0 | [0, 0] | 0 |
      | CMPD-MONTH-AND-DAYS | 0:1:0:0:0:0:0 | 0:0:4:2:0:0:0 | [0, 0] | 1 |
      | CMPD-BAD-LEFT | bad | 1:2:3 | [1, 0] | null |
      | CMPD-BAD-RIGHT | 1:2:3 | bad | [0, 1] | null |

  Scenario: A duration compared with a date gives no result
    When I compare duration "1:2:3" with an unset date
    Then the comparison result is null

  Scenario Outline: One-call text comparison at limits, <profile> profile: <case>
    Given the <profile>-text functional comparison profile
    When I compare date texts "<left>" and "<right>"
    Then the comparison result is <result>

    Examples:
      | case | profile | left | right | result |
      | CMPT-CUR-LIMITS | current | 0001-01-02 00:00:00 | 9999-12-30 23:59:59 | -1 |
      | CMPT-OLD-LIMITS | legacy | 0001-01-02 00:00:00 | 9999-12-30 23:59:59 | -1 |
      | CMPT-CUR-END-OF-DAY | current | 2040-02-29 24:00:00 | 2040-03-01 00:00:00 | 0 |
      | CMPT-OLD-END-OF-DAY | legacy | 2040-02-29 24:00:00 | 2040-03-01 00:00:00 | 0 |

  Scenario: A standard and a business duration are not comparable
    When I compare duration "0:0:0:1:0:0:0" with a business duration "0:0:0:1:0:0:0"
    Then the duration parse statuses are [0, 0]
    And the comparison result is null

  Scenario Outline: Durations with unknown length: <case>
    When I compare duration "<left>" with duration "<right>"
    Then the comparison result is <result>

    Examples:
      | case | left | right | result |
      | CMPD-ESTIMATED-LEFT | 1.5:0:0:0:0:0:0 | 1:0:0:0:0:0:0 | 1 |
      | CMPD-ESTIMATED-RIGHT | 1:0:0:0:0:0:0 | 1.5:0:0:0:0:0:0 | -1 |
