@arithmetic @delta
Feature: Change, construct, render, convert and combine intervals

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

  @DELTA-SET-REJECT
  Scenario: A change with an entry given twice in different case is refused
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field | value |
      | year  | 1     |
      | Type  | exact |
      | type  | exact |
    Then the status of "a" is 1
    And "a" is rejected

  @DELTA-SET-REJECT
  Scenario: A change with an unknown entry is refused
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field | value |
      | bogus | 1     |
    Then the status of "a" is 1
    And "a" is rejected

  @DELTA-SET-REJECT
  Scenario: A change with a full list and a field together is refused
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field | value         |
      | delta | 1:2:3:4:5:6:7 |
      | year  | 1             |
    Then the status of "a" is 1
    And "a" is rejected

  @DELTA-SET-REJECT
  Scenario: A change with an unknown mode is refused
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field | value |
      | mode  | x     |
    Then the status of "a" is 1
    And "a" is rejected

  @DELTA-SET-REJECT
  Scenario: A change with an unknown type is refused
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field | value |
      | type  | x     |
    Then the status of "a" is 1
    And "a" is rejected

  @DELTA-SET-REJECT
  Scenario: A change with a mode named twice is refused
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field    | value         |
      | mode     | business      |
      | business | 0:0:0:1:0:0:0 |
    Then the status of "a" is 1
    And "a" is rejected

  @DELTA-SET-REJECT
  Scenario: A change with a mode named twice for standard is refused
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field    | value         |
      | mode     | standard      |
      | standard | 0:0:0:1:0:0:0 |
    Then the status of "a" is 1
    And "a" is rejected

  @DELTA-SET-REJECT
  Scenario: A change with a full list that is one number is refused
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field | value |
      | delta | 5     |
    Then the status of "a" is 1
    And "a" is rejected

  @DELTA-SET-REJECT
  Scenario: A change with a field that is a list is refused
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field | value  |
      | year  | list 1 |
    Then the status of "a" is 1
    And "a" is rejected

  @DELTA-SET-REJECT
  Scenario: A change with a field that is not a number is refused
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field | value |
      | year  | x     |
    Then the status of "a" is 1
    And "a" is rejected

  @DELTA-SET-REJECT
  Scenario: A change with a list with a non-numeric field is refused
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field | value         |
      | delta | 0:0:0:0:0:0:x |
    Then the status of "a" is 1
    And "a" is rejected

  @DELTA-SET-REJECT
  Scenario: A change with an exact type for a month interval is refused
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field | value |
      | type  | exact |
    Then the status of "a" is 1
    And "a" is rejected

  @DELTA-SET-REJECT
  Scenario: A change with a semi type for a month interval is refused
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field | value |
      | type  | semi  |
    Then the status of "a" is 1
    And "a" is rejected

  @DELTA-SET-MODE-LIST
  Scenario: A change with a business list replaces every field and the mode
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field    | value         |
      | business | 0:0:0:1:0:0:0 |
    Then "a" is accepted
    And the fields of "a" are "0:0:0:1:0:0:0"
    And "a" has type "exact" and mode "business"

  @DELTA-SET-MODE-LIST
  Scenario: A change with a standard list replaces every field and the mode
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field    | value         |
      | standard | 0:0:0:1:0:0:0 |
    Then "a" is accepted
    And the fields of "a" are "0:0:0:1:0:0:0"
    And "a" has type "semi" and mode "standard"

  @DELTA-SET-ACCEPT
  Scenario: A change with a capitalised mode entry keeps the fields
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field | value    |
      | Mode  | business |
    Then "a" is accepted
    And the fields of "a" are "1:2:3:4:5:6:7"
    And "a" has type "approx" and mode "business"

  @DELTA-SET-ACCEPT
  Scenario: A change with a mode entry keeps the fields
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field | value    |
      | mode  | business |
    Then "a" is accepted
    And the fields of "a" are "1:2:3:4:5:6:7"
    And "a" has type "approx" and mode "business"

  @DELTA-SET-ACCEPT
  Scenario: A change with an approximate type keeps the fields
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field | value  |
      | type  | approx |
    Then "a" is accepted
    And the fields of "a" are "1:2:3:4:5:6:7"
    And "a" has type "approx" and mode "standard"

  @DELTA-SET-ACCEPT
  Scenario: A change with an estimated type keeps the fields
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field | value     |
      | type  | estimated |
    Then "a" is accepted
    And the fields of "a" are "1:2:3:4:5:6:7"
    And "a" has type "estimated" and mode "standard"

  @DELTA-SET-ACCEPT
  Scenario: A change with a field without normalization keeps the fields
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    When "a" is changed by the record:
      | field  | value |
      | y      | 1     |
      | nonorm | 1     |
    Then "a" is accepted
    And the fields of "a" are "1:2:3:4:5:6:7"
    And "a" has type "approx" and mode "standard"

  @DELTA-PARSE-LEGACY-ARGUMENTS
  Scenario Outline: Older positional parse arguments <case> are accepted
    Given interval "a" is parsed from "1 year 13 month" with options "<options>"
    Then "a" is accepted
    And the fields of "a" are "<fields>"
    And "a" has type "approx" and mode "<mode>"

    Examples:
      | case                           | options     | fields         | mode     |
      | standard word                  | standard    | 2:1:0:0:0:0:0  | standard |
      | business word                  | business    | 2:1:0:0:0:0:0  | business |
      | no-normalize word              | nonormalize | 1:13:0:0:0:0:0 | standard |
      | unknown word                   | zz          | 2:1:0:0:0:0:0  | business |
      | empty word                     | empty       | 2:1:0:0:0:0:0  | standard |
      | standard without normalization | standard,1  | 1:13:0:0:0:0:0 | standard |
      | empty mode with normalization  | empty,0     | 2:1:0:0:0:0:0  | standard |
      | business with normalization    | business,0  | 2:1:0:0:0:0:0  | business |

  @DELTA-PARSE-TOO-MANY
  Scenario: Three positional parse arguments are refused
    Given interval "a" is parsed from "1 day" with options "x,y,z"
    Then "a" is rejected
    And the status of "a" is 1

  @DELTA-PARSE-MODE-WORDS
  Scenario Outline: Mode words and qualifiers inside interval text <case>
    Given interval "a" is parsed from "<text>"
    Then "a" is accepted
    And the fields of "a" are "<fields>"
    And "a" has type "<type>" and mode "<mode>"

    Examples:
      | case                  | text                | fields        | type  | mode     |
      | after colon fields    | 1:2:3 business      | 0:0:0:0:1:2:3 | exact | business |
      | after words           | in 1 day business   | 0:0:0:1:0:0:0 | exact | business |
      | within words          | 5 business days     | 0:0:0:5:0:0:0 | exact | business |
      | exact qualifier       | exactly 1 day       | 0:0:0:1:0:0:0 | semi  | standard |
      | approximate qualifier | approximately 1 day | 0:0:0:1:0:0:0 | semi  | standard |

  @DELTA-PARSE-INVALID
  Scenario Outline: Reject interval text <case>
    Given interval "a" is parsed from "<text>"
    Then "a" is rejected
    And the status of "a" is 1

    Examples:
      | case                 | text                         |
      | empty                |                              |
      | mode word only       | business                     |
      | eight fields         | 1:2:3:4:5:6:7:8              |
      | sign only            | +                            |
      | unit twice           | 1 day 2 day                  |
      | estimated qualifier  | estimated 1 day              |
      | approximate business | approximately 1 business day |
      | one letter           | x                            |

  @DELTA-CONSTRUCT
  Scenario Outline: Construct an interval with initial text <case>
    Given interval "a" is constructed from "<text>"
    Then "a" is <outcome>

    Examples:
      | case       | text  | outcome  |
      | readable   | 1 day | accepted |
      | unreadable | junk  | rejected |

  @DELTA-CONSTRUCT-MODE
  Scenario: Construct an interval with initial text and a mode
    Given interval "a" is constructed from "1 day" with options "business"
    Then "a" is accepted
    And "a" has type "exact" and mode "business"

  @DELTA-RECONFIGURE
  Scenario: Changing a setting of an interval keeps its fields
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    And the setting "Language" of "a" is changed to "english"
    Then the fields of "a" are "1:2:3:4:5:6:7"
    And "a" renders "%yv" as "1"

  @DELTA-FORMAT-SPECIAL
  Scenario Outline: Render the special pattern <case>
    Given interval "a" is parsed from "1:2:3:4:5:6:7"
    Then "a" renders "<pattern>" as "<text>"

    Examples:
      | case                          | pattern   | text             |
      | lone percent                  | %         | %                |
      | unknown letter                | %q        | %q               |
      | reversed range                | %hsm      | %hsm             |
      | range without precision field | %.2dMy    | %.2dMy           |
      | literal percent               | %Mv %%    | 2 %              |
      | sign side padding             | %+>5.3hhs | +5.102           |
      | left pad side | %<3yv | "  1" |
      | zero pad with width           | %08sds    | 363967.0         |
      | plain text                    | abc       | abc              |
      | month to second               | %wMs      | 12.2980472883598 |
      | zero flag without width       | %0yv      | 1                |
      | flag not supported            | %-3dv     | %-3dv            |

  @DELTA-FORMAT-RANGES
  Scenario Outline: Express a range of fields with <pattern> for <text>
    Given interval "a" is parsed from "<text>"
    Then "a" renders "<pattern>" as "<value>"

    Examples:
      | pattern | text                   | value            |
      | %dyd    | 1:2:3:4:5:6:7 business | 323.36875        |
      | %dyd    | 1:2:3:4:5:6:7          | 451.11625        |
      | %wyM    | 1:2:3:4:5:6:7 business | 60.87375         |
      | %wyM    | 1:2:3:4:5:6:7          | 60.87375         |
      | %wyw    | 1:2:3:4:5:6:7 business | 63.87375         |
      | %wyw    | 1:2:3:4:5:6:7          | 63.87375         |
      | %dwd    | 1:2:3:4:5:6:7 business | 19               |
      | %dwd    | 1:2:3:4:5:6:7          | 25               |
      | %hyM    | 1:2:3:4:5:6:7 business | 2434.95          |
      | %hyM    | 1:2:3:4:5:6:7          | 10226.79         |
      | %syw    | 1:2:3:4:5:6:7 business | 9197820          |
      | %syw    | 1:2:3:4:5:6:7          | 38630844         |
      | %Mym    | 1:2:3:4:5:6:7 business | 14.9032629006756 |
      | %Mym    | 1:2:3:4:5:6:7          | 14.8283537649644 |
      | %yyM    | 1:2:3:4:5:6:7 business | 1.16666666666667 |
      | %yyM    | 1:2:3:4:5:6:7          | 1.16666666666667 |
      | %yys    | 1:2:3:4:5:6:7 business | 1.24193950670521 |
      | %yys    | 1:2:3:4:5:6:7          | 1.23569636890153 |
      | %MMs    | 1:2:3:4:5:6:7 business | 2.90327408046252 |
      | %MMs    | 1:2:3:4:5:6:7          | 2.82835642681841 |
      | %wws    | 1:2:3:4:5:6:7 business | 3.92754861111111 |
      | %wws    | 1:2:3:4:5:6:7          | 3.60179728835979 |
      | %dds    | 1:2:3:4:5:6:7 business | 4.63774305555556 |
      | %dds    | 1:2:3:4:5:6:7          | 4.21258101851852 |
      | %hhs    | 1:2:3:4:5:6:7 business | 5.10194444444444 |
      | %hhs    | 1:2:3:4:5:6:7          | 5.10194444444444 |

  @DELTA-CONVERT-ALL
  Scenario Outline: Convert every field of <text> to <kind>
    Given interval "a" is parsed from "<text>"
    When "a" is converted to type "<kind>"
    Then the fields of "a" are "<fields>"
    And "a" has type "<kind>" and mode "<mode>"

    Examples:
      | kind      | text                   | fields              | mode     |
      | exact     | 1:2:3:4:5:6:7          | 0:0:0:0:10831:53:31 | standard |
      | exact     | 1:2:3:4:5:6:7 business | 0:0:0:324:0:3:7     | business |
      | semi      | 1:2:3:4:5:6:7          | 0:0:64:3:7:53:31    | standard |
      | semi      | 1:2:3:4:5:6:7 business | 0:0:64:4:0:3:7      | business |
      | approx    | 1:2:3:4:5:6:7          | 1:2:3:4:5:6:7       | standard |
      | approx    | 1:2:3:4:5:6:7 business | 1:2:3:4:5:6:7       | business |
      | estimated | 1:2:3:4:5:6:7          | 1:2:3:4:5:6:7       | standard |
      | estimated | 1:2:3:4:5:6:7 business | 1:2:3:4:5:6:6       | business |

  @DELTA-CONVERT-INVALID
  Scenario: Converting an unreadable interval leaves it rejected
    Given interval "a" is parsed from "junk"
    When "a" is converted to type "exact"
    Then "a" is rejected

  @DELTA-CALC-INVALID
  Scenario Outline: A calculation with <case> gives no result
    Given interval "b" is parsed from "junk"
    And interval "g" is parsed from "1 day"
    And date "e" is parsed from "junk"
    When "r" is calculated from "<left>" and "<right>"
    Then there is no result "r"

    Examples:
      | case                          | left | right |
      | an unreadable first interval  | b    | g     |
      | an unreadable second interval | g    | b     |
      | an unreadable second date     | g    | e     |

  @DELTA-CALC-PLAIN-TEXT
  Scenario: A calculation with plain text gives no result
    Given interval "g" is parsed from "1 day"
    When "r" is calculated from "g" and the plain text "x"
    Then there is no result "r"

  @DELTA-CALC-DATE
  Scenario: An interval plus a date gives a date
    Given interval "g" is parsed from "1 day"
    And date "d" is parsed from "2040-01-01"
    When "r" is calculated from "g" and "d"
    Then "r" is a date
    And the text of "r" is "2040-01-02 00:00:00"

  @DELTA-CMP-INVALID
  Scenario Outline: A comparison with <case> gives no result
    Given interval "b" is parsed from "junk"
    And interval "g" is parsed from "1 day"
    When "<left>" is compared with "<right>"
    Then there is no comparison result

    Examples:
      | case                          | left | right |
      | an unreadable first interval  | b    | g     |
      | an unreadable second interval | g    | b     |

  @DELTA-CMP-PLAIN-TEXT
  Scenario: A comparison with plain text gives no result
    Given interval "g" is parsed from "1 day"
    When "g" is compared with the plain text "x"
    Then there is no comparison result

  @DELTA-FORMAT-INVALID
  Scenario: An unreadable interval renders nothing
    Given interval "b" is parsed from "junk"
    Then "b" renders nothing for "%yv"

  @DELTA-CALC-MODES
  Scenario Outline: Adding intervals of different modes is refused with arguments <case>
    Given interval "x" is parsed from "1 day"
    And interval "y" is parsed from "1 business day"
    When "r" is calculated from "x" and "y" using "<args>"
    Then "r" is rejected

    Examples:
      | case             | args        |
      | none             |             |
      | subtract         | subtract    |
      | no normalization | nonormalize |
      | two              | 1,1         |
      | three            | 1,1,1       |

  @DELTA-CALC-BUSINESS
  Scenario Outline: Add business intervals with arguments <case>
    Given interval "x" is parsed from "1 business day"
    And interval "y" is parsed from "2 business days"
    When "r" is calculated from "x" and "y" using "<args>"
    Then the fields of "r" are "<fields>"

    Examples:
      | case             | args        | fields         |
      | none             |             | 0:0:0:3:0:0:0  |
      | subtract         | subtract    | 0:0:0:-1:0:0:0 |
      | no normalization | nonormalize | 0:0:0:3:0:0:0  |
      | two              | 1,1         | 0:0:0:-1:0:0:0 |
