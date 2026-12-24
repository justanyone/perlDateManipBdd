@arithmetic @source-binding @perl-binding @excluded-from-portable-handoff
Feature: Preserve the printed complaints and list or scalar results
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

  @COMPAT-BIND-PRINTED
  Scenario Outline: The current profile prints a complaint for <case>
    When the current profile reads interval text "1 day" converted to "<kind>"
    Then the function value is ""
    And the printed output contains "Invalid arguments to ParseDateDelta"

    Examples:
      | case                    | kind  |
      | COMPAT-BIND-BAD-TYPE    | bogus |

  @COMPAT-BIND-LEGACY-PRINTED
  Scenario: The legacy profile refuses a second argument
    When the legacy profile reads interval text "1 day" converted to "exact"
    Then the function value is ""
    And the printed output contains "Invalid number of arguments to ParseDateDelta"

  @COMPAT-BIND-CALL-SHAPES
  Scenario Outline: Unusable call shapes of the reading function for <case>
    When the <profile> profile is given <shape>
    Then the function value is ""
    And the printed output contains "<text>"

    Examples:
      | case                 | profile | shape           | text                                  |
      | COMPAT-BIND-RECORD   | current | a record        | Invalid arguments to ParseDateDelta   |
      | COMPAT-BIND-NONE     | current | no arguments    | Invalid number of arguments           |
      | COMPAT-BIND-THREE    | current | three arguments | Invalid number of arguments           |
      | COMPAT-BIND-LRECORD  | legacy  | a record        | Invalid arguments to ParseDateDelta   |
      | COMPAT-BIND-LNONE    | legacy  | no arguments    | Invalid number of arguments           |

  @DELTA-BIND-CONTEXTS
  Scenario: One pattern gives its text in both contexts and several give an empty scalar
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    Then "a" renders "%yv" in both contexts as "1"
    And "a" renders several patterns with an empty scalar result

  @DELTA-BIND-INVALID-READ
  Scenario: An invalid interval reads as empty text and an empty list
    Given interval "a" is parsed from "junk"
    When "a" is read back
    Then the text of "a" is ""
    And the field record of "a" has 0 entries

  @COMPAT-BIND-LEGACY-RANGES
  Scenario Outline: The legacy profile formats old-style range patterns in list and scalar context for <case>
    When the legacy profile formats interval "1:2:3:4:5:6:7" using "<kind>,0" with patterns:
      | pattern    |
      | <patterns> |
    Then the rendered texts are:
      | text     |
      | <first>  |
      | <second> |
    And the joined text is "<joined>"

    Examples:
      | case                  | kind  | patterns                    | first | second | joined |
      | COMPAT-LEG-EXACT-D    | exact | %yd %Md %wd %dd %hd %md %sd | "" | 1.166667 2.000000 3.601797 4.212581 5.101944 6.116667 7.000000 | 0 1.166667 2.000000 3.601797 4.212581 5.101944 6.116667 7.000000 |
      | COMPAT-LEG-SEMI-D     | semi  | %yd %Md %wd %dd %hd %md %sd | "" | 1.166667 2.000000 3.601797 4.212581 5.101944 6.116667 7.000000 | 0 1.166667 2.000000 3.601797 4.212581 5.101944 6.116667 7.000000 |
      | COMPAT-LEG-EXACT-H    | exact | %yh %Mh %wh %dh %hh %mh %sh | "" | 1 14 3 25 605 36306 2178367 | 0 1 14 3 25 605 36306 2178367 |
      | COMPAT-LEG-SEMI-H     | semi  | %yh %Mh %wh %dh %hh %mh %sh | "" | 1 14 3 25 605 36306 2178367 | 0 1 14 3 25 605 36306 2178367 |
      | COMPAT-LEG-EXACT-T    | exact | %yt %Mt %wt %dt %ht %mt %st | "" | 1.166667 14.000000 3.601797 25.212581 605.101944 36306.116667 2178367.000000 | 0 1.166667 14.000000 3.601797 25.212581 605.101944 36306.116667 2178367.000000 |
      | COMPAT-LEG-SEMI-T     | semi  | %yt %Mt %wt %dt %ht %mt %st | "" | 1.166667 14.000000 3.601797 25.212581 605.101944 36306.116667 2178367.000000 | 0 1.166667 14.000000 3.601797 25.212581 605.101944 36306.116667 2178367.000000 |
      | COMPAT-LEG-LITERALS   | exact | %yMw x %% %q %5 end%        | "" | yMw x % q 5 end | 0 yMw x % q 5 end |

  @COMPAT-BIND-LEGACY-APPROX
  Scenario Outline: The legacy profile approximate range patterns for <case>
    When the legacy profile formats interval "1:2:3:4:5:6:7" using "approx,0" with patterns:
      | pattern    |
      | <patterns> |
    Then the rendered texts are:
      | text     |
      | <result> |

    Examples:
      | case                  | patterns                    | result |
      | COMPAT-LEG-APPROX-D   | %yd %Md %wd %dd %hd %md %sd | 1.235695 2.828339 3.601797 4.212581 5.101944 6.116667 7.000000 |
      | COMPAT-LEG-APPROX-H   | %yh %Mh %wh %dh %hh %mh %sh | 1 14 63.875 451.125 10832 649926 38995567 |
      | COMPAT-LEG-APPROX-T   | %yt %Mt %wt %dt %ht %mt %st | 1.235695 14.828339 64.476797 451.337581 10832.101944 649926.116667 38995567.000000 |

  @COMPAT-BIND-LEGACY-BUSINESS
  Scenario: The legacy profile formats a business interval with range patterns
    When the legacy profile formats interval "3 business weeks 2 days 5 hours" using "exact,1" with patterns:
      | pattern     |
      | %wd %dd %hd |
      | %wh %dh %hh |
      | %wt %dt %ht |
    Then the joined text is "1 3.315476 2.208333 5.000000 3 23 557 3.315476 23.208333 557.000000"

  @COMPAT-BIND-LEGACY-ODD
  Scenario Outline: Legacy formatting with unusual arguments for <case>
    When the legacy profile formats interval "<interval>" using "<args>" with patterns:
      | pattern   |
      | <pattern> |
    Then the joined text is "<joined>"

    Examples:
      | case                     | interval      | args    | pattern | joined   |
      | COMPAT-LEG-TYPE-ONLY     | 1:2:3:4:5:6:7 | exact   | %hd     | 5.101944 |
      | COMPAT-LEG-PATTERN-ONLY  | 1:2:3:4:5:6:7 | omitted | %hd     |          |
      | COMPAT-LEG-NOT-INTERVAL  | junk          | exact,0 | %yv     |          |

  @COMPAT-BIND-LEGACY-STATUS
  Scenario Outline: The legacy profile reports no status for an unknown mode for <case>
    When the legacy profile calculates "<left>" and "<right>" using "<args>" and reports a status
    Then the function value is "<value>"
    And the reported status is "<status>"

    Examples:
      | case                     | left                | right               | args    | value          | status |
      | COMPAT-LEG-STATUS-FIRST  | junk                | 03/01/2040 10:20:30 | omitted |                | 1      |
      | COMPAT-LEG-STATUS-SECOND | 02/28/2040 10:20:30 | junk                | omitted |                | 2      |
      | COMPAT-LEG-STATUS-MODE   | 02/28/2040 10:20:30 | 03/01/2040 10:20:30 | odd     | +0:0:0:2:0:0:0 |        |
