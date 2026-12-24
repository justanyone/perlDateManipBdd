@date-set @portable
Feature: Replacing one civil or clock field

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
      | DSET-FIELD-001-YEAR | valid "2040-02-29 16:05:09 America/Chicago" | selector text "y"; arguments [number 2044] | 0 | "" | "" | "2044022916:05:09" | "2044-02-29 16:05:09" | "2044-02-29 22:05:09" | "2044-02-29 22:05:09" | "" |
      | DSET-FIELD-002-MONTH | valid "2040-02-29 16:05:09 America/Chicago" | selector text "m"; arguments [number 1] | 0 | "" | "" | "2040012916:05:09" | "2040-01-29 16:05:09" | "2040-01-29 22:05:09" | "2040-01-29 22:05:09" | "" |
      | DSET-FIELD-003-DAY | valid "2040-02-29 16:05:09 America/Chicago" | selector text "d"; arguments [number 1] | 0 | "" | "" | "2040020116:05:09" | "2040-02-01 16:05:09" | "2040-02-01 22:05:09" | "2040-02-01 22:05:09" | "" |
      | DSET-FIELD-004-HOUR-ZERO | valid "2040-02-29 16:05:09 America/Chicago" | selector text "h"; arguments [number 0] | 0 | "" | "" | "2040022900:05:09" | "2040-02-29 00:05:09" | "2040-02-29 06:05:09" | "2040-02-29 06:05:09" | "" |
      | DSET-FIELD-005-MINUTE-ZERO | valid "2040-02-29 16:05:09 America/Chicago" | selector text "mn"; arguments [number 0] | 0 | "" | "" | "2040022916:00:09" | "2040-02-29 16:00:09" | "2040-02-29 22:00:09" | "2040-02-29 22:00:09" | "" |
      | DSET-FIELD-006-SECOND-ZERO | valid "2040-02-29 16:05:09 America/Chicago" | selector text "s"; arguments [number 0] | 0 | "" | "" | "2040022916:05:00" | "2040-02-29 16:05:00" | "2040-02-29 22:05:00" | "2040-02-29 22:05:00" | "" |
      | DSET-FIELD-020-UPPERCASE | valid "2040-02-29 16:05:09 America/Chicago" | selector text "D"; arguments [number 1] | 0 | "" | "" | "2040020116:05:09" | "2040-02-01 16:05:09" | "2040-02-01 22:05:09" | "2040-02-01 22:05:09" | "" |
      | DSET-FIELD-028-OVERLAP-STANDARD | valid "2024-11-03 00:30:00 America/New_York" | selector text "h"; arguments [number 1, number 0] | 0 | "" | "" | "2024110301:30:00" | "2024-11-03 01:30:00" | "2024-11-03 06:30:00" | "2024-11-03 06:30:00" | "" |
      | DSET-FIELD-029-OVERLAP-DAYLIGHT | valid "2024-11-03 00:30:00 America/New_York" | selector text "h"; arguments [number 1, number 1] | 0 | "" | "" | "2024110301:30:00" | "2024-11-03 01:30:00" | "2024-11-03 05:30:00" | "2024-11-03 05:30:00" | "" |
      | DSET-FIELD-027-OVERLAP-DEFAULT | valid "2024-11-03 00:30:00 America/New_York" | selector text "h"; arguments [number 1] | 0 | "" | "" | "2024110301:30:00" | "2024-11-03 01:30:00" | "2024-11-03 05:30:00" | "2024-11-03 05:30:00" | "" |
      | DSET-FIELD-008-MONTH-ZERO | valid "2040-02-29 16:05:09 America/Chicago" | selector text "m"; arguments [number 0] | 0 | "" | "" | "2040002916:05:09" | "2040-00-29 16:05:09" | "2040-00-29 22:05:09" | "2040-00-29 22:05:09" | "" |
      | DSET-FIELD-009-DAY-ZERO | valid "2040-02-29 16:05:09 America/Chicago" | selector text "d"; arguments [number 0] | 0 | "" | "" | "2040020016:05:09" | "2040-02-00 16:05:09" | "2040-01-31 22:05:09" | "2040-01-31 22:05:09" | "" |
      | DSET-FIELD-010-MONTH-13 | valid "2040-02-29 16:05:09 America/Chicago" | selector text "m"; arguments [number 13] | 0 | "" | "" | "2040132916:05:09" | "2040-13-29 16:05:09" | "2040-13-29 22:05:09" | "2040-13-29 22:05:09" | "" |
      | DSET-FIELD-011-DAY-31-COMPAT | valid "2040-02-29 16:05:09 America/Chicago" | selector text "d"; arguments [number 31] | 0 | "" | "" | "2040023116:05:09" | "2040-02-31 16:05:09" | "2040-03-02 22:05:09" | "2040-03-02 22:05:09" | "" |
      | DSET-FIELD-012-DAY-32 | valid "2040-02-29 16:05:09 America/Chicago" | selector text "d"; arguments [number 32] | 0 | "" | "" | "2040023216:05:09" | "2040-02-32 16:05:09" | "2040-03-03 22:05:09" | "2040-03-03 22:05:09" | "" |
      | DSET-FIELD-013-HOUR-24 | valid "2040-02-29 16:05:09 America/Chicago" | selector text "h"; arguments [number 24] | 0 | "" | "" | "2040022924:05:09" | "2040-02-29 24:05:09" | "2040-03-01 06:05:09" | "2040-03-01 06:05:09" | "" |
      | DSET-FIELD-014-MINUTE-60 | valid "2040-02-29 16:05:09 America/Chicago" | selector text "mn"; arguments [number 60] | 0 | "" | "" | "2040022916:60:09" | "2040-02-29 16:60:09" | "2040-02-29 23:00:09" | "2040-02-29 23:00:09" | "" |
      | DSET-FIELD-015-SECOND-60 | valid "2040-02-29 16:05:09 America/Chicago" | selector text "s"; arguments [number 60] | 0 | "" | "" | "2040022916:05:60" | "2040-02-29 16:05:60" | "2040-02-29 22:06:00" | "2040-02-29 22:06:00" | "" |
      | DSET-FIELD-016-NONNUMERIC | valid "2040-02-29 16:05:09 America/Chicago" | selector text "d"; arguments [text "nope"] | 0 | "" | "" | "204002nope16:05:09" | "2040-02-nope 16:05:09" | "2040-01-31 22:05:09" | "2040-01-31 22:05:09" | "" |
      | DSET-FIELD-017-UNDEFINED | valid "2040-02-29 16:05:09 America/Chicago" | selector text "d"; arguments [undefined] | 0 | "" | "" | "20400216:05:09" | "2040-02-undefined 16:05:09" | "2040-01-31 22:05:09" | "2040-01-31 22:05:09" | "" |
      | DSET-FIELD-033-ISDST-TWO | valid "2040-02-29 16:05:09 America/New_York" | selector text "d"; arguments [number 1, number 2] | 0 | "" | "" | "2040020116:05:09" | "2040-02-01 16:05:09" | "2040-02-01 21:05:09" | "2040-02-01 21:05:09" | "" |
      | DSET-FIELD-034-NEGATIVE-DAY | valid "2040-02-29 16:05:09 America/New_York" | selector text "d"; arguments [number -1] | 0 | "" | "" | "204002-116:05:09" | "2040-02--1 16:05:09" | "2040-01-30 21:05:09" | "2040-01-30 21:05:09" | "" |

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
      | DSET-FIELD-007-YEAR-ZERO | valid "2040-02-29 16:05:09 America/Chicago" | selector text "y"; arguments [number 0] | 1 | "" | "[set] Invalid date/timezone" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-FIELD-018-OMITTED-VALUE | valid "2040-02-29 16:05:09 America/Chicago" | selector text "d"; arguments [] | 1 | "" | "[set] Invalid arguments" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-FIELD-019-EXTRA-ARGUMENT | valid "2040-02-29 16:05:09 America/Chicago" | selector text "d"; arguments [number 1, number 0, text "extra"] | 1 | "" | "[set] Invalid arguments" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-FIELD-021-UNKNOWN | valid "2040-02-29 16:05:09 America/Chicago" | selector text "bogus"; arguments [number 1] | 1 | "" | "[set] Invalid field" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-FIELD-022-EMPTY-NAME | valid "2040-02-29 16:05:09 America/Chicago" | selector text ""; arguments [number 1] | 1 | "" | "[set] Invalid field" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-FIELD-023-OMITTED-NAME | valid "2040-02-29 16:05:09 America/Chicago" | selector omitted; arguments [] | 1 | "" | "[set] Invalid field" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-FIELD-024-MULTIPLE-FIELDS | valid "2040-02-29 16:05:09 America/Chicago" | selector text "y"; arguments [number 2044, text "m", number 1] | 1 | "" | "[set] Invalid arguments" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-FIELD-025-UNSET-RECEIVER | unset | selector text "d"; arguments [number 1] | 1 | "" | "" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-FIELD-026-ERROR-RECEIVER | valid "2040-02-29 16:05:09 Etc/UTC", then parse "not a valid date phrase" | selector text "d"; arguments [number 1] | 1 | "[parse] Invalid date string" | "[parse] Invalid date string" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-FIELD-030-GAP-DEFAULT | valid "2024-03-10 01:30:00 America/New_York" | selector text "h"; arguments [number 2] | 1 | "" | "[set] Invalid date/timezone" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-FIELD-031-GAP-STANDARD | valid "2024-03-10 01:30:00 America/New_York" | selector text "h"; arguments [number 2, number 0] | 1 | "" | "[set] Invalid date/timezone" | "" | "" | "" | "" | "[value] Object does not contain a date" |
      | DSET-FIELD-032-GAP-DAYLIGHT | valid "2024-03-10 01:30:00 America/New_York" | selector text "h"; arguments [number 2, number 1] | 1 | "" | "[set] Invalid date/timezone" | "" | "" | "" | "" | "[value] Object does not contain a date" |
