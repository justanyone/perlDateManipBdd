@value-serialization @portable @edge
Feature: Edge cases of splitting and joining serialized values

  Scenario Outline: Edge split and join: <case>
    When I <method> the <kind> value <input> with <options>
    Then the <method> result is <result>

    Examples:
      | case | method | kind | input | options | result |
      | VSE-DATE-SPLIT-FIRST-YEAR | split | date | text "00010101000000" | no options | ordered fields [1,1,1,0,0,0] |
      | VSE-DATE-SPLIT-LAST-SECOND | split | date | text "9999123123:59:59" | no options | ordered fields [9999,12,31,23,59,59] |
      | VSE-DATE-SPLIT-END-OF-DAY | split | date | text "2040-02-29-24:00:00" | no options | ordered fields [2040,2,29,24,0,0] |
      | VSE-DATE-SPLIT-SHORT-SECOND | split | date | text "2040022916:05:9" | no options | an absent value |
      | VSE-DATE-SPLIT-ZERO-MONTH-DAY | split | date | text "2040000000:00:00" | no options | ordered fields [2040,0,0,0,0,0] |
      | VSE-DATE-JOIN-FIRST-YEAR | join | date | ordered fields [1,1,1,0,0,0] | no options | text "0001010100:00:00" |
      | VSE-DATE-JOIN-LAST-SECOND | join | date | ordered fields [9999,12,31,23,59,59] | no options | text "9999123123:59:59" |
      | VSE-DATE-JOIN-PADDING | join | date | ordered fields [1,2,3,4,5,6] | no options | text "0001020304:05:06" |
      | VSE-DATE-JOIN-MIDNIGHT | join | date | ordered fields [2040,2,29,0,0,0] | no options | text "2040022900:00:00" |
      | VSE-HMS-SPLIT-END-OF-DAY-SHORT | split | hms | text "24:00" | no options | ordered fields [24,0,0] |
      | VSE-HMS-SPLIT-COMPACT-LAST | split | hms | text "235959" | no options | ordered fields [23,59,59] |
      | VSE-HMS-SPLIT-NEGATIVE | split | hms | text "-1:00" | no options | an absent value |
      | VSE-HMS-SPLIT-COMPACT-MIDNIGHT | split | hms | text "0000" | no options | ordered fields [0,0,0] |
      | VSE-HMS-SPLIT-HOUR-25 | split | hms | text "25" | no options | an absent value |
      | VSE-HMS-SPLIT-ONE-DIGIT-MINUTE | split | hms | text "7:5" | no options | an absent value |
      | VSE-HMS-JOIN-TWO-FIELDS | join | hms | ordered fields [7,15] | no options | text "07:15:00" |
      | VSE-HMS-JOIN-LAST | join | hms | ordered fields [23,59,59] | no options | text "23:59:59" |
      | VSE-HMS-JOIN-PAST-END | join | hms | ordered fields [24,0,1] | no options | an absent value |
      | VSE-HMS-JOIN-MINUTE-60 | join | hms | ordered fields [1,60,0] | no options | an absent value |
      | VSE-HMS-JOIN-SECOND-60 | join | hms | ordered fields [1,2,60] | no options | an absent value |
      | VSE-HMS-JOIN-NONE | join | hms | ordered fields [] | no options | text "00:00:00" |
      | VSE-OFFSET-SPLIT-PLUS-HOUR | split | offset | text "+5" | no options | ordered fields [5,0,0] |
      | VSE-OFFSET-SPLIT-MINUS-HOUR | split | offset | text "-5" | no options | ordered fields [-5,0,0] |
      | VSE-OFFSET-SPLIT-MINUS-HALF | split | offset | text "-0:30" | no options | ordered fields [0,-30,0] |
      | VSE-OFFSET-SPLIT-PLUS-ZERO | split | offset | text "+00:00:00" | no options | ordered fields [0,0,0] |
      | VSE-OFFSET-SPLIT-MINUS-ZERO | split | offset | text "-00:00:00" | no options | ordered fields [0,0,0] |
      | VSE-OFFSET-SPLIT-COMPACT4 | split | offset | text "0530" | no options | ordered fields [5,30,0] |
      | VSE-OFFSET-SPLIT-MINUTE-60 | split | offset | text "23:60" | no options | an absent value |
      | VSE-OFFSET-SPLIT-FRACTION | split | offset | text "1.5" | no options | an absent value |
      | VSE-OFFSET-JOIN-HOUR-ONLY | join | offset | ordered fields [5] | no options | text "+05:00:00" |
      | VSE-OFFSET-JOIN-MINUS-HALF | join | offset | ordered fields [0,-30] | no options | text "-00:30:00" |
      | VSE-OFFSET-JOIN-MINUS-SECONDS | join | offset | ordered fields [0,0,-5] | no options | text "-00:00:05" |
      | VSE-OFFSET-JOIN-LOWEST | join | offset | ordered fields [-23,-59,-59] | no options | text "-23:59:59" |
      | VSE-OFFSET-JOIN-MINUTE-60 | join | offset | ordered fields [1,60,0] | no options | an absent value |
      | VSE-OFFSET-JOIN-FRACTION | join | offset | ordered fields [5.5,0,0] | no options | an absent value |
      | VSE-TIME-SPLIT-SECONDS-ONLY | split | time | text "90" | no options | ordered fields [0,1,30] |
      | VSE-TIME-SPLIT-NEGATIVE-SECONDS | split | time | text "-90" | no options | ordered fields [0,-1,-30] |
      | VSE-TIME-SPLIT-INNER-SIGN | split | time | text "1:-90" | no options | ordered fields [0,0,-30] |
      | VSE-TIME-SPLIT-FRACTION | split | time | text "1.5" | no options | an absent value |
      | VSE-TIME-SPLIT-PLUS-SIGNS | split | time | text "+1:+2:+3" | no options | ordered fields [1,2,3] |
      | VSE-TIME-SPLIT-FOUR-FIELDS | split | time | text "1:2:3:4" | no options | an absent value |
      | VSE-TIME-SPLIT-EMPTY | split | time | text "" | no options | an absent value |
      | VSE-TIME-JOIN-NONE | join | time | ordered fields [] | no options | text "0:0:0" |
      | VSE-TIME-JOIN-ZERO | join | time | ordered fields [0] | no options | text "0:0:0" |
      | VSE-TIME-JOIN-NEGATIVE | join | time | ordered fields [-90] | no options | text "0:-1:30" |
      | VSE-TIME-JOIN-TWO-FIELDS | join | time | ordered fields [1,2] | no options | text "0:1:2" |
      | VSE-TIME-JOIN-FRACTION | join | time | ordered fields [1.5] | no options | an absent value |
      | VSE-TIME-JOIN-NONNUMERIC | join | time | ordered fields ["x"] | no options | an absent value |
      | VSE-DELTA-SPLIT-FRACTION-YEAR | split | delta | text "1.5:0:0:0:0:0:0" | no options | ordered fields [1,6,0,0,0,0,0] |
      | VSE-DELTA-SPLIT-FRACTION-SECOND | split | delta | text "0:0:0:0:0:0:1.9" | no options | ordered fields [0,0,0,0,0,0,1] |
      | VSE-DELTA-SPLIT-ONLY-COLONS | split | delta | text "::::::" | no options | an absent value |
      | VSE-DELTA-SPLIT-NEGATIVE-YEARS | split | delta | text "-1:-2:0:0:0:0:0" | no options | ordered fields [-1,-2,0,0,0,0,0] |
      | VSE-DELTA-SPLIT-MONTH-CARRY | split | delta | text "0:13:0:0:0:0:0" | no options | ordered fields [1,1,0,0,0,0,0] |
      | VSE-DELTA-SPLIT-DAY-CARRY | split | delta | text "0:0:0:8:0:0:0" | no options | ordered fields [0,0,1,1,0,0,0] |
      | VSE-DELTA-SPLIT-MIXED-CARRY | split | delta | text "0:0:2:8:25:0:0" | no options | ordered fields [0,0,3,2,1,0,0] |
      | VSE-DELTA-SPLIT-EMPTY | split | delta | text "" | no options | ordered fields [0,0,0,0,0,0,0] |
      | VSE-BUSINESS-SPLIT-HOUR-CARRY | split | business | text "0:0:0:8:25:0:0" | no options | ordered fields [0,0,0,11,1,0,0] |
      | VSE-BUSINESS-SPLIT-DAY-NOT-TO-WEEK | split | business | text "0:0:2:8:0:0:0" | no options | ordered fields [0,0,3,3,0,0,0] |
      | VSE-BUSINESS-SPLIT-MONTH-CARRY | split | business | text "0:13:6:0:0:0:0" | no options | ordered fields [1,1,6,0,0,0,0] |
      | VSE-DELTA-JOIN-NEGATIVE-SECONDS | join | delta | ordered fields [0,0,0,0,0,0,-90] | no options | text "0:0:0:0:0:-1:30" |
      | VSE-DELTA-JOIN-NONE | join | delta | ordered fields [] | no options | text "0:0:0:0:0:0:0" |
      | VSE-DELTA-JOIN-EIGHT-FIELDS | join | delta | ordered fields [1,2,3,4,5,6,7,8] | no options | an absent value |
      | VSE-DELTA-JOIN-MONTH-CARRY | join | delta | ordered fields [0,13,0,0,0,0,0] | no options | text "1:1:0:0:0:0:0" |
      | VSE-DELTA-JOIN-MIXED-SIGN | join | delta | ordered fields [0,-1,0,0,0,0,30] | no options | text "0:-1:0:0:0:0:+30" |
      | VSE-DELTA-JOIN-MODE-STANDARD | join | delta | ordered fields [1,2,3,4,5,6,7] | options {"mode":"standard"} | text "1:2:3:4:5:6:7" |
      | VSE-BUSINESS-JOIN-DAY-CARRY | join | business | ordered fields [0,0,1,6,0,0,0] | no options | text "0:0:2:1:0:0:0" |
      | VSE-DELTA-SPLIT-TYPE-EXACT-MONTH | split | delta | text "0:1:0:0:0:0:0" | options {"type":"exact"} | ordered fields [0,1,0,0,0,0,0] |
      | VSE-DELTA-SPLIT-TYPE-EXACT-FRACTION | split | delta | text "1.5:0:0:0:0:0:0" | options {"type":"exact"} | ordered fields [1,6,0,0,0,0,0] |
      | VSE-DELTA-SPLIT-TYPE-SEMI-MONTH | split | delta | text "0:1:0:0:0:0:0" | options {"type":"semi"} | ordered fields [0,1,0,0,0,0,0] |
      | VSE-DELTA-SPLIT-TYPE-SEMI-FRACTION | split | delta | text "1.5:0:0:0:0:0:0" | options {"type":"semi"} | ordered fields [1,6,0,0,0,0,0] |
      | VSE-DELTA-SPLIT-TYPE-APPROX-MONTH | split | delta | text "0:1:0:0:0:0:0" | options {"type":"approx"} | ordered fields [0,1,0,0,0,0,0] |
      | VSE-DELTA-SPLIT-TYPE-APPROX-FRACTION | split | delta | text "1.5:0:0:0:0:0:0" | options {"type":"approx"} | ordered fields [1,6,0,0,0,0,0] |
      | VSE-DELTA-SPLIT-TYPE-ESTIMATED-MONTH | split | delta | text "0:1:0:0:0:0:0" | options {"type":"estimated"} | ordered fields [0,1,0,0,0,0,0] |
      | VSE-DELTA-SPLIT-TYPE-ESTIMATED-FRACTION | split | delta | text "1.5:0:0:0:0:0:0" | options {"type":"estimated"} | ordered fields [1,6,0,0,0,0,0] |
      | VSE-DELTA-SPLIT-TYPE-BOGUS-MONTH | split | delta | text "0:1:0:0:0:0:0" | options {"type":"bogus"} | ordered fields [0,1,0,0,0,0,0] |
      | VSE-DELTA-SPLIT-TYPE-BOGUS-FRACTION | split | delta | text "1.5:0:0:0:0:0:0" | options {"type":"bogus"} | ordered fields [1,6,0,0,0,0,0] |
      | VSE-DELTA-SPLIT-MODE-UNKNOWN-HOURS | split | delta | text "0:0:0:0:16:0:0" | options {"mode":"bogus"} | ordered fields [0,0,0,0,16,0,0] |
      | VSE-DATE-JOIN-MISSING-MIDDLE-FIELD | join | date | ordered fields [1,null,3] | no options | an absent value |
      | VSE-HMS-JOIN-MISSING-MIDDLE-FIELD | join | hms | ordered fields [1,null,3] | no options | text "01:00:03" |
      | VSE-OFFSET-JOIN-MISSING-MIDDLE-FIELD | join | offset | ordered fields [1,null,3] | no options | text "+01:00:03" |
      | VSE-TIME-JOIN-MISSING-MIDDLE-FIELD | join | time | ordered fields [1,null,3] | no options | text "1:0:3" |
      | VSE-DELTA-JOIN-MISSING-MIDDLE-FIELD | join | delta | ordered fields [1,null,3] | no options | text "0:0:0:0:1:0:3" |
      | VSE-BUSINESS-JOIN-MISSING-MIDDLE-FIELD | join | business | ordered fields [1,null,3] | no options | text "0:0:0:0:1:0:3" |
      | VSE-HMS-JOIN-FOUR-FIELDS | join | hms | ordered fields [1,2,3,4] | no options | an absent value |
      | VSE-OFFSET-JOIN-FOUR-FIELDS | join | offset | ordered fields [1,2,3,4] | no options | an absent value |
      | VSE-OFFSET-JOIN-RANGE-1 | join | offset | ordered fields [0,-60,0] | no options | an absent value |
      | VSE-OFFSET-JOIN-RANGE-2 | join | offset | ordered fields [0,0,-60] | no options | an absent value |
      | VSE-OFFSET-JOIN-RANGE-3 | join | offset | ordered fields [-24,0,0] | no options | an absent value |
      | VSE-OFFSET-JOIN-RANGE-4 | join | offset | ordered fields [1,0,-1] | no options | an absent value |
      | VSE-OFFSET-JOIN-RANGE-5 | join | offset | ordered fields [0,1,-1] | no options | an absent value |
      | VSE-OFFSET-JOIN-RANGE-6 | join | offset | ordered fields [0,-1,1] | no options | an absent value |
      | VSE-OFFSET-JOIN-RANGE-7 | join | offset | ordered fields [-1,0,-60] | no options | an absent value |
      | VSE-OFFSET-JOIN-RANGE-8 | join | offset | ordered fields [-1,-60,0] | no options | an absent value |
      | VSE-OFFSET-JOIN-RANGE-9 | join | offset | ordered fields [0,60,0] | no options | an absent value |
      | VSE-OFFSET-JOIN-RANGE-10 | join | offset | ordered fields [0,0,60] | no options | an absent value |
      | VSE-OFFSET-JOIN-RANGE-11 | join | offset | ordered fields [-1,1,0] | no options | an absent value |
      | VSE-OFFSET-JOIN-RANGE-12 | join | offset | ordered fields [1,-1,0] | no options | an absent value |
      | VSE-OFFSET-SPLIT-NEGATIVE-BELOW-HOUR | split | offset | text "-00:30:15" | no options | ordered fields [0,-30,-15] |
      | VSE-OFFSET-SPLIT-COMPACT-NEGATIVE-BELOW-HOUR | split | offset | text "-0030" | no options | ordered fields [0,-30,0] |
      | VSE-OFFSET-SPLIT-NEGATIVE-SECONDS | split | offset | text "-00:00:30" | no options | ordered fields [0,0,-30] |
      | VSE-OFFSET-SPLIT-MIXED-COLON-MINUTE | split | offset | text "00:-30:00" | no options | an absent value |
      | VSE-OFFSET-SPLIT-MIXED-COLON-SECOND | split | offset | text "00:00:-30" | no options | an absent value |
      | VSE-OFFSET-SPLIT-HOUR-24 | split | offset | text "24:00:00" | no options | an absent value |
      | VSE-OFFSET-SPLIT-MINUTE-60 | split | offset | text "00:60:00" | no options | an absent value |
      | VSE-OFFSET-JOIN-ZERO-HOUR-POSITIVE-MINUTE | join | offset | ordered fields [0,30,15] | no options | text "+00:30:15" |
      | VSE-OFFSET-JOIN-ZERO-HOUR-POSITIVE-SECOND | join | offset | ordered fields [0,0,15] | no options | text "+00:00:15" |
      | VSE-OFFSET-JOIN-ZERO-HOUR-NEGATIVE-SECOND | join | offset | ordered fields [0,0,-15] | no options | text "-00:00:15" |

  Scenario: Date reader selector: VSR-DATE-OMITTED
    When I read the date parsed from "2040-06-29 16:05:09 America/New_York"
    Then the read status is 0
    And the read text is "2040062916:05:09"
    And the read fields are [2040, 6, 29, 16, 5, 9]
    And the original input is "2040-06-29 16:05:09 America/New_York"
    And the read error is ""

  Scenario: Date reader selector: VSR-DATE-EMPTY
    When I read the date parsed from "2040-06-29 16:05:09 America/New_York" with selector ""
    Then the read status is 0
    And the read text is "2040062916:05:09"
    And the read fields are [2040, 6, 29, 16, 5, 9]
    And the original input is "2040-06-29 16:05:09 America/New_York"
    And the read error is ""

  Scenario: Date reader selector: VSR-DATE-LOCAL
    When I read the date parsed from "2040-06-29 16:05:09 America/New_York" with selector "local"
    Then the read status is 0
    And the read text is "2040062920:05:09"
    And the read fields are [2040, 6, 29, 20, 5, 9]
    And the original input is "2040-06-29 16:05:09 America/New_York"
    And the read error is ""

  Scenario: Date reader selector: VSR-DATE-GMT
    When I read the date parsed from "2040-06-29 16:05:09 America/New_York" with selector "gmt"
    Then the read status is 0
    And the read text is "2040062920:05:09"
    And the read fields are [2040, 6, 29, 20, 5, 9]
    And the original input is "2040-06-29 16:05:09 America/New_York"
    And the read error is ""

  Scenario: Date reader selector: VSR-DATE-UPPERCASE-GMT
    When I read the date parsed from "2040-06-29 16:05:09 America/New_York" with selector "GMT"
    Then the read status is 0
    And the read text is "2040062916:05:09"
    And the read fields are [2040, 6, 29, 16, 5, 9]
    And the original input is "2040-06-29 16:05:09 America/New_York"
    And the read error is ""

  Scenario: Date reader selector: VSR-DATE-OTHER
    When I read the date parsed from "2040-06-29 16:05:09 America/New_York" with selector "other"
    Then the read status is 0
    And the read text is "2040062916:05:09"
    And the read fields are [2040, 6, 29, 16, 5, 9]
    And the original input is "2040-06-29 16:05:09 America/New_York"
    And the read error is ""

  Scenario: Printable mode shapes the date text: VSR-PRINTABLE-0
    Given the Printable mode is 0
    When I read the date parsed from "2040-12-31 23:30:00 America/New_York" with selector "gmt"
    Then the read status is 0
    And the read text is "2041010104:30:00"
    And the read fields are [2041, 1, 1, 4, 30, 0]
    And the original input is "2040-12-31 23:30:00 America/New_York"
    And the read error is ""

  Scenario: Printable mode shapes the date text: VSR-PRINTABLE-1
    Given the Printable mode is 1
    When I read the date parsed from "2040-12-31 23:30:00 America/New_York" with selector "gmt"
    Then the read status is 0
    And the read text is "20410101043000"
    And the read fields are [2041, 1, 1, 4, 30, 0]
    And the original input is "2040-12-31 23:30:00 America/New_York"
    And the read error is ""

  Scenario: Printable mode shapes the date text: VSR-PRINTABLE-2
    Given the Printable mode is 2
    When I read the date parsed from "2040-12-31 23:30:00 America/New_York" with selector "gmt"
    Then the read status is 0
    And the read text is "2041-01-01-04:30:00"
    And the read fields are [2041, 1, 1, 4, 30, 0]
    And the original input is "2040-12-31 23:30:00 America/New_York"
    And the read error is ""

  Scenario: Date reader at limits and failures: VSR-DATE-OVERLAP
    When I read the date parsed from "2040-11-04 01:30:00 America/New_York"
    Then the read status is 0
    And the read text is "2040110401:30:00"
    And the read fields are [2040, 11, 4, 1, 30, 0]
    And the original input is "2040-11-04 01:30:00 America/New_York"
    And the read error is ""

  Scenario: Date reader at limits and failures: VSR-DATE-END-OF-DAY
    When I read the date parsed from "2040-02-29 24:00:00"
    Then the read status is 0
    And the read text is "2040030100:00:00"
    And the read fields are [2040, 3, 1, 0, 0, 0]
    And the original input is "2040-02-29 24:00:00"
    And the read error is ""

  Scenario: Date reader at limits and failures: VSR-DATE-BEFORE-FIRST
    When I read the date parsed from "0001-01-01 00:00:00"
    Then the read status is 1
    And the read text is ""
    And the read fields are []
    And the original input is ""
    And the read error is "[parse] Invalid date in timezone"

  Scenario: Date reader at limits and failures: VSR-DATE-AFTER-LAST
    When I read the date parsed from "9999-12-31 23:59:59"
    Then the read status is 1
    And the read text is ""
    And the read fields are []
    And the original input is ""
    And the read error is "[parse] Invalid date in timezone"

  Scenario: Date reader at limits and failures: VSR-DATE-INVALID
    When I read the date parsed from "not a date"
    Then the read status is 1
    And the read text is ""
    And the read fields are []
    And the original input is ""
    And the read error is "[value] Object does not contain a date"

  Scenario: Date reader at limits and failures: VSR-DATE-EMPTY-TEXT
    When I read the date parsed from ""
    Then the read status is 1
    And the read text is ""
    And the read fields are []
    And the original input is ""
    And the read error is "[value] Object does not contain a date"

  Scenario: Date reader at limits and failures: VSR-DATE-UNSET
    When I read an unset date
    Then the read text is ""
    And the read fields are []
    And the original input is ""
    And the read error is "[value] Object does not contain a date"

  Scenario: Duration reader: VSR-DUR-UNSET
    When I read an unset duration
    Then the read text is "0:0:0:0:0:0:0"
    And the read fields are [0, 0, 0, 0, 0, 0, 0]
    And the original input is ""
    And the read error is ""

  Scenario: Duration reader: VSR-DUR-FULL
    When I read the duration parsed from "1:2:3:4:5:6:7"
    Then the read status is 0
    And the read text is "1:2:3:4:5:6:7"
    And the read fields are [1, 2, 3, 4, 5, 6, 7]
    And the original input is "1:2:3:4:5:6:7"
    And the read error is ""

  Scenario: Duration reader: VSR-DUR-NEGATIVE
    When I read the duration parsed from "-1:2:3:4:5:6:7"
    Then the read status is 0
    And the read text is "-1:2:3:4:5:6:7"
    And the read fields are [-1, -2, -3, -4, -5, -6, -7]
    And the original input is "-1:2:3:4:5:6:7"
    And the read error is ""

  Scenario: Duration reader: VSR-DUR-CARRY
    When I read the duration parsed from "0:0:0:0:1:120:90"
    Then the read status is 0
    And the read text is "0:0:0:0:3:1:30"
    And the read fields are [0, 0, 0, 0, 3, 1, 30]
    And the original input is "0:0:0:0:1:120:90"
    And the read error is ""

  Scenario: Duration reader: VSR-DUR-FRACTION-YEAR
    When I read the duration parsed from "1.5:0:0:0"
    Then the read status is 0
    And the read text is "0:0:0:1:12:0:0"
    And the read fields are [0, 0, 0, 1, 12, 0, 0]
    And the original input is "1.5:0:0:0"
    And the read error is ""

  Scenario: Duration reader: VSR-DUR-FRACTION-DAY
    When I read the duration parsed from "0:0:0:1.5:0:0:0"
    Then the read status is 0
    And the read text is "0:0:0:1:12:0:0"
    And the read fields are [0, 0, 0, 1, 12, 0, 0]
    And the original input is "0:0:0:1.5:0:0:0"
    And the read error is ""

  Scenario: Duration reader: VSR-DUR-SECONDS-ONLY
    When I read the duration parsed from "90"
    Then the read status is 0
    And the read text is "0:0:0:0:0:1:30"
    And the read fields are [0, 0, 0, 0, 0, 1, 30]
    And the original input is "90"
    And the read error is ""

  Scenario: Duration reader: VSR-DUR-NEGATIVE-SECONDS
    When I read the duration parsed from "-0:0:0:0:0:0:30"
    Then the read status is 0
    And the read text is "0:0:0:0:0:0:-30"
    And the read fields are [0, 0, 0, 0, 0, 0, -30]
    And the original input is "-0:0:0:0:0:0:30"
    And the read error is ""

  Scenario: Duration reader: VSR-DUR-MONTH-CARRY
    When I read the duration parsed from "0:13:0:0:0:0:0"
    Then the read status is 0
    And the read text is "1:1:0:0:0:0:0"
    And the read fields are [1, 1, 0, 0, 0, 0, 0]
    And the original input is "0:13:0:0:0:0:0"
    And the read error is ""

  Scenario: Duration reader: VSR-DUR-HOURS-KEPT
    When I read the duration parsed from "0:0:0:0:25:0:0"
    Then the read status is 0
    And the read text is "0:0:0:0:25:0:0"
    And the read fields are [0, 0, 0, 0, 25, 0, 0]
    And the original input is "0:0:0:0:25:0:0"
    And the read error is ""

  Scenario: Duration reader: VSR-DUR-PHRASE
    When I read the duration parsed from "in 3 days"
    Then the read status is 0
    And the read text is "0:0:0:3:0:0:0"
    And the read fields are [0, 0, 0, 3, 0, 0, 0]
    And the original input is "in 3 days"
    And the read error is ""

  Scenario: Duration reader: VSR-DUR-BUSINESS
    When I read the duration parsed from "1:2:3:4:5:6:7 business"
    Then the read status is 0
    And the read text is "1:2:3:4:5:6:7"
    And the read fields are [1, 2, 3, 4, 5, 6, 7]
    And the original input is "1:2:3:4:5:6:7 business"
    And the read error is ""

  Scenario: Duration reader: VSR-DUR-BUSINESS-FRACTION-YEAR
    When I read the duration parsed from "1.5:0:0:0:0:0:0 business"
    Then the read status is 0
    And the read text is "1:6:0:0:0:0:0"
    And the read fields are [1, 6, 0, 0, 0, 0, 0]
    And the original input is "1.5:0:0:0:0:0:0 business"
    And the read error is ""

  Scenario: Duration reader: VSR-DUR-BUSINESS-FRACTION-DAY
    When I read the duration parsed from "0:0:0:1.5:0:0:0 business"
    Then the read status is 0
    And the read text is "0:0:0:1:4:0:0"
    And the read fields are [0, 0, 0, 1, 4, 0, 0]
    And the original input is "0:0:0:1.5:0:0:0 business"
    And the read error is ""

  Scenario: Duration reader: VSR-DUR-OMITTED
    When I read the duration parsed from "4:::7"
    Then the read status is 1
    And the read text is ""
    And the read fields are []
    And the original input is ""
    And the read error is "[parse] Non-numerical field"

  Scenario: Duration reader: VSR-DUR-BAD
    When I read the duration parsed from "bad"
    Then the read status is 1
    And the read text is ""
    And the read fields are []
    And the original input is ""
    And the read error is "[parse] Invalid delta string"

  Scenario: Duration reader: VSR-DUR-EMPTY
    When I read the duration parsed from ""
    Then the read status is 1
    And the read text is ""
    And the read fields are []
    And the original input is ""
    And the read error is "[parse] Empty delta string"

  @observed-compatibility @suspected-bug
  Scenario Outline: A UTC reading beyond the supported years fails: <case>
    When the UTC reading of <text> is requested
    Then the reading fails without a result

    Examples:
      | case | text |
      | VSR-UTC-AFTER-LAST | "9999-12-31 23:00:00 America/New_York" |
      | VSR-UTC-BEFORE-FIRST | "0001-01-01 00:00:00 Europe/London" |

  Scenario: Date reader selector: a date already in the GMT zone
    When I read the date parsed from "2040-06-29 16:05:09 GMT" with selector "gmt"
    Then the read status is 0
    And the read text is "2040062916:05:09"
    And the read fields are [2040, 6, 29, 16, 5, 9]
    And the original input is "2040-06-29 16:05:09 GMT"
    And the read error is ""
