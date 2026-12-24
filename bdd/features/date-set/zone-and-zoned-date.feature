@date-set @portable
Feature: Replacing the zone or the zoned civil date of a date value

  English ASCII profile, non-US numeric date order, local zone Etc/UTC and fixed
  clock 2040-02-28 10:20:30. A valid receiver is read before the request; an
  unset or error-bearing receiver is not. After the request the stored text,
  stored fields, local reading and UTC reading are taken in that order.

  Scenario Outline: Accepted replacement: <case>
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
      | DSET-ZONE-001-EXPLICIT-NAMED | valid "2040-02-29 16:05:09 America/New_York" | selector text "zone"; arguments [text "America/Los_Angeles"] | 0 | "" | "" | "2040022916:05:09" | "2040-02-29 16:05:09" | "2040-03-01 00:05:09" | "2040-03-01 00:05:09" | "" |
      | DSET-ZONE-002-OMITTED-LOCAL | valid "2040-02-29 16:05:09 America/New_York" | selector text "zone"; arguments [] | 0 | "" | "" | "2040022916:05:09" | "2040-02-29 16:05:09" | "2040-02-29 16:05:09" | "2040-02-29 16:05:09" | "" |
      | DSET-ZONE-005-ALIAS | valid "2040-02-29 16:05:09 America/New_York" | selector text "zone"; arguments [text "EST"] | 0 | "" | "" | "2040022916:05:09" | "2040-02-29 16:05:09" | "2040-02-29 21:05:09" | "2040-02-29 21:05:09" | "" |
      | DSET-ZONE-006-ZERO-AS-ISDST | valid "2040-02-29 16:05:09 America/New_York" | selector text "zone"; arguments [number 0] | 0 | "" | "" | "2040022916:05:09" | "2040-02-29 16:05:09" | "2040-02-29 16:05:09" | "2040-02-29 16:05:09" | "" |
      | DSET-ZONE-007-ONE-AS-ISDST | valid "2040-02-29 16:05:09 America/New_York" | selector text "zone"; arguments [number 1] | 0 | "" | "" | "2040022916:05:09" | "2040-02-29 16:05:09" | "2040-02-29 16:05:09" | "2040-02-29 16:05:09" | "" |
      | DSET-ZONE-013-OVERLAP-DEFAULT | valid "2024-11-03 01:30:00 Etc/UTC" | selector text "zone"; arguments [text "America/New_York"] | 0 | "" | "" | "2024110301:30:00" | "2024-11-03 01:30:00" | "2024-11-03 06:30:00" | "2024-11-03 06:30:00" | "" |
      | DSET-ZONE-014-OVERLAP-STANDARD | valid "2024-11-03 01:30:00 Etc/UTC" | selector text "zone"; arguments [text "America/New_York", number 0] | 0 | "" | "" | "2024110301:30:00" | "2024-11-03 01:30:00" | "2024-11-03 06:30:00" | "2024-11-03 06:30:00" | "" |
      | DSET-ZONE-015-OVERLAP-DAYLIGHT | valid "2024-11-03 01:30:00 Etc/UTC" | selector text "zone"; arguments [text "America/New_York", number 1] | 0 | "" | "" | "2024110301:30:00" | "2024-11-03 01:30:00" | "2024-11-03 05:30:00" | "2024-11-03 05:30:00" | "" |
      | DSET-ZONE-008-EMPTY-ZONE | valid "2040-02-29 16:05:09 America/New_York" | selector text "zone"; arguments [text ""] | 0 | "" | "" | "2040022916:05:09" | "2040-02-29 16:05:09" | "2040-02-29 16:05:09" | "2040-02-29 16:05:09" | "" |
      | DSET-ZONE-019-ISDST-TWO | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "zone"; arguments [text "America/New_York", number 2] | 0 | "" | "" | "2040022916:05:09" | "2040-02-29 16:05:09" | "2040-02-29 21:05:09" | "2040-02-29 21:05:09" | "" |
      | DSET-ZDATE-001-LOCAL-UNSET | unset | selector text "zdate"; arguments [list [number 2041, number 1, number 2, number 3, number 4, number 5]] | 0 | "" | "" | "2041010203:04:05" | "2041-01-02 03:04:05" | "2041-01-02 03:04:05" | "2041-01-02 03:04:05" | "" |
      | DSET-ZDATE-002-NAMED-ZONE | valid "2040-02-29 16:05:09 America/Chicago" | selector text "zdate"; arguments [text "America/Los_Angeles", list [number 2041, number 1, number 2, number 3, number 4, number 5]] | 0 | "" | "" | "2041010203:04:05" | "2041-01-02 03:04:05" | "2041-01-02 11:04:05" | "2041-01-02 11:04:05" | "" |
      | DSET-ZDATE-004-OVERLAP-DEFAULT | unset | selector text "zdate"; arguments [text "America/New_York", list [number 2024, number 11, number 3, number 1, number 30, number 0]] | 0 | "" | "" | "2024110301:30:00" | "2024-11-03 01:30:00" | "2024-11-03 06:30:00" | "2024-11-03 06:30:00" | "" |
      | DSET-ZDATE-005-OVERLAP-STANDARD | unset | selector text "zdate"; arguments [text "America/New_York", list [number 2024, number 11, number 3, number 1, number 30, number 0], number 0] | 0 | "" | "" | "2024110301:30:00" | "2024-11-03 01:30:00" | "2024-11-03 06:30:00" | "2024-11-03 06:30:00" | "" |
      | DSET-ZDATE-006-OVERLAP-DAYLIGHT | unset | selector text "zdate"; arguments [text "America/New_York", list [number 2024, number 11, number 3, number 1, number 30, number 0], number 1] | 0 | "" | "" | "2024110301:30:00" | "2024-11-03 01:30:00" | "2024-11-03 05:30:00" | "2024-11-03 05:30:00" | "" |
      | DSET-ZDATE-007-LOCAL-OVERLAP-ISDST | unset | selector text "zdate"; arguments [list [number 2024, number 11, number 3, number 1, number 30, number 0], number 1] | 0 | "" | "" | "2024110301:30:00" | "2024-11-03 01:30:00" | "2024-11-03 01:30:00" | "2024-11-03 01:30:00" | "" |
      | DSET-ZDATE-014-ERROR-RECOVERY | valid "2040-02-29 16:05:09 Etc/UTC", then parse "not a valid date phrase" | selector text "zdate"; arguments [text "America/Chicago", list [number 2041, number 1, number 2, number 3, number 4, number 5]] | 0 | "[parse] Invalid date string" | "" | "2041010203:04:05" | "2041-01-02 03:04:05" | "2041-01-02 09:04:05" | "2041-01-02 09:04:05" | "" |
      | DSET-ZDATE-013-ISDST-TWO | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "zdate"; arguments [text "America/New_York", list [number 2041, number 1, number 2, number 3, number 4, number 5], number 2] | 0 | "" | "" | "2041010203:04:05" | "2041-01-02 03:04:05" | "2041-01-02 08:04:05" | "2041-01-02 08:04:05" | "" |

  Scenario Outline: Refused replacement empties the value: <case>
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
      | DSET-ZONE-010-EXTRA-ARGUMENT | valid "2040-02-29 16:05:09 America/New_York" | selector text "zone"; arguments [text "America/Chicago", number 0, text "extra"] | 1 | "" | "[set] Invalid arguments" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-ZONE-011-UNSET-RECEIVER | unset | selector text "zone"; arguments [text "America/Chicago"] | 1 | "" | "" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-ZONE-012-ERROR-RECEIVER | valid "2040-02-29 16:05:09 Etc/UTC", then parse "not a valid date phrase" | selector text "zone"; arguments [text "America/Chicago"] | 1 | "[parse] Invalid date string" | "[parse] Invalid date string" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-ZONE-016-GAP-DEFAULT | valid "2024-03-10 02:30:00 Etc/UTC" | selector text "zone"; arguments [text "America/New_York"] | 1 | "" | "[set] Invalid date/timezone" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-ZONE-017-GAP-STANDARD | valid "2024-03-10 02:30:00 Etc/UTC" | selector text "zone"; arguments [text "America/New_York", number 0] | 1 | "" | "[set] Invalid date/timezone" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-ZONE-018-GAP-DAYLIGHT | valid "2024-03-10 02:30:00 Etc/UTC" | selector text "zone"; arguments [text "America/New_York", number 1] | 1 | "" | "[set] Invalid date/timezone" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-ZDATE-008-GAP | unset | selector text "zdate"; arguments [text "America/New_York", list [number 2024, number 3, number 10, number 2, number 30, number 0]] | 1 | "" | "[set] Invalid date/timezone" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-ZDATE-009-INVALID-DATE | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "zdate"; arguments [text "America/New_York", list [number 2041, number 2, number 29, number 3, number 4, number 5]] | 1 | "" | "[set] Invalid date argument" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-ZDATE-011-OMITTED-DATE | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "zdate"; arguments [] | 1 | "" | "[set] Invalid arguments" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-ZDATE-012-EXTRA-ARGUMENT | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "zdate"; arguments [text "America/New_York", list [number 2041, number 1, number 2, number 3, number 4, number 5], number 0, text "extra"] | 1 | "" | "[set] Invalid arguments" | "" | "" | "" | "" | "[value] Object does not contain a date" |

  Scenario Outline: Replacement that ends without a status empties the value: <case>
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
      | DSET-ZONE-003-OFFSET-TEXT | valid "2040-02-29 16:05:09 America/New_York" | selector text "zone"; arguments [text "+05:30"] | not returned | "" | "" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-ZONE-004-OFFSET-LIST | valid "2040-02-29 16:05:09 America/New_York" | selector text "zone"; arguments [list [number 5, number 30, number 0]] | not returned | "" | "" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-ZONE-009-INVALID-ZONE | valid "2040-02-29 16:05:09 America/New_York" | selector text "zone"; arguments [text "Not/A_Zone"] | not returned | "" | "" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-ZONE-020-TWO-AS-SINGLE-ARG | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "zone"; arguments [number 2] | not returned | "" | "" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-ZDATE-003-OFFSET-LIST | unset | selector text "zdate"; arguments [list [number -5, number -30, number 0], list [number 2041, number 1, number 2, number 3, number 4, number 5]] | not returned | "" | "" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-ZDATE-010-INVALID-ZONE | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "zdate"; arguments [text "Not/A_Zone", list [number 2041, number 1, number 2, number 3, number 4, number 5]] | not returned | "" | "" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-ZDATE-015-OFFSET-TEXT | unset | selector text "zdate"; arguments [text "-05:30", list [number 2041, number 1, number 2, number 3, number 4, number 5]] | not returned | "" | "" | "" | "" | "" | "" | "[value] Object does not contain a date" |
