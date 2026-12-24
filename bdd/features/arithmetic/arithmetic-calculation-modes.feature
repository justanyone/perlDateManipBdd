@arithmetic @calculation
Feature: Calculate typed dates and intervals in named modes
  Modes are exact, semi, approx and their business forms. A calculation option
  list may hold "add", "subtract", "inverse", a mode name or "nonormalize".

  Background:
    Given the configuration:
      | setting       | value               |
      | language      | English             |
      | zone          | Etc/UTC             |
      | now           | 2040-02-28 10:20:30 |
      | date order    | month-day           |
      | omitted time  | midnight            |
      | first weekday | Monday              |
      | work week     | Monday-Friday       |
      | work hours    | 09:00-17:00         |
      | all-day work  | no                  |

  @ARITH-OO-DATE-DATE-MODES
  Scenario Outline: Find the interval between two dates for <case>
    Given date "a" is parsed from "<left>"
    And date "b" is parsed from "<right>"
    When "r" is calculated from "a" and "b" using "<mode>"
    Then the text of "r" is "<result>"

    Examples:
      | case                        | left                | right               | mode     | result        |
      | ARITH-OO-DATE-DATE-EXACT    | 2040-02-28 10:20:30 | 2040-03-01 10:20:30 | exact    | 0:0:0:0:48:0:0 |
      | ARITH-OO-DATE-DATE-SEMI     | 2040-02-28 10:20:30 | 2040-03-01 10:20:30 | semi     | 0:0:0:2:0:0:0 |
      | ARITH-OO-DATE-DATE-APPROX   | 2040-02-28 10:20:30 | 2040-03-01 10:20:30 | approx   | 0:1:-3:6:0:0:0 |
      | ARITH-OO-DATE-DATE-BUSINESS | 2040-03-01 10:00:00 | 2040-03-04 10:00:00 | business | 0:0:0:1:7:0:0 |
      | ARITH-OO-DATE-DATE-BSEMI    | 2040-03-01 10:00:00 | 2040-03-04 10:00:00 | bsemi    | 0:0:0:1:7:0:0 |
      | ARITH-OO-DATE-DATE-BAPPROX  | 2040-03-01 10:00:00 | 2040-03-04 10:00:00 | bapprox  | 0:0:0:1:7:0:0 |

  @ARITH-DATE-DATE-DIRECTION
  Scenario Outline: Direction of a long date difference in each mode for <case>
    Given date "a" is parsed from "<left>"
    And date "b" is parsed from "<right>"
    When "r" is calculated from "a" and "b" using "<args>"
    Then the text of "r" is "<result>"
    And "r" has type "<type>" and mode "<mode>"

    Examples:
      | case                  | left                | right               | args             | result             | type   | mode     |
      | ARITH-LONG-EXACT      | 2040-01-31 10:00:00 | 2041-03-15 11:30:45 | exact            | 0:0:0:0:9817:30:45 | exact  | standard |
      | ARITH-LONG-EXACT-BACK | 2041-03-15 11:30:45 | 2040-01-31 10:00:00 | exact            | 0:0:0:0:-9817:30:45 | exact | standard |
      | ARITH-LONG-EXACT-SUB  | 2040-01-31 10:00:00 | 2041-03-15 11:30:45 | subtract,exact   | 0:0:0:0:-9817:30:45 | exact | standard |
      | ARITH-LONG-EXACT-INV  | 2040-01-31 10:00:00 | 2041-03-15 11:30:45 | inverse,exact    | 0:0:0:0:-9817:30:45 | exact | standard |
      | ARITH-LONG-SEMI       | 2040-01-31 10:00:00 | 2041-03-15 11:30:45 | semi             | 0:0:58:3:1:30:45   | semi   | standard |
      | ARITH-LONG-SEMI-BACK  | 2041-03-15 11:30:45 | 2040-01-31 10:00:00 | semi             | 0:0:-58:3:1:30:45  | semi   | standard |
      | ARITH-LONG-SEMI-SUB   | 2040-01-31 10:00:00 | 2041-03-15 11:30:45 | subtract,semi    | 0:0:-58:3:1:30:45  | semi   | standard |
      | ARITH-LONG-SEMI-INV   | 2040-01-31 10:00:00 | 2041-03-15 11:30:45 | inverse,semi     | 0:0:-58:3:1:30:45  | semi   | standard |
      | ARITH-LONG-APPROX     | 2040-01-31 10:00:00 | 2041-03-15 11:30:45 | approx           | 1:2:-2:1:22:29:15  | approx | standard |
      | ARITH-LONG-APPROX-BACK | 2041-03-15 11:30:45 | 2040-01-31 10:00:00 | approx          | -1:2:+2:1:22:29:15 | approx | standard |
      | ARITH-LONG-APPROX-SUB | 2040-01-31 10:00:00 | 2041-03-15 11:30:45 | subtract,approx  | -1:2:+2:1:22:29:15 | approx | standard |
      | ARITH-LONG-APPROX-INV | 2040-01-31 10:00:00 | 2041-03-15 11:30:45 | inverse,approx   | -1:2:+2:1:22:29:15 | approx | standard |
      | ARITH-LONG-BUS        | 2040-01-31 10:00:00 | 2041-03-15 11:30:45 | business         | 0:0:0:293:1:30:45  | exact  | business |
      | ARITH-LONG-BUS-BACK   | 2041-03-15 11:30:45 | 2040-01-31 10:00:00 | business         | 0:0:0:-293:1:30:45 | exact  | business |
      | ARITH-LONG-BUS-SUB    | 2040-01-31 10:00:00 | 2041-03-15 11:30:45 | subtract,business | 0:0:0:-293:1:30:45 | exact | business |
      | ARITH-LONG-BUS-INV    | 2040-01-31 10:00:00 | 2041-03-15 11:30:45 | inverse,business | 0:0:0:-293:1:30:45 | exact  | business |
      | ARITH-LONG-BSEMI      | 2040-01-31 10:00:00 | 2041-03-15 11:30:45 | bsemi            | 0:0:58:3:1:30:45   | semi   | business |
      | ARITH-LONG-BSEMI-BACK | 2041-03-15 11:30:45 | 2040-01-31 10:00:00 | bsemi            | 0:0:-58:3:1:30:45  | semi   | business |
      | ARITH-LONG-BSEMI-SUB  | 2040-01-31 10:00:00 | 2041-03-15 11:30:45 | subtract,bsemi   | 0:0:-58:3:1:30:45  | semi   | business |
      | ARITH-LONG-BSEMI-INV  | 2040-01-31 10:00:00 | 2041-03-15 11:30:45 | inverse,bsemi    | 0:0:-58:3:1:30:45  | semi   | business |
      | ARITH-LONG-BAPPROX    | 2040-01-31 10:00:00 | 2041-03-15 11:30:45 | bapprox          | 1:2:-2:0:5:29:15   | approx | business |
      | ARITH-LONG-BAPPROX-BACK | 2041-03-15 11:30:45 | 2040-01-31 10:00:00 | bapprox        | -1:2:+2:1:1:0:0    | approx | business |
      | ARITH-LONG-BAPPROX-SUB | 2040-01-31 10:00:00 | 2041-03-15 11:30:45 | subtract,bapprox | -1:2:+2:0:5:29:15 | approx | business |
      | ARITH-LONG-BAPPROX-INV | 2040-01-31 10:00:00 | 2041-03-15 11:30:45 | inverse,bapprox | -1:2:+2:1:1:0:0    | approx | business |
      | ARITH-SHORT-SUB       | 2040-02-28 10:20:30 | 2040-03-01 10:20:30 | subtract         | 0:0:0:0:-48:0:0    | exact  | standard |
      | ARITH-SHORT-ADD       | 2040-02-28 10:20:30 | 2040-03-01 10:20:30 | add              | 0:0:0:0:48:0:0     | exact  | standard |
      | ARITH-SHORT-DEFAULT   | 2040-02-28 10:20:30 | 2040-03-01 10:20:30 | empty            | 0:0:0:0:48:0:0     | exact  | standard |
      | ARITH-SHORT-ADD-APPROX | 2040-02-28 10:20:30 | 2040-03-01 10:20:30 | add,approx      | 0:1:-3:6:0:0:0     | approx | standard |

  @ARITH-UPPERCASE-MODE @compatibility @disputed
  Scenario: An uppercase mode name is accepted and gives an empty difference
    Given date "a" is parsed from "2040-02-28 10:20:30"
    And date "b" is parsed from "2040-03-01 10:20:30"
    When "r" is calculated from "a" and "b" using "EXACT"
    Then "r" is accepted
    And the text of "r" is "0:0:0:0:0:0:0"

  @ARITH-DATE-DATE-REJECTED
  Scenario Outline: Refuse an unusable date difference for <case>
    Given date "a" is parsed from "<left>"
    And date "b" is parsed from "<right>"
    When "r" is calculated from "a" and "b" using "<args>"
    Then "r" is rejected

    Examples:
      | case                    | left                | right               | args            |
      | ARITH-MODE-UNKNOWN      | 2040-02-28 10:20:30 | 2040-03-01 10:20:30 | odd             |
      | ARITH-INVERSE-NO-MODE   | 2040-02-28 10:20:30 | 2040-03-01 10:20:30 | inverse         |
      | ARITH-TOO-MANY-OPTIONS  | 2040-02-28 10:20:30 | 2040-03-01 10:20:30 | subtract,exact,5 |
      | ARITH-LEFT-INVALID      | junk                | 2040-03-01 10:20:30 | exact           |
      | ARITH-RIGHT-INVALID     | 2040-02-28 10:20:30 | junk                | exact           |

  @ARITH-OO-OPERAND-PAIRINGS
  Scenario Outline: Calculate one typed operand pairing for <case>
    Given <leftkind> "a" is parsed from "<left>"
    And <rightkind> "b" is parsed from "<right>"
    When "r" is calculated from "a" and "b" using "<args>"
    Then "r" is <article> <resultkind>
    And the text of "r" is "<result>"

    Examples:
      | case                             | leftkind | left                | rightkind | right               | args     | article | resultkind | result              |
      | ARITH-OO-DATE-DATE-PAIRING-EXACT | date     | 2040-02-28 10:20:30 | date      | 2040-03-01 10:20:30 | exact    | an      | interval   | 0:0:0:0:48:0:0      |
      | ARITH-OO-DATE-DELTA-PAIRING      | date     | 2040-02-28 10:20:30 | interval  | 2 days              | add      | a       | date       | 2040-03-01 10:20:30 |
      | ARITH-OO-DELTA-DATE-PAIRING      | interval | 2 days              | date      | 2040-02-28 10:20:30 | add      | a       | date       | 2040-03-01 10:20:30 |
      | ARITH-OO-DELTA-DELTA-PAIRING     | interval | 2 days              | interval  | 3 hours             | add      | an      | interval   | 0:0:0:2:3:0:0       |
      | ARITH-OO-DELTA-DATE-SUBTRACT     | interval | 2 days              | date      | 2040-02-28 10:20:30 | subtract | a       | date       | 2040-02-26 10:20:30 |

  @ARITH-DELTA-DELTA
  Scenario Outline: Add or subtract two intervals for <case>
    Given interval "a" is parsed from "<left>"
    And interval "b" is parsed from "<right>"
    When "r" is calculated from "a" and "b" using "<args>"
    Then the text of "r" is "<result>"
    And "r" has type "<type>" and mode "<mode>"

    Examples:
      | case                          | left            | right            | args              | result         | type   | mode     |
      | ARITH-DD-SUB                  | 2 days          | 3 hours          | subtract          | 0:0:0:1:21:0:0 | semi   | standard |
      | ARITH-DD-NONORM               | 1 day           | -25 hours        | nonormalize       | 0:0:0:1:-25:0:0 | semi  | standard |
      | ARITH-DD-NORM                 | 1 day           | -25 hours        | add               | 0:0:0:0:-1:0:0 | semi   | standard |
      | ARITH-DD-SUB-NEGATIVE         | 1 day           | -25 hours        | subtract          | 0:0:0:2:1:0:0  | semi   | standard |
      | ARITH-DD-SUB-NONORM           | 1 day           | -25 hours        | subtract,subtract | 0:0:0:1:25:0:0 | semi   | standard |
      | ARITH-DD-MONTH-WEEK           | 1 month         | 2 weeks          | add               | 0:1:2:0:0:0:0  | approx | standard |
      | ARITH-DD-MONTH-WEEK-SUB       | 1 month         | 2 weeks          | subtract          | 0:1:-2:0:0:0:0 | approx | standard |
      | ARITH-DD-ESTIMATED-APPROX     | 1.5 hours       | 1 month          | add               | 0:1:0:0:1:30:0 | approx | standard |
      | ARITH-DD-ESTIMATED-APPROX-SUB | 1.5 hours       | 1 month          | subtract          | 0:-1:0:0:+1:30:0 | approx | standard |
      | ARITH-DD-BUSINESS             | 2 business days | 9 business hours | add               | 0:0:0:3:1:0:0  | exact  | business |
      | ARITH-DD-BUSINESS-SUB         | 2 business days | 9 business hours | subtract          | 0:0:0:0:7:0:0  | exact  | business |
      | ARITH-DD-WEEK-HOUR-SUB        | 1 week          | 1 hour           | subtract          | 0:0:0:6:23:0:0 | semi   | standard |

  @ARITH-DELTA-DELTA-REJECTED
  Scenario Outline: Refuse an unusable interval calculation for <case>
    Given interval "a" is parsed from "<left>"
    And interval "b" is parsed from "<right>"
    When "r" is calculated from "a" and "b" using "<args>"
    Then "r" is rejected

    Examples:
      | case                    | left            | right   | args              |
      | ARITH-DD-MIXED-MODES    | 2 business days | 3 hours | add               |
      | ARITH-DD-TOO-MANY       | 2 days          | 3 hours | add,add,add       |

  @ARITH-NO-RESULT
  Scenario Outline: Some operand combinations give no result at all for <case>
    Given <leftkind> "a" is parsed from "<left>"
    And <rightkind> "b" is parsed from "<right>"
    When "r" is calculated from "a" and "b"
    Then there is no result "r"

    Examples:
      | case                  | leftkind | left                | rightkind | right |
      | ARITH-BAD-DELTA-LEFT  | interval | junk                | interval  | 1 day |
      | ARITH-BAD-DELTA-RIGHT | interval | 1 day               | interval  | junk  |
      | ARITH-DELTA-BAD-DATE  | interval | 1 day               | date      | junk  |

  @ARITH-NOT-A-VALUE
  Scenario Outline: Plain text is not an operand for <case>
    Given <kind> "a" is parsed from "<left>"
    When "r" is calculated from "a" and the plain text "1 day"
    Then there is no result "r"

    Examples:
      | case              | kind     | left                |
      | ARITH-DATE-TEXT   | date     | 2040-02-28 10:20:30 |
      | ARITH-DELTA-TEXT  | interval | 1 day               |

  @ARITH-MONTH-END
  Scenario Outline: Month and year arithmetic clamps at month ends for <case>
    Given date "a" is parsed from "<start>"
    And interval "b" is parsed from "<interval>"
    When "r" is calculated from "a" and "b" using "<args>"
    Then the text of "r" is "<result>"

    Examples:
      | case                       | start               | interval           | args     | result              |
      | ARITH-END-JAN-PLUS-MONTH   | 2040-01-31 23:59:59 | 1 month            | add      | 2040-02-29 23:59:59 |
      | ARITH-END-JAN-MINUS-MONTH  | 2040-01-31 23:59:59 | 1 month            | subtract | 2039-12-31 23:59:59 |
      | ARITH-END-JAN-INVERSE      | 2040-01-31 23:59:59 | 1 month            | inverse  | 2039-12-31 23:59:59 |
      | ARITH-END-NEGATIVE-SUB     | 2040-01-31 23:59:59 | -1 month           | subtract | 2040-02-29 23:59:59 |
      | ARITH-END-LEAP-YEAR        | 2040-02-29 12:00:00 | 1 year             | add      | 2041-02-28 12:00:00 |
      | ARITH-END-LEAP-BACK        | 2040-02-29 12:00:00 | -1 year            | add      | 2039-02-28 12:00:00 |
      | ARITH-END-LEAP-FOUR        | 2040-02-29 12:00:00 | 4 years            | add      | 2044-02-29 12:00:00 |
      | ARITH-END-YEAR-MONTH       | 2040-01-31 23:59:59 | 1:-1:0:0:0:0:0     | add      | 2040-12-31 23:59:59 |
      | ARITH-END-MONTH-DAY        | 2041-03-31 00:00:00 | 1 month 1 day      | add      | 2041-05-01 00:00:00 |
      | ARITH-END-MONTH-DAY-SUB    | 2041-03-31 00:00:00 | 1 month 1 day      | subtract | 2041-02-27 00:00:00 |
      | ARITH-END-WEEK             | 2041-03-31 00:00:00 | 1 week             | add      | 2041-04-07 00:00:00 |
      | ARITH-END-NEGATIVE-HOURS   | 2041-03-31 00:00:00 | -25 hours          | add      | 2041-03-29 23:00:00 |
      | ARITH-END-MINUTES          | 2040-01-31 23:59:59 | 90 minutes         | add      | 2040-02-01 01:29:59 |

  @ARITH-INVERSE-IMPOSSIBLE
  Scenario Outline: An inverse calculation can have no answer for <case>
    Given date "a" is parsed from "<start>"
    And interval "b" is parsed from "<interval>"
    When "r" is calculated from "a" and "b" using "inverse"
    Then "r" is rejected

    Examples:
      | case                     | start               | interval |
      | ARITH-INV-CLAMPED-MONTH  | 2041-03-31 00:00:00 | 1 month  |
      | ARITH-INV-LEAP-DAY       | 2040-02-29 12:00:00 | 1 year   |
      | ARITH-INV-NEGATIVE-MONTH | 2040-01-31 23:59:59 | -1 month |

  @ARITH-LIMITS
  Scenario Outline: Refuse an interval beyond the supported size for <case>
    Given date "a" is parsed from "2040-01-01 00:00:00"
    And interval "b" is parsed from "<interval>" with options "nonormalize"
    When "r" is calculated from "a" and "b"
    Then "r" is rejected

    Examples:
      | case                 | interval             |
      | ARITH-LIMIT-YEARS    | 20000 years          |
      | ARITH-LIMIT-MONTHS   | 120001 months        |
      | ARITH-LIMIT-WEEKS    | 530001 weeks         |
      | ARITH-LIMIT-DAYS     | 3660001 days         |
      | ARITH-LIMIT-HOURS    | 87840001 hours       |
      | ARITH-LIMIT-MINUTES  | 5270400001 minutes   |
      | ARITH-LIMIT-SECONDS  | 316224000001 seconds |

  @ARITH-RANGE-END
  Scenario Outline: Calculations at the ends of the year range for <case>
    Given date "a" is parsed from "<start>"
    And interval "b" is parsed from "<interval>"
    When "r" is calculated from "a" and "b"
    Then "r" is rejected

    Examples:
      | case                  | start               | interval |
      | ARITH-RANGE-PAST-HOUR | 9999-12-31 00:00:00 | 24 hours |
      | ARITH-RANGE-FIRST-DAY | 0001-01-01 00:00:00 | -1 day   |

  @ARITH-RANGE-CRASH @compatibility @disputed
  Scenario Outline: A calendar result outside the year range does not complete for <case>
    Given date "a" is parsed from "<start>"
    And interval "b" is parsed from "<interval>"
    When "r" is calculated from "a" and "b"
    Then the calculation of "r" does not complete

    Examples:
      | case                  | start               | interval     |
      | ARITH-RANGE-PAST-DAY  | 9999-12-31 00:00:00 | 1 day        |
      | ARITH-RANGE-PAST-WEEK | 9999-12-31 00:00:00 | 1 week       |
      | ARITH-RANGE-BEFORE    | 2040-01-01 00:00:00 | -10000 years |

  @ARITH-BAD-DATE-OPERAND
  Scenario Outline: A date calculation with an invalid operand is rejected for <case>
    Given date "a" is parsed from "<date>"
    And interval "b" is parsed from "<interval>"
    When "r" is calculated from "a" and "b"
    Then "r" is rejected

    Examples:
      | case                  | date                | interval |
      | ARITH-BAD-DATE        | junk                | 1 day    |
      | ARITH-BAD-INTERVAL    | 2040-01-01 00:00:00 | junk     |

  @ARITH-INV-MONTHS
  Scenario Outline: The inverse of a month-bearing addition for <case>
    Given date "d" is parsed from "<date>"
    And interval "i" is parsed from "<interval>"
    When "r" is calculated from "d" and "i" using "inverse"
    Then the text of "r" is "<answer>"

    Examples:
      | case                               | date                | interval                | answer              |
      | 2040-01-31 1 month                 | 2040-01-31 12:00:00 | 1 month                 | 2039-12-31 12:00:00 |
      | 2040-02-29 1 month                 | 2040-02-29 12:00:00 | 1 month                 | 2040-01-29 12:00:00 |
      | 2040-04-02 1 month                 | 2040-04-02 12:00:00 | 1 month                 | 2040-03-02 12:00:00 |
      | 2040-02-29 -1 month                | 2040-02-29 12:00:00 | -1 month                | 2040-03-29 12:00:00 |
      | 2040-03-30 -1 month                | 2040-03-30 12:00:00 | -1 month                | 2040-04-30 12:00:00 |
      | 2040-01-31 1 month 1 week          | 2040-01-31 12:00:00 | 1 month 1 week          | 2039-12-24 12:00:00 |
      | 2040-03-31 1 month 1 week          | 2040-03-31 12:00:00 | 1 month 1 week          | 2040-02-24 12:00:00 |
      | 2040-02-29 0:1:0:0:0:0:0 business  | 2040-02-29 12:00:00 | 0:1:0:0:0:0:0 business  | 2040-01-30 09:00:00 |
      | 2040-07-02 0:1:0:0:0:0:0 business  | 2040-07-02 12:00:00 | 0:1:0:0:0:0:0 business  | 2040-06-01 09:00:00 |
      | 2040-02-29 0:-1:0:0:0:0:0 business | 2040-02-29 12:00:00 | 0:-1:0:0:0:0:0 business | 2040-03-29 12:00:00 |
      | 2040-01-31 1:0:0:1:0:0:0 business  | 2040-01-31 12:00:00 | 1:0:0:1:0:0:0 business  | 2039-01-28 09:00:00 |
      | 2040-05-01 1:0:0:1:0:0:0 business  | 2040-05-01 12:00:00 | 1:0:0:1:0:0:0 business  | 2039-04-29 09:00:00 |

  @ARITH-INV-MONTHS-NONE
  Scenario Outline: No date inverts the addition for <case>
    Given date "d" is parsed from "<date>"
    And interval "i" is parsed from "<interval>"
    When "r" is calculated from "d" and "i" using "inverse"
    Then "r" is rejected

    Examples:
      | case                               | date                | interval                |
      | 2040-03-31 1 month                 | 2040-03-31 12:00:00 | 1 month                 |
      | 2040-03-30 1 month                 | 2040-03-30 12:00:00 | 1 month                 |
      | 2040-01-31 -1 month                | 2040-01-31 12:00:00 | -1 month                |
      | 2040-01-31 0:1:0:0:0:0:0 business  | 2040-01-31 12:00:00 | 0:1:0:0:0:0:0 business  |
      | 2040-05-01 0:1:0:0:0:0:0 business  | 2040-05-01 12:00:00 | 0:1:0:0:0:0:0 business  |
      | 2040-06-01 0:-1:0:0:0:0:0 business | 2040-06-01 12:00:00 | 0:-1:0:0:0:0:0 business |
      | 2040-03-31 1:0:0:1:0:0:0 business  | 2040-03-31 12:00:00 | 1:0:0:1:0:0:0 business  |
