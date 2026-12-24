@arithmetic @source-binding @perl-binding @excluded-from-portable-handoff
Feature: Preserve the native interval and calculation diagnostics
  Native error texts, warnings, printed complaints and scalar or list results of
  the Perl binding.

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

  @ARITH-BIND-DST-GAP
  Scenario: The native errors of a nonexistent spring wall-clock time
    Given date "a" is parsed from "2040-03-11 02:00:00 America/Chicago"
    And interval "b" is parsed from "1 hour"
    Then the native error of "a" is "[parse] Invalid date in timezone"
    When "r" is calculated from "a" and "b"
    Then the native error of "r" is "[calc] Date object invalid"
    When "r" is read back
    Then the native error of "r" is "[value] Object does not contain a date"

  @DELTA-BIND-PARSE-ERRORS
  Scenario Outline: Native interval parse errors for <case>
    When interval "a" is parsed from "<text>" with options "<options>"
    Then the native error of "a" is "<error>"

    Examples:
      | case                      | text               | options  | error                                                    |
      | DELTA-PARSE-INVALID-ORDER | 2 days 1 year      | omitted  | [parse] Invalid delta string                             |
      | DELTA-GRAMMAR-MIXED       | 1 year 2:3         | omitted  | [parse] Invalid delta string                             |
      | DELTA-GRAMMAR-LEGACY-ACCURACY | 2 approximate days | omitted | [parse] Invalid delta string                          |
      | DELTA-BIND-EMPTY          |                    | omitted  | [parse] Empty delta string                               |
      | DELTA-BIND-COLONS         | ::::::             | omitted  | [parse] Non-numerical field                              |
      | DELTA-BIND-ARGUMENTS      | 25 hours           | 1,2,3    | [parse] Unknown arguments                                |
      | DELTA-BIND-CONFLICT       | 1 business day     | standard | [parse] Mode option conflicts with mode specified in string |

  @DELTA-BIND-VALID-ERROR
  Scenario: A valid interval has an empty native error
    When interval "a" is parsed from "1 day"
    Then the native error of "a" is ""

  @DELTA-BIND-SET-ERRORS
  Scenario Outline: Native change errors for <case>
    Given interval "a" is parsed from "1 day"
    When "a" is changed by the record:
      | field | value   |
      | <key> | <value> |
    Then the native error of "a" is "<error>"

    Examples:
      | case                     | key   | value  | error                                       |
      | DELTA-SET-MODE-NORMAL    | mode  | normal | [set] Unknown value for mode: normal        |
      | DELTA-SET-TYPE-TOO-EXACT | type  | exact  | [set] Type must be semi/approx/estimated    |
      | DELTA-SET-TYPE-UNKNOWN   | type  | odd    | [set] Unknown value for type: odd           |
      | DELTA-SET-UNKNOWN-NAME   | bogus | 1      | [set] Unknown option: bogus                 |
      | DELTA-SET-NOT-A-NUMBER   | day   | x      | [set] Option d requires a numerical value   |
      | DELTA-SET-NOT-A-SCALAR   | day   | list 1 | [set] Option d requires a scalar value      |
      | DELTA-SET-NOT-A-LIST     | delta | 5      | [set] Option delta requires an array value  |

  @DELTA-BIND-SET-CONFLICTS
  Scenario Outline: Native change conflict errors for <case>
    Given interval "a" is parsed from "1 day"
    When "a" is changed by the record:
      | field  | value    |
      | <key1> | <value1> |
      | <key2> | <value2> |
    Then the native error of "a" is "<error>"

    Examples:
      | case                     | key1  | value1        | key2     | value2        | error                                           |
      | DELTA-SET-FIELDS-TWICE   | delta | 1:0:0:0:0:0:0 | day      | 1             | [set] Fields set multiple times                 |
      | DELTA-SET-MODE-TWICE     | mode  | business      | business | 0:0:0:1:0:0:0 | [set] Mode set multiple times                   |
      | DELTA-SET-MONTH-EXACT    | month | 1             | type     | exact         | [set] Type must be approx/estimated             |
      | DELTA-SET-FRACTION-EXACT | day   | 1.5           | type     | exact         | [set] Type must be estimated for non-integers   |
      | DELTA-SET-NAME-TWICE     | Type  | approx        | type     | semi          | [set] Invalid option: type entered twice        |

  @ARITH-BIND-CALC-ERRORS
  Scenario Outline: Native calculation errors for <case>
    Given <leftkind> "a" is parsed from "<left>"
    And <rightkind> "b" is parsed from "<right>"
    When "r" is calculated from "a" and "b" using "<args>"
    Then the native error of "r" is "<error>"

    Examples:
      | case                  | leftkind | left                | rightkind | right               | args             | error                                        |
      | ARITH-BIND-MODE       | date     | 2040-02-28 10:20:30 | date      | 2040-03-01 10:20:30 | odd              | [calc] Invalid mode argument                 |
      | ARITH-BIND-ARGS       | date     | 2040-02-28 10:20:30 | date      | 2040-03-01 10:20:30 | subtract,exact,5 | [calc] Invalid arguments                     |
      | ARITH-BIND-LEFT       | date     | junk                | date      | 2040-03-01 10:20:30 | exact            | [calc] First object invalid (date)           |
      | ARITH-BIND-RIGHT      | date     | 2040-02-28 10:20:30 | date      | junk                | exact            | [calc] Second object invalid (date)          |
      | ARITH-BIND-ZONES      | date     | 2040-03-10 12:00:00 America/Chicago | date | 2040-03-10 12:00:00 America/New_York | business | [calc] Dates must be in the same timezone for business mode calculations |
      | ARITH-BIND-DATE       | date     | junk                | interval  | 1 day               | add              | [calc] Date object invalid                   |
      | ARITH-BIND-DELTA      | date     | 2040-01-01 00:00:00 | interval  | junk                | add              | [calc] Delta object invalid                  |
      | ARITH-BIND-LARGE      | date     | 2040-01-01 00:00:00 | interval  | 20000 years         | add              | [calc] Delta too large                       |
      | ARITH-BIND-INVERSE    | date     | 2041-03-31 00:00:00 | interval  | 1 month             | inverse          | [calc] Unable to perform calculation         |
      | ARITH-BIND-MODES      | interval | 2 business days     | interval  | 3 hours             | add              | [calc] Delta/delta calculation objects must be of the same mode |
      | ARITH-BIND-DD-ARGS    | interval | 2 days              | interval  | 3 hours             | add,add,add      | Unknown args in calc                         |

  @ARITH-BIND-LEFT-ERRORS
  Scenario Outline: A refused interval calculation records its error on the first value for <case>
    Given interval "a" is parsed from "<left>"
    And <rightkind> "b" is parsed from "<right>"
    When "r" is calculated from "a" and "b"
    Then the first value error of "r" is "<error>"

    Examples:
      | case                  | left  | rightkind | right | error                                |
      | ARITH-BAD-DELTA-LEFT  | junk  | interval  | 1 day | [calc] First object invalid (delta)  |
      | ARITH-BAD-DELTA-RIGHT | 1 day | interval  | junk  | [calc] Second object invalid (delta) |
      | ARITH-DELTA-BAD-DATE  | 1 day | date      | junk  | [calc] Second object invalid (date)  |

  @ARITH-BIND-NOT-A-VALUE
  Scenario: Text given to an interval calculation records an error
    Given interval "a" is parsed from "1 day"
    When "r" is calculated from "a" and the plain text "1 day"
    Then the first value error of "r" is "[calc] Second object must be a Date/Delta object"

  @DELTA-BIND-COMPARE-WARNINGS
  Scenario Outline: Native comparison warnings for <case>
    Given interval "a" is parsed from "<left>"
    And interval "b" is parsed from "<right>"
    When "a" is compared with "b"
    Then exactly one native warning contains "<warning>"

    Examples:
      | case                | left           | right | warning                                  |
      | DELTA-CMP-MODES     | 1 business day | 1 day | Deltas must both be business or standard |
      | DELTA-CMP-LEFT-BAD  | junk           | 1 day | Arguments must be valid deltas: delta1   |
      | DELTA-CMP-RIGHT-BAD | 1 day          | junk  | Arguments must be valid deltas: delta2   |

  @DELTA-BIND-COMPARE-TYPE-WARNING
  Scenario: The native warning for a comparison with text
    Given interval "a" is parsed from "1 day"
    When "a" is compared with the plain text "1 day"
    Then exactly one native warning contains "Argument must be a Date::Manip::Delta object"

  @BUSINESS-INVALID-OBJECT
  Scenario Outline: Preserve the native warning for an invalid business-day request for <case>
    Given date "a" is parsed from "not a date"
    When <request>
    Then exactly one native warning contains "Object must contain a valid date"
    And the native error of "a" is "[parse] Invalid date string"

    Examples:
      | case                  | request                                               |
      | BUSINESS-BIND-CHECK   | "a" is asked whether it is a business day checking the time |
      | BUSINESS-BIND-NEXT    | "a" moves to the next business day by 1 ignoring the time |
      | BUSINESS-BIND-PREV    | "a" moves to the previous business day by 1 ignoring the time |
      | BUSINESS-BIND-NEAREST | "a" moves to the nearest business day                 |

  @DELTA-BIND-PRINT-WARNING
  Scenario: Rendering an invalid interval warns once per call
    Given interval "a" is parsed from "junk"
    Then "a" renders nothing for "%yv"
    And a native warning contains "Object must contain a valid delta"

  @ARITH-BIND-RANGE-CRASH
  Scenario Outline: The native message of a calendar result outside the year range for <case>
    Given date "a" is parsed from "<start>"
    And interval "b" is parsed from "<interval>"
    When "r" is calculated from "a" and "b"
    Then the native exception of "r" contains "Can't use an undefined value as an ARRAY reference"

    Examples:
      | case                 | start               | interval     |
      | ARITH-BIND-PAST-DAY  | 9999-12-31 00:00:00 | 1 day        |
      | ARITH-BIND-BEFORE    | 2040-01-01 00:00:00 | -10000 years |
