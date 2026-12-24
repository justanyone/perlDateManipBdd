@date-set @portable @edge
Feature: Edge requests when replacing parts of a date value

  Scenario Outline: Edge replacement: <case>
    Given the date receiver <receiver>
    When I apply the replacement <request>
    Then the replacement status is <status>
    And the error before the request is <before>
    And the request error is <error>
    And the stored date text is <stored>
    And the stored fields are <fields>
    And the local reading is <local>
    And the UTC reading is <utc>
    And the error after all readings is <after>

    Examples:
      | case | receiver | request | status | before | error | stored | fields | local | utc | after |
      | DSE-ZONE-ETC-GMT | valid "2040-02-29 16:05:09 America/New_York" | selector text "zone"; arguments [text "Etc/GMT"] | 0 | "" | "" | "2040022916:05:09" | "2040-02-29 16:05:09" | "2040-02-29 16:05:09" | "2040-02-29 16:05:09" | "" |
      | DSE-ZONE-GMT-ALIAS | valid "2040-02-29 16:05:09 America/New_York" | selector text "zone"; arguments [text "GMT"] | 0 | "" | "" | "2040022916:05:09" | "2040-02-29 16:05:09" | "2040-02-29 16:05:09" | "2040-02-29 16:05:09" | "" |
      | DSE-ZDATE-ETC-GMT-UNSET | unset | selector text "zdate"; arguments [text "Etc/GMT", list [number 2041, number 1, number 2, number 3, number 4, number 5]] | 0 | "" | "" | "2041010203:04:05" | "2041-01-02 03:04:05" | "2041-01-02 03:04:05" | "2041-01-02 03:04:05" | "" |
      | DSE-ZDATE-SPRING-GAP-LONDON | valid "2040-02-29 16:05:09 America/New_York" | selector text "zdate"; arguments [text "Europe/London", list [number 2040, number 3, number 25, number 1, number 30, number 0]] | 1 | "" | "[set] Invalid date/timezone" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSE-ZDATE-AUTUMN-DAYLIGHT-LONDON | valid "2040-02-29 16:05:09 America/New_York" | selector text "zdate"; arguments [text "Europe/London", list [number 2040, number 10, number 28, number 1, number 30, number 0], number 1] | 0 | "" | "" | "2040102801:30:00" | "2040-10-28 01:30:00" | "2040-10-28 00:30:00" | "2040-10-28 00:30:00" | "" |
      | DSE-DATE-YEAR-9999 | valid "2040-02-29 16:05:09 America/New_York" | selector text "date"; arguments [list [number 9999, number 12, number 31, number 23, number 59, number 59]] | 1 | "" | "[set] Invalid date/timezone" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSE-DATE-YEAR-1 | valid "2040-02-29 16:05:09 America/New_York" | selector text "date"; arguments [list [number 1, number 1, number 1, number 0, number 0, number 0]] | 1 | "" | "[set] Invalid date/timezone" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSE-DATE-THREE-ARGUMENTS | valid "2040-02-29 16:05:09 America/New_York" | selector text "date"; arguments [list [number 2041, number 1, number 2, number 3, number 4, number 5], number 0, number 1] | 1 | "" | "[set] Invalid arguments" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSE-DATE-EMPTY-LIST | valid "2040-02-29 16:05:09 America/New_York" | selector text "date"; arguments [list []] | 1 | "" | "[set] Invalid date argument" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSE-TIME-LAST-SECOND | valid "2040-02-29 16:05:09 America/New_York" | selector text "time"; arguments [list [number 23, number 59, number 59]] | 0 | "" | "" | "2040022923:59:59" | "2040-02-29 23:59:59" | "2040-03-01 04:59:59" | "2040-03-01 04:59:59" | "" |
      | DSE-TIME-FALSE-ARGUMENT | valid "2040-02-29 16:05:09 America/New_York" | selector text "time"; arguments [number 0] | 0 | "" | "" | "2040022916:05:09" | "2040-02-29 16:05:09" | "2040-02-29 21:05:09" | "2040-02-29 21:05:09" | "" |
      | DSE-SELECTOR-UPPER-DATE | valid "2040-02-29 16:05:09 America/New_York" | selector text "DATE"; arguments [list [number 2041, number 1, number 2, number 3, number 4, number 5]] | 0 | "" | "" | "2041010203:04:05" | "2041-01-02 03:04:05" | "2041-01-02 08:04:05" | "2041-01-02 08:04:05" | "" |
      | DSE-SELECTOR-MIXED-TIME | valid "2040-02-29 16:05:09 America/New_York" | selector text "Time"; arguments [list [number 1, number 2, number 3]] | 0 | "" | "" | "2040022901:02:03" | "2040-02-29 01:02:03" | "2040-02-29 06:02:03" | "2040-02-29 06:02:03" | "" |
      | DSE-YEAR-NEGATIVE | valid "2040-02-29 16:05:09 America/New_York" | selector text "y"; arguments [number -1] | 1 | "" | "[set] Invalid date/timezone" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSE-MONTH-NEGATIVE | valid "2040-02-29 16:05:09 America/New_York" | selector text "m"; arguments [number -1] | 0 | "" | "" | "2040-12916:05:09" | "2040--1-29 16:05:09" | "2040--1-29 21:05:09" | "2040--1-29 21:05:09" | "" |
      | DSE-MINUTE-NEGATIVE | valid "2040-02-29 16:05:09 America/New_York" | selector text "mn"; arguments [number -1] | 0 | "" | "" | "2040022916:-1:09" | "2040-02-29 16:-1:09" | "2040-02-29 20:59:09" | "2040-02-29 20:59:09" | "" |
      | DSE-SECOND-NEGATIVE | valid "2040-02-29 16:05:09 America/New_York" | selector text "s"; arguments [number -30] | 0 | "" | "" | "2040022916:05:-30" | "2040-02-29 16:05:-30" | "2040-02-29 21:04:30" | "2040-02-29 21:04:30" | "" |
      | DSE-HOUR-ON-ETC-GMT | valid "2040-02-29 16:05:09 Etc/GMT" | selector text "h"; arguments [number 3] | 0 | "" | "" | "2040022903:05:09" | "2040-02-29 03:05:09" | "2040-02-29 03:05:09" | "2040-02-29 03:05:09" | "" |
      | DSE-TIME-ON-UNSET | unset | selector text "time"; arguments [list [number 1, number 2, number 3]] | 1 | "" | "" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSE-DEFAULTED-DATE-DAY | valid "February 29" | selector text "d"; arguments [number 1] | 0 | "" | "" | "2040020100:00:00" | "2040-02-01 00:00:00" | "2040-02-01 00:00:00" | "2040-02-01 00:00:00" | "" |
      | DSE-DEFAULTED-DATE-HOUR | valid "February 29" | selector text "h"; arguments [number 1] | 0 | "" | "" | "2040022901:00:00" | "2040-02-29 01:00:00" | "2040-02-29 01:00:00" | "2040-02-29 01:00:00" | "" |
      | DSE-DEFAULTED-DATE-MINUTE | valid "February 29" | selector text "mn"; arguments [number 1] | 0 | "" | "" | "2040022900:01:00" | "2040-02-29 00:01:00" | "2040-02-29 00:01:00" | "2040-02-29 00:01:00" | "" |
      | DSE-DEFAULTED-DATE-SECOND | valid "February 29" | selector text "s"; arguments [number 1] | 0 | "" | "" | "2040022900:00:01" | "2040-02-29 00:00:01" | "2040-02-29 00:00:01" | "2040-02-29 00:00:01" | "" |
      | DSE-DEFAULTED-DATE-YEAR | valid "February 29" | selector text "y"; arguments [number 1] | 0 | "" | "" | "0001022900:00:00" | "0001-02-29 00:00:00" | "0001-02-29 00:00:00" | "0001-03-01 00:00:00" | "" |
      | DSE-DEFAULTED-DATE-MONTH | valid "February 29" | selector text "m"; arguments [number 1] | 0 | "" | "" | "2040012900:00:00" | "2040-01-29 00:00:00" | "2040-01-29 00:00:00" | "2040-01-29 00:00:00" | "" |
      | DSE-DEFAULTED-DATE-WHOLE-DATE | valid "February 29" | selector text "date"; arguments [list [number 2041, number 1, number 2, number 3, number 4, number 5]] | 0 | "" | "" | "2041010203:04:05" | "2041-01-02 03:04:05" | "2041-01-02 03:04:05" | "2041-01-02 03:04:05" | "" |
      | DSE-DEFAULTED-DATE-TIME | valid "February 29" | selector text "time"; arguments [list [number 3, number 4, number 5]] | 0 | "" | "" | "2040022903:04:05" | "2040-02-29 03:04:05" | "2040-02-29 03:04:05" | "2040-02-29 03:04:05" | "" |
      | DSE-DEFAULTED-DATE-ZONED-DATE | valid "February 29" | selector text "zdate"; arguments [list [number 2041, number 1, number 2, number 3, number 4, number 5]] | 0 | "" | "" | "2041010203:04:05" | "2041-01-02 03:04:05" | "2041-01-02 03:04:05" | "2041-01-02 03:04:05" | "" |
      | DSE-DEFAULTED-FIELDS-YEAR | valid "2040" | selector text "y"; arguments [number 2041] | 0 | "" | "" | "2041010100:00:00" | "2041-01-01 00:00:00" | "2041-01-01 00:00:00" | "2041-01-01 00:00:00" | "" |
      | DSE-DEFAULTED-FIELDS-HOUR | valid "2040" | selector text "h"; arguments [number 1] | 0 | "" | "" | "2040010101:00:00" | "2040-01-01 01:00:00" | "2040-01-01 01:00:00" | "2040-01-01 01:00:00" | "" |
      | DSE-DEFAULTED-FIELDS-WHOLE-DATE | valid "2040" | selector text "date"; arguments [list [number 2041, number 1, number 2, number 3, number 4, number 5]] | 0 | "" | "" | "2041010203:04:05" | "2041-01-02 03:04:05" | "2041-01-02 03:04:05" | "2041-01-02 03:04:05" | "" |
      | DSE-DEFAULTED-FIELDS-TIME | valid "2040" | selector text "time"; arguments [list [number 3, number 4, number 5]] | 0 | "" | "" | "2040010103:04:05" | "2040-01-01 03:04:05" | "2040-01-01 03:04:05" | "2040-01-01 03:04:05" | "" |
      | DSE-DEFAULTED-FIELDS-ZONED-DATE | valid "2040" | selector text "zdate"; arguments [list [number 2041, number 1, number 2, number 3, number 4, number 5]] | 0 | "" | "" | "2041010203:04:05" | "2041-01-02 03:04:05" | "2041-01-02 03:04:05" | "2041-01-02 03:04:05" | "" |

  Scenario Outline: One-call field replacement, current profile: <field> <value> on <date>
    Given the current functional profile
    When I set field <field> of date text <date> to <value>
    Then the field replacement returns <result>

    Examples:
      | field | date | value | result |
      | "y" | "2040-02-29 16:05:09" | 2041 | "2041022916:05:09" |
      | "y" | "2040-02-29 16:05:09" | 2044 | "2044022916:05:09" |
      | "m" | "2040-02-29 16:05:09" | 3 | "2040032916:05:09" |
      | "m" | "2040-02-29 16:05:09" | 13 | "2040132916:05:09" |
      | "d" | "2040-02-29 16:05:09" | 1 | "2040020116:05:09" |
      | "d" | "2040-02-29 16:05:09" | 31 | "2040023116:05:09" |
      | "D" | "2040-02-29 16:05:09" | 5 | "2040020516:05:09" |
      | "h" | "2040-02-29 16:05:09" | 0 | "2040022900:05:09" |
      | "h" | "2040-02-29 16:05:09" | 24 | "2040022924:05:09" |
      | "mn" | "2040-02-29 16:05:09" | 59 | "2040022916:59:09" |
      | "s" | "2040-02-29 16:05:09" | 1 | "2040022916:05:01" |
      | "d" | "garbage" | 1 | "" |
      | "bogus" | "2040-02-29 16:05:09" | 1 | "" |

  Scenario Outline: One-call field replacement, current profile with daylight request: <field> <value> on <date>
    Given the current functional profile
    When I set field <field> of date text <date> to <value> with daylight request <flag>
    Then the field replacement returns <result>

    Examples:
      | field | date | value | flag | result |
      | "h" | "2040-02-29 16:05:09" | 1 | 1 | "2040022901:05:09" |

  Scenario Outline: One-call field replacement, legacy profile: <field> <value> on <date>
    Given the legacy functional profile
    When I set field <field> of date text <date> to <value>
    Then the field replacement returns <result>

    Examples:
      | field | date | value | result |
      | "y" | "2040-02-29 16:05:09" | 2041 | "" |
      | "y" | "2040-02-29 16:05:09" | 2044 | "2044022916:05:09" |
      | "m" | "2040-02-29 16:05:09" | 3 | "2040032916:05:09" |
      | "m" | "2040-02-29 16:05:09" | 13 | "" |
      | "d" | "2040-02-29 16:05:09" | 1 | "2040020116:05:09" |
      | "d" | "2040-02-29 16:05:09" | 31 | "" |
      | "D" | "2040-02-29 16:05:09" | 5 | "2040020516:05:09" |
      | "h" | "2040-02-29 16:05:09" | 0 | "2040022900:05:09" |
      | "h" | "2040-02-29 16:05:09" | 24 | "" |
      | "mn" | "2040-02-29 16:05:09" | 59 | "2040022916:59:09" |
      | "s" | "2040-02-29 16:05:09" | 1 | "2040022916:05:01" |
      | "d" | "garbage" | 1 | "" |

  Scenario Outline: One-call field replacement, legacy profile with daylight request: <field> <value> on <date>
    Given the legacy functional profile
    When I set field <field> of date text <date> to <value> with daylight request <flag>
    Then the field replacement returns <result>

    Examples:
      | field | date | value | flag | result |
      | "h" | "2040-02-29 16:05:09" | 1 | 1 | "2040022901:05:09" |

  Scenario: One-call field replacement, legacy profile, refuses field bogus
    Given the legacy functional profile
    When I set field "bogus" of date text "2040-02-29 16:05:09" to 1
    Then the field replacement request is refused
