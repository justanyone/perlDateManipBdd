@arithmetic @dst @business
Feature: Calculate across daylight transitions and business boundaries
  Cases with a named zone override the local zone. Founders Day is added only
  where stated.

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

  @ARITH-DST-EDGES
  Scenario Outline: Add one elapsed hour around a daylight transition for <case>
    Given date "a" is parsed from "<start>"
    And interval "b" is parsed from "1 hour"
    When "r" is calculated from "a" and "b"
    Then the text of "r" is "<result>"

    Examples:
      | case                            | start                               | result              |
      | ARITH-DST-SPRING-BEFORE-ELAPSED | 2040-03-11 01:30:00 America/Chicago | 2040-03-11 03:30:00 |
      | ARITH-DST-SPRING-AFTER-ELAPSED  | 2040-03-11 03:30:00 America/Chicago | 2040-03-11 04:30:00 |
      | ARITH-DST-FALL-BEFORE-ELAPSED   | 2040-11-04 00:30:00 America/Chicago | 2040-11-04 01:30:00 |
      | ARITH-DST-FALL-AT-OVERLAP       | 2040-11-04 01:30:00 America/Chicago | 2040-11-04 02:30:00 |
      | ARITH-DST-FALL-AFTER-ELAPSED    | 2040-11-04 02:30:00 America/Chicago | 2040-11-04 03:30:00 |

  @ARITH-DST-GAP
  Scenario: Reject a nonexistent spring wall-clock time
    Given date "a" is parsed from "2040-03-11 02:00:00 America/Chicago"
    And interval "b" is parsed from "1 hour"
    Then the status of "a" is 1
    When "r" is calculated from "a" and "b"
    Then "r" is rejected
    When "r" is read back
    Then the text of "r" is ""

  @ARITH-DST-CALENDAR-VERSUS-ELAPSED
  Scenario Outline: Distinguish a calendar day from elapsed hours through the spring transition for <case>
    Given date "a" is parsed from "2040-03-10 12:00:00 America/Chicago"
    And interval "b" is parsed from "<interval>"
    When "r" is calculated from "a" and "b"
    Then the text of "r" is "<result>"

    Examples:
      | case                          | interval | result              |
      | ARITH-DST-SPRING-CALENDAR-DAY | 1 day    | 2040-03-11 12:00:00 |
      | ARITH-DST-SPRING-ELAPSED-24H  | 24 hours | 2040-03-11 13:00:00 |

  @ARITH-DST-MORE
  Scenario Outline: Calendar and elapsed steps near daylight transitions for <case>
    Given date "a" is parsed from "<start> America/Chicago"
    And interval "b" is parsed from "<interval>"
    When "r" is calculated from "a" and "b" using "<args>"
    Then the text of "r" is "<result>"

    Examples:
      | case                         | start               | interval | args    | result              |
      | ARITH-DST-DAY-INTO-GAP       | 2040-03-10 02:30:00 | 1 day    | add     | 2040-03-11 03:30:00 |
      | ARITH-DST-MONTH-INTO-GAP     | 2040-04-11 02:30:00 | -1 month | add     | 2040-03-11 01:30:00 |
      | ARITH-DST-HOUR-BACK          | 2040-03-11 03:30:00 | -1 hour  | add     | 2040-03-11 01:30:00 |
      | ARITH-DST-HOUR-INVERSE       | 2040-03-11 03:30:00 | 1 hour   | inverse | 2040-03-11 01:30:00 |
      | ARITH-DST-OVERLAP-INVERSE    | 2040-11-04 01:30:00 | 1 hour   | inverse | 2040-11-04 01:30:00 |
      | ARITH-DST-OVERLAP-BACK       | 2040-11-04 02:30:00 | -1 hour  | add     | 2040-11-04 01:30:00 |
      | ARITH-DST-DAY-OVER-FALL      | 2040-11-03 01:30:00 | 1 day    | add     | 2040-11-04 01:30:00 |
      | ARITH-DST-MONTH-OVER-FALL    | 2040-10-04 01:30:00 | 1 month  | add     | 2040-11-04 01:30:00 |
      | ARITH-DST-DAY-INVERSE        | 2040-03-11 03:30:00 | 1 day    | inverse | 2040-03-10 03:30:00 |

  @ARITH-DST-INVERSE-GAP
  Scenario: An inverse month step whose answer falls in the gap has no answer
    Given date "a" is parsed from "2040-04-11 02:30:00 America/Chicago"
    And interval "b" is parsed from "1 month"
    When "r" is calculated from "a" and "b" using "inverse"
    Then "r" is rejected

  @ARITH-DST-DIFFERENCE
  Scenario Outline: Difference across a daylight transition for <case>
    Given date "a" is parsed from "<left> America/Chicago"
    And date "b" is parsed from "<right> America/Chicago"
    When "r" is calculated from "a" and "b" using "<mode>"
    Then the text of "r" is "<result>"

    Examples:
      | case                       | left                | right               | mode     | result         |
      | ARITH-DST-DIFF-SPRING      | 2040-03-10 12:00:00 | 2040-03-12 12:00:00 | exact    | 0:0:0:0:47:0:0 |
      | ARITH-DST-DIFF-SPRING-SEMI | 2040-03-10 12:00:00 | 2040-03-12 12:00:00 | semi     | 0:0:0:2:0:0:0  |
      | ARITH-DST-DIFF-SPRING-APPR | 2040-03-10 12:00:00 | 2040-03-12 12:00:00 | approx   | 0:0:0:2:0:0:0  |
      | ARITH-DST-DIFF-SPRING-BUS  | 2040-03-10 12:00:00 | 2040-03-12 12:00:00 | business | 0:0:0:0:3:0:0  |
      | ARITH-DST-DIFF-FALL        | 2040-11-03 12:00:00 | 2040-11-05 12:00:00 | exact    | 0:0:0:0:49:0:0 |
      | ARITH-DST-DIFF-FALL-SEMI   | 2040-11-03 12:00:00 | 2040-11-05 12:00:00 | semi     | 0:0:0:2:0:0:0  |

  @ARITH-CROSS-ZONE
  Scenario Outline: Compare equal wall clocks in Chicago and New York for <case>
    Given date "a" is parsed from "2040-03-10 12:00:00 America/Chicago"
    And date "b" is parsed from "2040-03-10 12:00:00 America/New_York"
    When "r" is calculated from "a" and "b" using "<mode>"
    Then the fields of "r" are "0:0:0:0:-1:0:0"

    Examples:
      | case              | mode   |
      | ARITH-CROSS-ZONE  | exact  |
      | ARITH-CROSS-SEMI  | semi   |
      | ARITH-CROSS-APPR  | approx |

  @ARITH-CROSS-ZONE-BUSINESS
  Scenario Outline: Business differences need one zone for <case>
    Given date "a" is parsed from "2040-03-10 12:00:00 America/Chicago"
    And date "b" is parsed from "2040-03-10 12:00:00 America/New_York"
    When "r" is calculated from "a" and "b" using "<mode>"
    Then "r" is rejected

    Examples:
      | case                | mode     |
      | ARITH-CROSS-BUS     | business |
      | ARITH-CROSS-BSEMI   | bsemi    |
      | ARITH-CROSS-BAPPROX | bapprox  |

  @ARITH-BUSINESS-ENDPOINTS
  Scenario Outline: Classify a workday hour boundary for <case>
    Given date "a" is parsed from "<time>"
    When "a" is asked whether it is a business day checking the time
    Then the answer is <answer>

    Examples:
      | case                    | time                | answer |
      | BUSINESS-HOURS-BEFORE   | 2040-03-01 08:59:59 | no     |
      | BUSINESS-HOURS-AT-START | 2040-03-01 09:00:00 | yes    |
      | BUSINESS-HOURS-AT-END   | 2040-03-01 17:00:00 | yes    |
      | BUSINESS-HOURS-AFTER    | 2040-03-01 17:00:01 | no     |
      | BUSINESS-HOURS-WEEKEND  | 2040-03-03 12:00:00 | no     |

  @ARITH-BUSINESS-DATE-ONLY
  Scenario Outline: Ignore the clock when classifying a business day for <case>
    Given the holiday "2040-03-05" is named "Founders Day"
    And date "a" is parsed from "<time>"
    When "a" is asked whether it is a business day ignoring the time
    Then the answer is <answer>

    Examples:
      | case                  | time                | answer |
      | BUSINESS-DATE-EARLY   | 2040-03-01 08:59:59 | yes    |
      | BUSINESS-DATE-LATE    | 2040-03-01 17:00:01 | yes    |
      | BUSINESS-DATE-HOLIDAY | 2040-03-05 12:00:00 | no     |

  @ARITH-BUSINESS-WEEKEND
  Scenario: Carry business hours over a weekend
    Given date "a" is parsed from "2040-03-02 16:00:00"
    And interval "b" is parsed from "2 business hours"
    When "r" is calculated from "a" and "b"
    Then the text of "r" is "2040-03-05 10:00:00"

  @ARITH-BUSINESS-HOLIDAY
  Scenario: Carry business hours over the named Founders Day holiday
    Given the holiday "2040-03-05" is named "Founders Day"
    And date "a" is parsed from "2040-03-02 16:00:00"
    And interval "b" is parsed from "2 business hours"
    When "r" is calculated from "a" and "b"
    Then the text of "r" is "2040-03-06 10:00:00"

  @ARITH-BUSINESS-ADD
  Scenario Outline: Apply a business interval for <case>
    Given date "a" is parsed from "<start>"
    And interval "b" is parsed from "<interval>"
    When "r" is calculated from "a" and "b" using "<args>"
    Then the text of "r" is "<result>"

    Examples:
      | case                    | start               | interval            | args     | result              |
      | BUS-DAY-ADD             | 2040-03-02 16:00:00 | 1 business day      | add      | 2040-03-05 16:00:00 |
      | BUS-DAY-SUB             | 2040-03-02 16:00:00 | 1 business day      | subtract | 2040-03-01 16:00:00 |
      | BUS-DAY-INVERSE         | 2040-03-02 16:00:00 | 1 business day      | inverse  | 2040-03-01 16:00:00 |
      | BUS-DAYS-TWO-SUB        | 2040-03-02 16:00:00 | 2 business days     | subtract | 2040-02-29 16:00:00 |
      | BUS-DAY-NEGATIVE-SUB    | 2040-03-02 16:00:00 | -1 business day     | subtract | 2040-03-05 16:00:00 |
      | BUS-HOURS-NINE          | 2040-03-02 16:00:00 | 9 business hours    | add      | 2040-03-06 09:00:00 |
      | BUS-HOURS-NINE-SUB      | 2040-03-02 16:00:00 | 9 business hours    | subtract | 2040-03-01 15:00:00 |
      | BUS-HOURS-NEGATIVE      | 2040-03-02 16:00:00 | -2 business hours   | add      | 2040-03-02 14:00:00 |
      | BUS-HOURS-NEGATIVE-SUB  | 2040-03-02 16:00:00 | -2 business hours   | subtract | 2040-03-05 10:00:00 |
      | BUS-WEEK                | 2040-03-02 16:00:00 | 1 business week     | add      | 2040-03-09 16:00:00 |
      | BUS-WEEK-SUB            | 2040-03-02 16:00:00 | 1 business week     | subtract | 2040-02-24 16:00:00 |
      | BUS-MONTH               | 2040-03-02 16:00:00 | 1 business month    | add      | 2040-04-02 16:00:00 |
      | BUS-MONTH-INVERSE       | 2040-03-02 16:00:00 | 1 business month    | inverse  | 2040-02-02 16:00:00 |
      | BUS-MONTH-NEGATIVE      | 2040-03-02 16:00:00 | -1 business month   | add      | 2040-02-02 16:00:00 |
      | BUS-YEAR                | 2040-03-02 16:00:00 | 1 business year     | add      | 2041-03-04 09:00:00 |
      | BUS-YEAR-INVERSE        | 2040-03-02 16:00:00 | 1 business year     | inverse  | 2039-03-02 16:00:00 |
      | BUS-MINUTES             | 2040-03-02 16:00:00 | 30 business minutes | add      | 2040-03-02 16:30:00 |
      | BUS-SECOND-SUB          | 2040-03-02 16:00:00 | 1 business second   | subtract | 2040-03-02 15:59:59 |
      | BUS-START-WEEKEND       | 2040-03-03 12:00:00 | 0 business days     | add      | 2040-03-05 09:00:00 |
      | BUS-START-EARLY         | 2040-03-02 08:00:00 | 0 business days     | add      | 2040-03-02 09:00:00 |
      | BUS-START-LATE          | 2040-03-02 18:00:00 | 0 business days     | add      | 2040-03-05 09:00:00 |
      | BUS-WEEKEND-HOUR        | 2040-03-03 12:00:00 | 1 business hour     | add      | 2040-03-05 10:00:00 |
      | BUS-WEEKEND-HOUR-BACK   | 2040-03-03 12:00:00 | -1 business hour    | add      | 2040-03-02 16:00:00 |
      | BUS-END-PLUS-HOUR       | 2040-03-02 17:00:00 | 1 business hour     | add      | 2040-03-05 10:00:00 |
      | BUS-END-INVERSE         | 2040-03-02 17:00:00 | 1 business hour     | inverse  | 2040-03-02 16:00:00 |
      | BUS-OPEN-INVERSE        | 2040-03-02 09:00:00 | 1 business hour     | inverse  | 2040-03-01 16:00:00 |
      | BUS-END-MONTH-INVERSE   | 2040-03-02 17:00:00 | 1 business month    | inverse  | 2040-02-03 09:00:00 |
      | BUS-MONTH-END-CLAMP     | 2040-03-31 10:00:00 | 1 business month    | add      | 2040-04-30 10:00:00 |

  @ARITH-BUSINESS-INVERSE-NONE
  Scenario Outline: An inverse business step from outside working time has no answer for <case>
    Given date "a" is parsed from "<start>"
    And interval "b" is parsed from "<interval>"
    When "r" is calculated from "a" and "b" using "inverse"
    Then "r" is rejected

    Examples:
      | case                  | start               | interval        |
      | BUS-INV-WEEKEND       | 2040-03-03 12:00:00 | 0 business days |
      | BUS-INV-EARLY         | 2040-03-02 08:00:00 | 1 business hour |
      | BUS-INV-LATE          | 2040-03-02 18:00:00 | 1 business hour |

  @ARITH-BUSINESS-CONFIGURED
  Scenario Outline: Work week, hours, holidays and whole-day work change the result for <case>
    Given the setting "<setting>" is "<value>"
    And date "a" is parsed from "2040-03-02 16:00:00"
    And interval "b" is parsed from "<interval>"
    When "r" is calculated from "a" and "b"
    Then the text of "r" is "<result>"

    Examples:
      | case                 | setting      | value           | interval         | result              |
      | BUS-CFG-ALL-DAY-HOUR | all-day work | yes             | 2 business hours | 2040-03-02 18:00:00 |
      | BUS-CFG-ALL-DAY-DAY  | all-day work | yes             | 1 business day   | 2040-03-05 16:00:00 |
      | BUS-CFG-SATURDAY     | work week    | Monday-Saturday | 2 business days  | 2040-03-05 16:00:00 |
      | BUS-CFG-HALF-HOURS   | work hours   | 08:30-16:30     | 2 business hours | 2040-03-05 10:00:00 |

  @ARITH-BUSINESS-HOLIDAY-MONTH
  Scenario Outline: A holiday moves a business result for <case>
    Given the holiday "<holiday>" is named "Founders Day"
    And date "a" is parsed from "<start>"
    And interval "b" is parsed from "<interval>"
    When "r" is calculated from "a" and "b" using "<args>"
    Then the text of "r" is "<result>"

    Examples:
      | case                   | holiday    | start               | interval          | args    | result              |
      | BUS-HOL-HOURS-BACK     | 2040-03-05 | 2040-03-06 09:00:00 | -2 business hours | add     | 2040-03-02 15:00:00 |
      | BUS-HOL-MONTH          | 2040-03-02 | 2040-02-02 16:00:00 | 1 business month  | add     | 2040-03-05 09:00:00 |
      | BUS-HOL-MONTH-INVERSE  | 2040-03-02 | 2040-02-02 16:00:00 | 1 business month  | inverse | 2040-01-02 16:00:00 |

  @BUSINESS-NEXT-HOLIDAY-MUTATION
  Scenario: Mutate a date when seeking the next business day across a holiday
    Given the holiday "2040-03-05" is named "Founders Day"
    And date "a" is parsed from "2040-03-02 16:00:00"
    When "a" moves to the next business day by 1 checking the time
    Then the operation returns no value
    And the text of "a" is "2040-03-06 16:00:00"

  @BUSINESS-MOVE
  Scenario Outline: Move to another business day for <case>
    Given the holiday "2040-03-05" is named "Founders Day"
    And date "a" is parsed from "<start>"
    When "a" moves to the <way> business day by <count> <how> the time
    Then the text of "a" is "<result>"

    Examples:
      | case                  | start               | way      | count | how      | result              |
      | BUS-NEXT-ZERO         | 2040-03-02 16:00:00 | next     | 0     | ignoring | 2040-03-02 16:00:00 |
      | BUS-NEXT-TWO          | 2040-03-02 16:00:00 | next     | 2     | ignoring | 2040-03-07 16:00:00 |
      | BUS-NEXT-WEEKEND      | 2040-03-03 16:00:00 | next     | 0     | ignoring | 2040-03-06 16:00:00 |
      | BUS-NEXT-WEEKEND-TIME | 2040-03-03 16:00:00 | next     | 0     | checking | 2040-03-06 09:00:00 |
      | BUS-NEXT-LATE         | 2040-03-02 18:00:00 | next     | 0     | ignoring | 2040-03-02 18:00:00 |
      | BUS-NEXT-LATE-TIME    | 2040-03-02 18:00:00 | next     | 1     | checking | 2040-03-07 09:00:00 |
      | BUS-NEXT-EARLY-TIME   | 2040-03-02 07:00:00 | next     | 0     | checking | 2040-03-02 09:00:00 |
      | BUS-PREV-ONE          | 2040-03-02 16:00:00 | previous | 1     | ignoring | 2040-03-01 16:00:00 |
      | BUS-PREV-TWO          | 2040-03-02 16:00:00 | previous | 2     | ignoring | 2040-02-29 16:00:00 |
      | BUS-PREV-WEEKEND-ZERO | 2040-03-03 16:00:00 | previous | 0     | ignoring | 2040-03-06 16:00:00 |
      | BUS-PREV-WEEKEND-ONE  | 2040-03-03 16:00:00 | previous | 1     | ignoring | 2040-03-02 16:00:00 |
      | BUS-PREV-WEEKEND-TIME | 2040-03-03 16:00:00 | previous | 1     | checking | 2040-03-02 09:00:00 |
      | BUS-PREV-LATE-TIME    | 2040-03-02 18:00:00 | previous | 0     | checking | 2040-03-06 09:00:00 |
      | BUS-PREV-EARLY-TIME   | 2040-03-02 07:00:00 | previous | 1     | checking | 2040-03-01 09:00:00 |

  @BUSINESS-NEAREST
  Scenario Outline: Move to the nearest business day for <case>
    Given the holiday "2040-03-05" is named "Founders Day"
    And date "a" is parsed from "<start>"
    When "a" moves to the nearest business day
    Then the text of "a" is "<result>"

    Examples:
      | case                  | start               | result              |
      | BUS-NEAR-SATURDAY     | 2040-03-03 16:00:00 | 2040-03-02 16:00:00 |
      | BUS-NEAR-SUNDAY       | 2040-03-04 16:00:00 | 2040-03-06 16:00:00 |
      | BUS-NEAR-HOLIDAY      | 2040-03-05 16:00:00 | 2040-03-06 16:00:00 |
      | BUS-NEAR-WORKDAY      | 2040-03-02 16:00:00 | 2040-03-02 16:00:00 |
      | BUS-NEAR-PLAIN-SAT    | 2040-03-10 10:00:00 | 2040-03-09 10:00:00 |
      | BUS-NEAR-PLAIN-SUN    | 2040-03-11 10:00:00 | 2040-03-12 10:00:00 |

  @BUSINESS-NEAREST-PREFERENCE
  Scenario Outline: The tie preference picks the side for <case>
    Given the holiday "2040-03-05" is named "Founders Day"
    And date "a" is parsed from "2040-03-04 16:00:00"
    When "a" moves to the nearest business day preferring <side>
    Then the text of "a" is "<result>"

    Examples:
      | case             | side    | result              |
      | BUS-NEAR-EARLIER | earlier | 2040-03-02 16:00:00 |
      | BUS-NEAR-LATER   | later   | 2040-03-06 16:00:00 |

  @BUSINESS-NEAREST-SETTING
  Scenario Outline: The configured preference applies without an argument for <case>
    Given the holiday "2040-03-05" is named "Founders Day"
    And the setting "tomorrow first" is "<value>"
    And date "a" is parsed from "2040-03-04 16:00:00"
    When "a" moves to the nearest business day
    Then the text of "a" is "<result>"

    Examples:
      | case                  | value | result              |
      | BUS-NEAR-CFG-TOMORROW | yes   | 2040-03-06 16:00:00 |
      | BUS-NEAR-CFG-EARLIER  | no    | 2040-03-02 16:00:00 |

  @BUSINESS-INVALID-OBJECT
  Scenario: Report an invalid date object without mutation
    Given date "a" is parsed from "not a date"
    When "a" is asked whether it is a business day checking the time
    Then the answer is absent
    When "a" moves to the next business day by 1 ignoring the time
    Then "a" is rejected

  @BUSINESS-INVALID-MOVES
  Scenario Outline: Moving an invalid date leaves it invalid for <case>
    Given date "a" is parsed from "not a date"
    When "a" moves to the <way> business day
    Then "a" is rejected

    Examples:
      | case              | way     |
      | BUS-BAD-NEAREST   | nearest |

  @BUSINESS-INVALID-PREVIOUS
  Scenario: Moving an invalid date backwards leaves it invalid
    Given date "a" is parsed from "not a date"
    When "a" moves to the previous business day by 1 ignoring the time
    Then "a" is rejected
