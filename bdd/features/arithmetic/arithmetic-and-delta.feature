@arithmetic @delta
Feature: Calculate civil-field changes and manage intervals
  Interval field records are ordered year, month, week, day, hour, minute,
  second. Values were observed on the reference implementation.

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

  @ARITH-DIFF
  Scenario Outline: Signed clock difference between two civil timestamps for <case>
    When civil "difference" is applied to "<from>" and "<to>"
    Then the civil result is "<result>"

    Examples:
      | case                    | from                | to                  | result    |
      | ARITH-DIFF-FORWARD      | 2040-02-28 10:20:30 | 2040-03-01 11:22:33 | 49:2:3    |
      | ARITH-DIFF-REVERSE-LEAP | 2040-03-01 00:00:00 | 2040-02-29 23:59:59 | 0:0:-1    |
      | ARITH-DIFF-EQUAL        | 2040-03-01 00:00:00 | 2040-03-01 00:00:00 | 0:0:0     |
      | ARITH-DIFF-SAME-DAY     | 2040-03-01 01:00:00 | 2040-03-01 02:03:04 | 1:3:4     |
      | ARITH-DIFF-SAME-DAY-NEG | 2040-03-01 02:00:00 | 2040-03-01 01:00:01 | 0:-59:-59 |
      | ARITH-DIFF-LEAP-YEAR    | 2041-01-01 00:00:00 | 2040-01-01 00:00:00 | -8784:0:0 |

  @ARITH-DAYS
  Scenario Outline: Move a civil date by calendar days for <case>
    When civil "add days" is applied to "<date>" and "<days>" with subtraction "<subtract>"
    Then the civil result is "<result>"

    Examples:
      | case                         | date                | days | subtract | result              |
      | ARITH-DAYS-FORWARD           | 2040-02-28          | 2    | no       | 2040-03-01          |
      | ARITH-DAYS-SUBTRACT-DATETIME | 2040-03-01 10:20:30 | 1    | yes      | 2040-02-29 10:20:30 |
      | ARITH-DAYS-ZERO              | 2040-12-31          | 0    | no       | 2040-12-31          |
      | ARITH-DAYS-NEGATIVE          | 2040-03-01          | -1   | no       | 2040-02-29          |
      | ARITH-DAYS-NEXT-YEAR         | 2040-12-31          | 1    | no       | 2041-01-01          |
      | ARITH-DAYS-LEAP-SPAN         | 2041-01-01          | 366  | yes      | 2040-01-01          |
      | ARITH-DAYS-DOUBLE-NEGATIVE   | 2040-02-28          | -1   | yes      | 2040-02-29          |
      | ARITH-DAYS-CENTURY           | 2100-02-28          | 1    | no       | 2100-03-01          |

  @ARITH-DATE-DELTA
  Scenario Outline: Apply an interval field record to civil fields for <case>
    When civil "add interval" is applied to "<date>" and "<delta>" with subtraction "<subtract>"
    Then the civil result is "<result>"

    Examples:
      | case                       | date                | delta          | subtract | result              |
      | ARITH-DELTA-YEAR-MONTH     | 2040-01-31 23:59:59 | 1:1:0:0:0:0:2  | no       | 2041-03-01 00:00:01 |
      | ARITH-DELTA-WEEK-DAY-TIME  | 2040-02-28 10:20:30 | 0:0:1:2:3:4:5  | no       | 2040-03-08 13:24:35 |
      | ARITH-DELTA-MIXED-SUBTRACT | 2040-03-01 00:00:00 | 0:0:0:-1:0:0:1 | yes      | 2040-03-01 23:59:59 |
      | ARITH-DELTA-CLAMP-SUBTRACT | 2040-03-31 00:00:00 | 0:1:0:0:0:0:0  | yes      | 2040-02-29 00:00:00 |
      | ARITH-DELTA-LEAP-DAY-YEAR  | 2040-02-29 00:00:00 | 1:0:0:0:0:0:0  | no       | 2041-02-28 00:00:00 |
      | ARITH-DELTA-MONTH-BACK     | 2040-01-15 00:00:00 | 0:-1:0:0:0:0:0 | no       | 2039-12-15 00:00:00 |
      | ARITH-DELTA-MONTH-NEW-YEAR | 2040-12-15 00:00:00 | 0:1:0:0:0:0:0  | no       | 2041-01-15 00:00:00 |

  @ARITH-DATE-TIME
  Scenario Outline: Apply clock fields to a civil timestamp for <case>
    When civil "add clock" is applied to "<date>" and "<clock>" with subtraction "<subtract>"
    Then the civil result is "<result>"

    Examples:
      | case                     | date                | clock       | subtract | result              |
      | ARITH-TIME-CARRY         | 2040-02-29 23:59:59 | 0:0:2       | no       | 2040-03-01 00:00:01 |
      | ARITH-TIME-NEGATIVE      | 2040-03-01 00:00:00 | -1:-2:-3    | no       | 2040-02-29 22:57:57 |
      | ARITH-TIME-OUTSIDE-RANGE | 2040-12-31 00:00:00 | 25:61:61    | no       | 2041-01-01 02:02:01 |
      | ARITH-TIME-SUBTRACT      | 2040-01-01 00:00:00 | 0:0:1       | yes      | 2039-12-31 23:59:59 |
      | ARITH-TIME-DOUBLE-NEG    | 2040-01-01 00:00:00 | -25:-61:-61 | yes      | 2040-01-02 02:02:01 |
      | ARITH-TIME-TWO-DAYS      | 2040-12-31 23:00:00 | 48:0:0      | no       | 2041-01-02 23:00:00 |
      | ARITH-TIME-MONTH-END     | 2040-01-31 23:00:00 | 1:0:0       | no       | 2040-02-01 00:00:00 |
      | ARITH-TIME-BORROW        | 2040-03-01 00:00:00 | 0:0:-1      | no       | 2040-02-29 23:59:59 |
      | ARITH-TIME-BIG-MINUTES   | 2040-01-01 12:00:00 | 0:-90:0     | no       | 2040-01-01 10:30:00 |
      | ARITH-TIME-BIG-SECONDS   | 2040-01-01 12:00:00 | 0:0:-3700   | no       | 2040-01-01 10:58:20 |

  @ARITH-COMBINE-TIMES
  Scenario Outline: Combine signed clock fields for <case>
    When civil "combine" is applied to "<left>" and "<right>" with subtraction "<subtract>"
    Then the civil result is "<result>"

    Examples:
      | case                            | left    | right    | subtract | result    |
      | ARITH-COMBINE-ADD               | 1:59:59 | 2:2:2    | no       | 4:2:1     |
      | ARITH-COMBINE-SUBTRACT-NEGATIVE | 0:0:0   | 1:2:3    | yes      | -1:-2:-3  |
      | ARITH-COMBINE-BOTH-NEGATIVE     | 0:-30:0 | 0:0:-45  | no       | 0:-30:-45 |
      | ARITH-COMBINE-SIGN-CHANGE       | 10:0:0  | 10:30:30 | yes      | 0:-30:-30 |
      | ARITH-COMBINE-FULL-DAY          | 23:59:59 | 0:0:1   | no       | 24:0:0    |

  @DELTA-CREATE-EMPTY
  Scenario: Create an empty interval
    When interval "a" is created empty
    Then the fields of "a" are "0:0:0:0:0:0:0"
    And "a" has type "exact" and mode "standard"

  @DELTA-PARSE
  Scenario Outline: Parse interval text with an option record for <case>
    When interval "a" is parsed from "<text>" with options "<options>"
    Then the status of "a" is <status>
    And the fields of "a" are "<result>"
    And "a" has type "<type>" and mode "<mode>"

    Examples:
      | case                           | text            | options        | status | result         | mode     | type      |
      | DELTA-PARSE-COMPACT-1          | 5               | omitted        | 0      | 0:0:0:0:0:0:5  | standard | exact     |
      | DELTA-PARSE-COMPACT-7          | 1:2:3:4:5:6:7   | omitted        | 0      | 1:2:3:4:5:6:7  | standard | approx    |
      | DELTA-PARSE-BUSINESS           | 2 business days | omitted        | 0      | 0:0:0:2:0:0:0  | business | exact     |
      | DELTA-PARSE-FRACTION-ESTIMATED | 1.5 hours       | type=estimated | 0      | 0:0:0:0:1:30:0 | standard | estimated |

  @DELTA-PARSE-ARGUMENTS
  Scenario Outline: Positional and record parse options for <case>
    When interval "a" is parsed from "25 hours" with options "<options>"
    Then "a" is accepted
    And the fields of "a" are "<fields>"
    And "a" has type "exact" and mode "<mode>"

    Examples:
      | case                  | options                  | fields         | mode     |
      | DELTA-ARGS-NONE       | omitted                  | 0:0:0:0:25:0:0 | standard |
      | DELTA-ARGS-NONORM     | nonormalize              | 0:0:0:0:25:0:0 | standard |
      | DELTA-ARGS-EMPTY      | empty                    | 0:0:0:0:25:0:0 | standard |
      | DELTA-ARGS-ZERO       | 0                        | 0:0:0:0:25:0:0 | standard |
      | DELTA-ARGS-TRUE       | 1                        | 0:0:0:3:1:0:0  | business |
      | DELTA-ARGS-STANDARD   | standard                 | 0:0:0:0:25:0:0 | standard |
      | DELTA-ARGS-BUSINESS   | business                 | 0:0:0:3:1:0:0  | business |
      | DELTA-ARGS-PAIR-BUS   | business,1               | 0:0:0:0:25:0:0 | business |
      | DELTA-ARGS-PAIR-STD   | standard,0               | 0:0:0:0:25:0:0 | standard |
      | DELTA-ARGS-PAIR-ZERO  | 0,0                      | 0:0:0:0:25:0:0 | standard |
      | DELTA-ARGS-RECORD     | nonorm=1,mode=business   | 0:0:0:0:25:0:0 | business |

  @DELTA-PARSE-REJECTED-ARGUMENTS
  Scenario Outline: Unusable parse requests for <case>
    When interval "a" is parsed from "<text>" with options "<options>"
    Then "a" is rejected
    And "a" has no value

    Examples:
      | case                     | text           | options  |
      | DELTA-ARGS-TOO-MANY      | 25 hours       | 1,2,3    |
      | DELTA-ARGS-CONFLICT      | 1 business day | standard |
      | DELTA-TEXT-EMPTY         |                | omitted  |
      | DELTA-TEXT-ONLY-COLONS   | ::::::         | omitted  |
      | DELTA-TEXT-EIGHT-FIELDS  | 1:2:3:4:5:6:7:8 | omitted |
      | DELTA-TEXT-NO-SPACES     | 1y2m3w4d5h6mn7s | omitted |
      | DELTA-TEXT-UNKNOWN-WORD  | junk           | omitted  |
      | DELTA-TEXT-STANDARD-WORD | 2 standard days | omitted |

  @DELTA-READ-VALUE-NORMAL
  Scenario: Read a valid interval as text and an ordered field record
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is read back
    Then the text of "a" is "1:2:3:4:5:6:7"
    And the fields of "a" are "1:2:3:4:5:6:7"
    And the field record of "a" has 7 entries

  @DELTA-INPUT-WHITESPACE
  Scenario: Retain trimmed successfully parsed input
    When interval "a" is parsed from "  2 days  "
    Then "a" retains the input "2 days"
    And the fields of "a" are "0:0:0:2:0:0:0"

  @DELTA-NORMALIZE
  Scenario Outline: Signs and carries are normalized for <case>
    When interval "a" is parsed from "<text>"
    Then the text of "a" is "<value>"
    And the fields of "a" are "<fields>"
    And "a" has type "<type>" and mode "<mode>"

    Examples:
      | case                    | text                | value               | fields               | type      | mode     |
      | DELTA-NORM-ALL-NEGATIVE | -1:2:3:4:5:6:7      | -1:2:3:4:5:6:7      | -1:-2:-3:-4:-5:-6:-7 | approx    | standard |
      | DELTA-NORM-ALTERNATING  | +1:-2:+3:-4:5:-6:7  | 0:10:2:2:18:53:53   | 0:10:2:2:18:53:53    | approx    | standard |
      | DELTA-NORM-SECONDS      | 90 seconds          | 0:0:0:0:0:1:30      | 0:0:0:0:0:1:30       | exact     | standard |
      | DELTA-NORM-HOURS        | 25 hours            | 0:0:0:0:25:0:0      | 0:0:0:0:25:0:0       | exact     | standard |
      | DELTA-NORM-DAYS         | 40 days             | 0:0:5:5:0:0:0       | 0:0:5:5:0:0:0        | semi      | standard |
      | DELTA-NORM-MONTHS       | 14 months           | 1:2:0:0:0:0:0       | 1:2:0:0:0:0:0        | approx    | standard |
      | DELTA-NORM-MIXED-YM     | 1 year -1 month     | 0:11:0:0:0:0:0      | 0:11:0:0:0:0:0       | approx    | standard |
      | DELTA-NORM-MIXED-DAY    | -1 day 25 hours     | 0:0:0:-2:1:0:0      | 0:0:0:-2:-1:0:0      | semi      | standard |
      | DELTA-NORM-BUS-HOURS    | 9 business hours    | 0:0:0:1:1:0:0       | 0:0:0:1:1:0:0        | exact     | business |
      | DELTA-NORM-BUS-DAYS     | 7 business days     | 0:0:0:7:0:0:0       | 0:0:0:7:0:0:0        | exact     | business |
      | DELTA-NORM-BUS-AGO      | 3 business days ago | 0:0:0:-3:0:0:0      | 0:0:0:-3:0:0:0       | exact     | business |
      | DELTA-NORM-HALF-YEAR    | 1.5 years           | 1:6:0:0:0:0:0       | 1:6:0:0:0:0:0        | estimated | standard |
      | DELTA-NORM-HALF-DAY     | 1.5 days            | 0:0:0:1:12:0:0      | 0:0:0:1:12:0:0       | estimated | standard |
      | DELTA-NORM-HALF-WEEK    | 0.5 weeks           | 0:0:0:3:12:0:0      | 0:0:0:3:12:0:0       | estimated | standard |
      | DELTA-NORM-HALF-MONTH   | 1.5 months          | 0:1:2:1:5:14:33     | 0:1:2:1:5:14:33      | estimated | standard |

  @DELTA-GRAMMAR-WORDS
  Scenario Outline: Direction and ordinal words for <case>
    When interval "a" is parsed from "<text>"
    Then "a" is accepted
    And the text of "a" is "0:0:0:<days>:0:0:0"

    Examples:
      | case                 | text         | days |
      | DELTA-WORD-IN        | in 3 days    | 3    |
      | DELTA-WORD-LATER     | 3 days later | 3    |
      | DELTA-WORD-ORDINAL   | first day    | 1    |

  @DELTA-SET-PARTIAL-NONORM
  Scenario: Replace selected interval fields without normalizing them
    Given interval "a" is parsed from "1 day"
    When "a" is changed by the record:
      | field  | value  |
      | hour   | 25     |
      | minute | 61     |
      | type   | approx |
      | nonorm | 1      |
    Then the status of "a" is 0
    And the fields of "a" are "0:0:0:1:25:61:0"
    And "a" has type "approx"

  @DELTA-SET-FIELD
  Scenario Outline: Change one field for <case>
    Given interval "a" is parsed from "1 day"
    When "a" is changed by setting "<field>" to "<value>" <norm> normalization
    Then "a" is accepted
    And the fields of "a" are "<fields>"
    And "a" has type "<type>"

    Examples:
      | case                  | field | value | norm    | fields         | type      |
      | DELTA-SET-HOUR-NORM   | hour  | 25    | with    | 0:0:0:2:1:0:0  | semi      |
      | DELTA-SET-HOUR-RAW    | hour  | 25    | without | 0:0:0:1:25:0:0 | semi      |
      | DELTA-SET-FRACTION    | day   | 1.5   | with    | 0:0:0:1:12:0:0 | estimated |

  @DELTA-SET-RECORD
  Scenario Outline: Replace a whole field record for <case>
    Given interval "a" is parsed from "1 day"
    When "a" is changed by the record:
      | field | value   |
      | <key> | <value> |
    Then "a" is accepted
    And the fields of "a" are "<fields>"
    And "a" has type "<type>" and mode "<mode>"

    Examples:
      | case                    | key      | value         | fields         | type      | mode     |
      | DELTA-SET-ALL-FIELDS    | delta    | 1:2:3:4:5:6:7 | 1:2:3:4:5:6:7  | approx    | standard |
      | DELTA-SET-BUSINESS      | business | 0:0:0:9:9:0:0 | 0:0:0:10:1:0:0 | exact     | business |
      | DELTA-SET-STANDARD      | standard | 0:0:0:9:9:0:0 | 0:0:1:2:9:0:0  | semi      | standard |
      | DELTA-SET-MODE-BUSINESS | mode     | business      | 0:0:0:1:0:0:0  | semi      | business |
      | DELTA-SET-MODE-STANDARD | mode     | standard      | 0:0:0:1:0:0:0  | semi      | standard |
      | DELTA-SET-TYPE-ESTIMATE | type     | estimated     | 0:0:0:1:0:0:0  | estimated | standard |
      | DELTA-SET-TYPE-SEMI     | type     | semi          | 0:0:0:1:0:0:0  | semi      | standard |
      | DELTA-SET-TYPE-APPROX   | type     | approx        | 0:0:0:1:0:0:0  | approx    | standard |

  @DELTA-SET-REJECTED
  Scenario Outline: Refuse an unusable change for <case>
    Given interval "a" is parsed from "1 day"
    When "a" is changed by the record:
      | field | value   |
      | <key> | <value> |
    Then "a" is rejected
    And "a" has no value

    Examples:
      | case                     | key   | value  |
      | DELTA-SET-MODE-NORMAL    | mode  | normal |
      | DELTA-SET-MODE-UNKNOWN   | mode  | odd    |
      | DELTA-SET-TYPE-TOO-EXACT | type  | exact  |
      | DELTA-SET-TYPE-UNKNOWN   | type  | odd    |
      | DELTA-SET-UNKNOWN-NAME   | bogus | 1      |
      | DELTA-SET-NOT-A-NUMBER   | day   | x      |
      | DELTA-SET-NOT-A-SCALAR   | day   | list 1 |
      | DELTA-SET-NOT-A-LIST     | delta | 5      |

  @DELTA-SET-CONFLICT
  Scenario Outline: Refuse conflicting change records for <case>
    Given interval "a" is parsed from "1 day"
    When "a" is changed by the record:
      | field  | value    |
      | <key1> | <value1> |
      | <key2> | <value2> |
    Then "a" is rejected

    Examples:
      | case                      | key1    | value1        | key2     | value2        |
      | DELTA-SET-FIELDS-TWICE    | delta   | 1:0:0:0:0:0:0 | day      | 1             |
      | DELTA-SET-MODE-TWICE      | mode    | business      | business | 0:0:0:1:0:0:0 |
      | DELTA-SET-MONTH-EXACT     | month   | 1             | type     | exact         |
      | DELTA-SET-FRACTION-EXACT  | day     | 1.5           | type     | exact         |
      | DELTA-SET-WEEK-EXACT      | week    | 1             | type     | exact         |
      | DELTA-SET-NAME-TWICE      | Type    | approx        | type     | semi          |
      | DELTA-SET-NAME-CASE       | Day     | 1             | DELTA    | 0:0:0:0:0:0:0 |

  @DELTA-PRINT-FAMILIES
  Scenario: Render the five interval pattern families with stated patterns
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    Then "a" renders as:
      | pattern | text            |
      | %%      | %               |
      | %yv     | 1               |
      | %hym    | 10831.89        |
      | %Dt     | +1:2:+3:4:+5:6:7 |
      | %Dym    | +1:2:+3:4:+5:6  |

  @DELTA-FORMAT-DM6
  Scenario: Render compatibility patterns in the current compatibility profile
    When the current profile formats interval "1:2:3:4:5:6:7" using "approx,2" with patterns:
      | pattern |
      | %yv     |
      | %hd     |
    Then the rendered texts are:
      | text |
      | 1    |
      | 5.10 |
    And the joined text is "1 5.10"

  @DELTA-FORMAT-DM5
  Scenario: Render compatibility patterns in the legacy compatibility profile
    When the legacy profile formats interval "1:2:3:4:5:6:7" using "approx,2" with patterns:
      | pattern |
      | %yv     |
      | %hd     |
    Then the rendered texts are:
      | text |
      | 1    |
      | 5.10 |
    And the joined text is "1 5.10"

  @DELTA-TYPE-ALL
  Scenario: Query an explicitly semi interval
    Given interval "a" is parsed from "1 day" with options "type=semi"
    Then "a" answers the type queries:
      | type      | answer |
      | exact     | no     |
      | semi      | yes    |
      | approx    | no     |
      | estimated | no     |
      | standard  | yes    |
      | business  | no     |

  @DELTA-CONVERT-LESS-EXACT
  Scenario: Convert an automatically approximate calendar interval toward the same type
    Given interval "a" is parsed from "1 year 2 days"
    When "a" is converted to type "approx"
    Then "a" has type "approx"
    And the fields of "a" are "1:0:0:2:0:0:0"

  @DELTA-CONVERT
  Scenario Outline: Convert between interval types for <case>
    Given interval "a" is parsed from "<text>"
    When "a" is converted to type "<to>"
    Then "a" has type "<to>" and mode "<mode>"
    And the fields of "a" are "<fields>"

    Examples:
      | case                      | text                 | to        | mode     | fields            |
      | DELTA-CONV-UP-ESTIMATED   | 1 year 2 days        | estimated | standard | 1:0:0:2:0:0:0     |
      | DELTA-CONV-YEAR-SEMI      | 1 year 2 days        | semi      | standard | 0:0:52:3:5:49:12  |
      | DELTA-CONV-YEAR-EXACT     | 1 year 2 days        | exact     | standard | 0:0:0:0:8813:49:12 |
      | DELTA-CONV-WEEK-EXACT     | 2 weeks 3 days       | exact     | standard | 0:0:0:0:408:0:0   |
      | DELTA-CONV-WEEK-APPROX    | 2 weeks 3 days       | approx    | standard | 0:0:2:3:0:0:0     |
      | DELTA-CONV-HOURS-SEMI     | 90 hours             | semi      | standard | 0:0:0:3:18:0:0    |
      | DELTA-CONV-HOURS-APPROX   | 90 hours             | approx    | standard | 0:0:0:3:18:0:0    |
      | DELTA-CONV-HOURS-ESTIMATE | 90 hours             | estimated | standard | 0:0:0:3:18:0:0    |
      | DELTA-CONV-MONTH-EXACT    | 1 month              | exact     | standard | 0:0:0:0:730:29:6  |
      | DELTA-CONV-MONTH-ESTIMATE | 1 month 1 day 1 hour | estimated | standard | 0:1:0:1:1:0:0     |
      | DELTA-CONV-FRACTION-EXACT | 1.5 months           | exact     | standard | 0:0:0:0:1095:43:39 |
      | DELTA-CONV-BUS-APPROX     | 2 business days      | approx    | business | 0:0:0:2:0:0:0     |
      | DELTA-CONV-BUS-WEEK-EXACT | 2 business weeks     | exact     | business | 0:0:0:10:0:0:0    |
      | DELTA-CONV-BUS-MON-EXACT  | 1 business month     | exact     | business | 0:0:0:21:5:55:30  |
      | DELTA-CONV-BUS-YEAR-EST   | 1 business year      | estimated | business | 1:0:0:0:0:0:0     |
      | DELTA-CONV-BUS-HOURS-SEMI | 9 business hours     | semi      | business | 0:0:0:1:1:0:0     |
      | DELTA-CONV-BUS-FRACTION   | 1.5 business months  | approx    | business | 0:0:6:2:4:53:14   |

  @DELTA-CMP
  Scenario Outline: Compare two intervals for <case>
    Given interval "a" is parsed from "<left>"
    And interval "b" is parsed from "<right>"
    When "a" is compared with "b"
    Then the comparison result is <result>

    Examples:
      | case                 | left           | right            | result |
      | DELTA-CMP-ORDER      | 1 hour         | 2 hours          | -1     |
      | DELTA-CMP-MIXED-TYPE | 1 month        | 30 days          | 1      |
      | DELTA-CMP-BUSINESS   | 1 business day | 7 business hours | 1      |
      | DELTA-CMP-REVERSED   | 2 hours        | 1 hour           | 1      |
      | DELTA-CMP-DAY-HOURS  | 1 day          | 24 hours         | 0      |
      | DELTA-CMP-YEAR       | 1 year         | 12 months        | 0      |
      | DELTA-CMP-NEGATIVE   | -1 day         | -2 days          | 1      |
      | DELTA-CMP-BUS-DAY    | 1 business day | 8 business hours | 0      |

  @DELTA-CMP-REPEAT
  Scenario: A repeated comparison gives the same answer
    Given interval "a" is parsed from "1 hour"
    And interval "b" is parsed from "2 hours"
    And "a" is compared with "b"
    When "a" is compared with "b"
    Then the comparison result is -1

  @DELTA-CMP-NONE
  Scenario Outline: Incomparable values give no result for <case>
    Given interval "a" is parsed from "<left>"
    And interval "b" is parsed from "<right>"
    When "a" is compared with "b"
    Then there is no comparison result

    Examples:
      | case                  | left           | right |
      | DELTA-CMP-MODES       | 1 business day | 1 day |
      | DELTA-CMP-LEFT-BAD    | junk           | 1 day |
      | DELTA-CMP-RIGHT-BAD   | 1 day          | junk  |

  @DELTA-CMP-NOT-INTERVAL
  Scenario: Text is not a comparison operand
    Given interval "a" is parsed from "1 day"
    When "a" is compared with the plain text "1 day"
    Then there is no comparison result

  @ARITH-CALCULATE
  Scenario Outline: Calculate a date with an interval for <case>
    Given date "a" is parsed from "<left>"
    And interval "b" is parsed from "<right>"
    When "r" is calculated from "a" and "b" using "<args>"
    Then the text of "r" is "<result>"

    Examples:
      | case                       | left                | right          | args     | result              |
      | ARITH-OO-DATE-DELTA        | 2040-02-28 10:20:30 | 2 days         | add      | 2040-03-01 10:20:30 |
      | ARITH-OO-SUBTRACT-BUSINESS | 2040-03-04 10:00:00 | 1 business day | subtract | 2040-03-02 09:00:00 |

  @ARITH-DM-DATE-DATE
  Scenario Outline: Compatibility profile date difference for <case>
    When the <profile> profile calculates "<left>" and "<right>" using "exact"
    Then the function value is "<result>"

    Examples:
      | case                | profile | left                | right               | result         |
      | ARITH-DM6-DATE-DATE | current | 2040-02-28 10:20:30 | 2040-03-01 10:20:30 | 0:0:0:0:48:0:0 |
      | ARITH-DM5-DATE-DATE | legacy  | 02/28/2040 10:20:30 | 03/01/2040 10:20:30 | +0:0:0:2:0:0:0 |

  @DELTA-PARSE-INVALID-ORDER
  Scenario: An out-of-order interval is rejected without a field record
    When interval "a" is parsed from "2 days 1 year"
    Then the status of "a" is 1
    And "a" has no value
    And "a" has type "exact" and mode "standard"
