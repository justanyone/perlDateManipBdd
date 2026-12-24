@date-set @portable
Feature: Replacing all civil fields or all clock fields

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
      | DSET-DATE-001-RETAIN-ZONE | valid "2040-02-29 16:05:09 America/Chicago" | selector text "date"; arguments [list [number 2041, number 1, number 2, number 3, number 4, number 5]] | 0 | "" | "" | "2041010203:04:05" | "2041-01-02 03:04:05" | "2041-01-02 09:04:05" | "2041-01-02 09:04:05" | "" |
      | DSET-DATE-002-UNSET-LOCAL | unset | selector text "date"; arguments [list [number 2041, number 1, number 2, number 3, number 4, number 5]] | 0 | "" | "" | "2041010203:04:05" | "2041-01-02 03:04:05" | "2041-01-02 03:04:05" | "2041-01-02 03:04:05" | "" |
      | DSET-DATE-003-ERROR-RECOVERY | valid "2040-02-29 16:05:09 Etc/UTC", then parse "not a valid date phrase" | selector text "date"; arguments [list [number 2041, number 1, number 2, number 3, number 4, number 5]] | 0 | "[parse] Invalid date string" | "" | "2041010203:04:05" | "2041-01-02 03:04:05" | "2041-01-02 03:04:05" | "2041-01-02 03:04:05" | "" |
      | DSET-DATE-004-OVERLAP-DEFAULT | valid "2040-02-29 16:05:09 America/New_York" | selector text "date"; arguments [list [number 2024, number 11, number 3, number 1, number 30, number 0]] | 0 | "" | "" | "2024110301:30:00" | "2024-11-03 01:30:00" | "2024-11-03 06:30:00" | "2024-11-03 06:30:00" | "" |
      | DSET-DATE-005-OVERLAP-STANDARD | valid "2040-02-29 16:05:09 America/New_York" | selector text "date"; arguments [list [number 2024, number 11, number 3, number 1, number 30, number 0], number 0] | 0 | "" | "" | "2024110301:30:00" | "2024-11-03 01:30:00" | "2024-11-03 06:30:00" | "2024-11-03 06:30:00" | "" |
      | DSET-DATE-006-OVERLAP-DAYLIGHT | valid "2040-02-29 16:05:09 America/New_York" | selector text "date"; arguments [list [number 2024, number 11, number 3, number 1, number 30, number 0], number 1] | 0 | "" | "" | "2024110301:30:00" | "2024-11-03 01:30:00" | "2024-11-03 05:30:00" | "2024-11-03 05:30:00" | "" |
      | DSET-DATE-018-HOUR-24-MIDNIGHT | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "date"; arguments [list [number 2041, number 1, number 2, number 24, number 0, number 0]] | 0 | "" | "" | "2041010224:00:00" | "2041-01-02 24:00:00" | "2041-01-02 24:00:00" | "2041-01-03 00:00:00" | "" |
      | DSET-DATE-014-ISDST-TWO | valid "2040-02-29 16:05:09 America/New_York" | selector text "date"; arguments [list [number 2041, number 1, number 2, number 3, number 4, number 5], number 2] | 0 | "" | "" | "2041010203:04:05" | "2041-01-02 03:04:05" | "2041-01-02 08:04:05" | "2041-01-02 08:04:05" | "" |
      | DSET-TIME-001-VALID | valid "2040-02-29 16:05:09 America/Chicago" | selector text "time"; arguments [list [number 3, number 4, number 5]] | 0 | "" | "" | "2040022903:04:05" | "2040-02-29 03:04:05" | "2040-02-29 09:04:05" | "2040-02-29 09:04:05" | "" |
      | DSET-TIME-002-ALL-ZERO | valid "2040-02-29 16:05:09 America/Chicago" | selector text "time"; arguments [list [number 0, number 0, number 0]] | 0 | "" | "" | "2040022900:00:00" | "2040-02-29 00:00:00" | "2040-02-29 06:00:00" | "2040-02-29 06:00:00" | "" |
      | DSET-TIME-004-OVERLAP-STANDARD | valid "2024-11-03 00:30:00 America/New_York" | selector text "time"; arguments [list [number 1, number 30, number 0], number 0] | 0 | "" | "" | "2024110301:30:00" | "2024-11-03 01:30:00" | "2024-11-03 06:30:00" | "2024-11-03 06:30:00" | "" |
      | DSET-TIME-005-OVERLAP-DAYLIGHT | valid "2024-11-03 00:30:00 America/New_York" | selector text "time"; arguments [list [number 1, number 30, number 0], number 1] | 0 | "" | "" | "2024110301:30:00" | "2024-11-03 01:30:00" | "2024-11-03 05:30:00" | "2024-11-03 05:30:00" | "" |
      | DSET-TIME-009-HOUR-24 | valid "2040-02-29 16:05:09 America/Chicago" | selector text "time"; arguments [list [number 24, number 0, number 0]] | 0 | "" | "" | "2040022924:00:00" | "2040-02-29 24:00:00" | "2040-03-01 06:00:00" | "2040-03-01 06:00:00" | "" |
      | DSET-TIME-003-OVERLAP-DEFAULT | valid "2024-11-03 00:30:00 America/New_York" | selector text "time"; arguments [list [number 1, number 30, number 0]] | 0 | "" | "" | "2024110301:30:00" | "2024-11-03 01:30:00" | "2024-11-03 05:30:00" | "2024-11-03 05:30:00" | "" |
      | DSET-TIME-014-ISDST-TWO | valid "2040-02-29 16:05:09 America/New_York" | selector text "time"; arguments [list [number 3, number 4, number 5], number 2] | 0 | "" | "" | "2040022903:04:05" | "2040-02-29 03:04:05" | "2040-02-29 08:04:05" | "2040-02-29 08:04:05" | "" |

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
      | DSET-DATE-007-GAP | valid "2040-02-29 16:05:09 America/New_York" | selector text "date"; arguments [list [number 2024, number 3, number 10, number 2, number 30, number 0]] | 1 | "" | "[set] Invalid date/timezone" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-DATE-008-INVALID-DATE | valid "2040-02-29 16:05:09 America/Chicago" | selector text "date"; arguments [list [number 2041, number 2, number 29, number 3, number 4, number 5]] | 1 | "" | "[set] Invalid date argument" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-DATE-009-SHORT-ARRAY | valid "2040-02-29 16:05:09 America/Chicago" | selector text "date"; arguments [list [number 2041, number 1, number 2]] | 1 | "" | "[set] Invalid date argument" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-DATE-010-LONG-ARRAY | valid "2040-02-29 16:05:09 America/Chicago" | selector text "date"; arguments [list [number 2041, number 1, number 2, number 3, number 4, number 5, number 6]] | 1 | "" | "[set] Invalid date/timezone" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-DATE-012-OMITTED-DATE | valid "2040-02-29 16:05:09 America/Chicago" | selector text "date"; arguments [] | 1 | "" | "[set] Invalid arguments" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-DATE-013-EXTRA-ARGUMENT | valid "2040-02-29 16:05:09 America/Chicago" | selector text "date"; arguments [list [number 2041, number 1, number 2, number 3, number 4, number 5], number 0, text "extra"] | 1 | "" | "[set] Invalid arguments" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-DATE-015-YEAR-ZERO | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "date"; arguments [list [number 0, number 1, number 2, number 3, number 4, number 5]] | 1 | "" | "[set] Invalid date argument" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-DATE-016-MONTH-ZERO | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "date"; arguments [list [number 2041, number 0, number 2, number 3, number 4, number 5]] | 1 | "" | "[set] Invalid date argument" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-DATE-017-DAY-ZERO | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "date"; arguments [list [number 2041, number 1, number 0, number 3, number 4, number 5]] | 1 | "" | "[set] Invalid date argument" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-DATE-019-HOUR-24-NONZERO | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "date"; arguments [list [number 2041, number 1, number 2, number 24, number 1, number 0]] | 1 | "" | "[set] Invalid date argument" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-TIME-006-GAP-DEFAULT | valid "2024-03-10 01:30:00 America/New_York" | selector text "time"; arguments [list [number 2, number 30, number 0]] | 1 | "" | "[set] Invalid date/timezone" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-TIME-007-GAP-STANDARD | valid "2024-03-10 01:30:00 America/New_York" | selector text "time"; arguments [list [number 2, number 30, number 0], number 0] | 1 | "" | "[set] Invalid date/timezone" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-TIME-008-GAP-DAYLIGHT | valid "2024-03-10 01:30:00 America/New_York" | selector text "time"; arguments [list [number 2, number 30, number 0], number 1] | 1 | "" | "[set] Invalid date/timezone" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-TIME-010-SHORT-ARRAY | valid "2040-02-29 16:05:09 America/Chicago" | selector text "time"; arguments [list [number 3, number 4]] | 1 | "" | "[set] Invalid time argument" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-TIME-012-OMITTED-TIME | valid "2040-02-29 16:05:09 America/Chicago" | selector text "time"; arguments [] | 1 | "" | "[set] Invalid arguments" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-TIME-013-EXTRA-ARGUMENT | valid "2040-02-29 16:05:09 America/Chicago" | selector text "time"; arguments [list [number 3, number 4, number 5], number 0, text "extra"] | 1 | "" | "[set] Invalid arguments" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-TIME-015-UNSET-RECEIVER | unset | selector text "time"; arguments [list [number 3, number 4, number 5]] | 1 | "" | "" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-TIME-016-ERROR-RECEIVER | valid "2040-02-29 16:05:09 Etc/UTC", then parse "not a valid date phrase" | selector text "time"; arguments [list [number 3, number 4, number 5]] | 1 | "[parse] Invalid date string" | "[parse] Invalid date string" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-TIME-017-MINUTE-60 | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "time"; arguments [list [number 23, number 60, number 0]] | 1 | "" | "[set] Invalid time argument" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-TIME-018-SECOND-60 | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "time"; arguments [list [number 23, number 0, number 60]] | 1 | "" | "[set] Invalid time argument" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-TIME-019-HOUR-24-NONZERO | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "time"; arguments [list [number 24, number 1, number 0]] | 1 | "" | "[set] Invalid time argument" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-TIME-020-NEGATIVE-HOUR | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "time"; arguments [list [number -1, number 0, number 0]] | 1 | "" | "[set] Invalid time argument" | "" | "" | "" | "" | "[value] Object does not contain a date" |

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
      | DSET-DATE-011-SCALAR | valid "2040-02-29 16:05:09 America/Chicago" | selector text "date"; arguments [text "2041010203:04:05"] | not returned | "" | "" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-TIME-011-SCALAR | valid "2040-02-29 16:05:09 America/Chicago" | selector text "time"; arguments [text "03:04:05"] | not returned | "" | "" | "" | "" | "" | "" | "[value] Object does not contain a date" |
