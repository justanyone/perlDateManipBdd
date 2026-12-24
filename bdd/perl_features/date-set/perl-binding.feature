@date-set @perl-binding @excluded-from-portable-handoff
Feature: Perl carriers and diagnostics for date field replacement
  Fixed profile as in the portable date-set features. A case identifier refers
  to the portable scenario with the same receiver and request.

  Scenario Outline: An interrupted request raises a Perl exception: <case>
    Given the date receiver <receiver>
    When Perl applies the replacement <request>
    Then the call returns no status and raises an exception starting "<exception>"
    And the request emits 0 warnings
    And every reading is empty and the error is "[value] Object does not contain a date"

    Examples:
      | case | receiver | request | exception |
      | ZONE-003-OFFSET-TEXT | valid "2040-02-29 16:05:09 America/New_York" | selector text "zone"; arguments [text "+05:30"] | Can't locate object method "__zone" via package "Date::Manip::Base" |
      | ZONE-004-OFFSET-LIST | valid "2040-02-29 16:05:09 America/New_York" | selector text "zone"; arguments [list [number 5, number 30, number 0]] | Can't locate object method "__zone" via package "Date::Manip::Base" |
      | ZONE-009-INVALID-ZONE | valid "2040-02-29 16:05:09 America/New_York" | selector text "zone"; arguments [text "Not/A_Zone"] | Can't locate object method "__zone" via package "Date::Manip::Base" |
      | ZONE-020-TWO-AS-SINGLE-ARG | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "zone"; arguments [number 2] | Can't locate object method "__zone" via package "Date::Manip::Base" |
      | ZDATE-003-OFFSET-LIST | unset | selector text "zdate"; arguments [list [number -5, number -30, number 0], list [number 2041, number 1, number 2, number 3, number 4, number 5]] | Can't locate object method "__zone" via package "Date::Manip::Base" |
      | ZDATE-010-INVALID-ZONE | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "zdate"; arguments [text "Not/A_Zone", list [number 2041, number 1, number 2, number 3, number 4, number 5]] | Can't locate object method "__zone" via package "Date::Manip::Base" |
      | ZDATE-015-OFFSET-TEXT | unset | selector text "zdate"; arguments [text "-05:30", list [number 2041, number 1, number 2, number 3, number 4, number 5]] | Can't locate object method "__zone" via package "Date::Manip::Base" |
      | DATE-011-SCALAR | valid "2040-02-29 16:05:09 America/Chicago" | selector text "date"; arguments [text "2041010203:04:05"] | Can't use string ("2041010203:04:05") as an ARRAY ref while "strict refs" in use |
      | TIME-011-SCALAR | valid "2040-02-29 16:05:09 America/Chicago" | selector text "time"; arguments [text "03:04:05"] | Can't use string ("03:04:05") as an ARRAY ref while "strict refs" in use |

  Scenario: An undefined replacement date is accepted and then cannot be read
    Given the date receiver valid "2040-02-29 16:05:09 America/New_York"
    When Perl applies the replacement selector text "date"; arguments [undefined]
    Then the replacement status is 0
    And reading the value raises an exception starting "Can't use an undefined value as an ARRAY reference"

  Scenario Outline: Warning census for a request: <case>
    Given the date receiver <receiver>
    When Perl applies the replacement <request>
    Then the request emits <count> warnings
    And each warning prefix occurs as often as listed in "<prefixes>"

    Examples:
      | case | receiver | request | count | prefixes |
      | DSET-DATE-001-RETAIN-ZONE | valid "2040-02-29 16:05:09 America/Chicago" | selector text "date"; arguments [list [number 2041, number 1, number 2, number 3, number 4, number 5]] | 0 |  |
      | DSET-DATE-002-UNSET-LOCAL | unset | selector text "date"; arguments [list [number 2041, number 1, number 2, number 3, number 4, number 5]] | 0 |  |
      | DSET-DATE-003-ERROR-RECOVERY | valid "2040-02-29 16:05:09 Etc/UTC", then parse "not a valid date phrase" | selector text "date"; arguments [list [number 2041, number 1, number 2, number 3, number 4, number 5]] | 0 |  |
      | DSET-DATE-004-OVERLAP-DEFAULT | valid "2040-02-29 16:05:09 America/New_York" | selector text "date"; arguments [list [number 2024, number 11, number 3, number 1, number 30, number 0]] | 0 |  |
      | DSET-DATE-005-OVERLAP-STANDARD | valid "2040-02-29 16:05:09 America/New_York" | selector text "date"; arguments [list [number 2024, number 11, number 3, number 1, number 30, number 0], number 0] | 0 |  |
      | DSET-DATE-006-OVERLAP-DAYLIGHT | valid "2040-02-29 16:05:09 America/New_York" | selector text "date"; arguments [list [number 2024, number 11, number 3, number 1, number 30, number 0], number 1] | 0 |  |
      | DSET-DATE-018-HOUR-24-MIDNIGHT | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "date"; arguments [list [number 2041, number 1, number 2, number 24, number 0, number 0]] | 0 |  |
      | DSET-DATE-014-ISDST-TWO | valid "2040-02-29 16:05:09 America/New_York" | selector text "date"; arguments [list [number 2041, number 1, number 2, number 3, number 4, number 5], number 2] | 0 |  |
      | DSET-TIME-001-VALID | valid "2040-02-29 16:05:09 America/Chicago" | selector text "time"; arguments [list [number 3, number 4, number 5]] | 0 |  |
      | DSET-TIME-002-ALL-ZERO | valid "2040-02-29 16:05:09 America/Chicago" | selector text "time"; arguments [list [number 0, number 0, number 0]] | 0 |  |
      | DSET-TIME-004-OVERLAP-STANDARD | valid "2024-11-03 00:30:00 America/New_York" | selector text "time"; arguments [list [number 1, number 30, number 0], number 0] | 0 |  |
      | DSET-TIME-005-OVERLAP-DAYLIGHT | valid "2024-11-03 00:30:00 America/New_York" | selector text "time"; arguments [list [number 1, number 30, number 0], number 1] | 0 |  |
      | DSET-TIME-009-HOUR-24 | valid "2040-02-29 16:05:09 America/Chicago" | selector text "time"; arguments [list [number 24, number 0, number 0]] | 0 |  |
      | DSET-TIME-003-OVERLAP-DEFAULT | valid "2024-11-03 00:30:00 America/New_York" | selector text "time"; arguments [list [number 1, number 30, number 0]] | 0 |  |
      | DSET-TIME-014-ISDST-TWO | valid "2040-02-29 16:05:09 America/New_York" | selector text "time"; arguments [list [number 3, number 4, number 5], number 2] | 0 |  |
      | DSET-DATE-007-GAP | valid "2040-02-29 16:05:09 America/New_York" | selector text "date"; arguments [list [number 2024, number 3, number 10, number 2, number 30, number 0]] | 0 |  |
      | DSET-DATE-008-INVALID-DATE | valid "2040-02-29 16:05:09 America/Chicago" | selector text "date"; arguments [list [number 2041, number 2, number 29, number 3, number 4, number 5]] | 0 |  |
      | DSET-DATE-009-SHORT-ARRAY | valid "2040-02-29 16:05:09 America/Chicago" | selector text "date"; arguments [list [number 2041, number 1, number 2]] | 3 | 1 x Use of uninitialized value $h in concatenation (.) or string; 1 x Use of uninitialized value $mn in concatenation (.) or string; 1 x Use of uninitialized value $s in concatenation (.) or string |
      | DSET-DATE-010-LONG-ARRAY | valid "2040-02-29 16:05:09 America/Chicago" | selector text "date"; arguments [list [number 2041, number 1, number 2, number 3, number 4, number 5, number 6]] | 0 |  |
      | DSET-DATE-012-OMITTED-DATE | valid "2040-02-29 16:05:09 America/Chicago" | selector text "date"; arguments [] | 0 |  |
      | DSET-DATE-013-EXTRA-ARGUMENT | valid "2040-02-29 16:05:09 America/Chicago" | selector text "date"; arguments [list [number 2041, number 1, number 2, number 3, number 4, number 5], number 0, text "extra"] | 0 |  |
      | DSET-DATE-015-YEAR-ZERO | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "date"; arguments [list [number 0, number 1, number 2, number 3, number 4, number 5]] | 0 |  |
      | DSET-DATE-016-MONTH-ZERO | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "date"; arguments [list [number 2041, number 0, number 2, number 3, number 4, number 5]] | 0 |  |
      | DSET-DATE-017-DAY-ZERO | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "date"; arguments [list [number 2041, number 1, number 0, number 3, number 4, number 5]] | 0 |  |
      | DSET-DATE-019-HOUR-24-NONZERO | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "date"; arguments [list [number 2041, number 1, number 2, number 24, number 1, number 0]] | 0 |  |
      | DSET-TIME-006-GAP-DEFAULT | valid "2024-03-10 01:30:00 America/New_York" | selector text "time"; arguments [list [number 2, number 30, number 0]] | 0 |  |
      | DSET-TIME-007-GAP-STANDARD | valid "2024-03-10 01:30:00 America/New_York" | selector text "time"; arguments [list [number 2, number 30, number 0], number 0] | 0 |  |
      | DSET-TIME-008-GAP-DAYLIGHT | valid "2024-03-10 01:30:00 America/New_York" | selector text "time"; arguments [list [number 2, number 30, number 0], number 1] | 0 |  |
      | DSET-TIME-010-SHORT-ARRAY | valid "2040-02-29 16:05:09 America/Chicago" | selector text "time"; arguments [list [number 3, number 4]] | 1 | 1 x Use of uninitialized value $s in concatenation (.) or string |
      | DSET-TIME-012-OMITTED-TIME | valid "2040-02-29 16:05:09 America/Chicago" | selector text "time"; arguments [] | 0 |  |
      | DSET-TIME-013-EXTRA-ARGUMENT | valid "2040-02-29 16:05:09 America/Chicago" | selector text "time"; arguments [list [number 3, number 4, number 5], number 0, text "extra"] | 0 |  |
      | DSET-TIME-015-UNSET-RECEIVER | unset | selector text "time"; arguments [list [number 3, number 4, number 5]] | 0 |  |
      | DSET-TIME-016-ERROR-RECEIVER | valid "2040-02-29 16:05:09 Etc/UTC", then parse "not a valid date phrase" | selector text "time"; arguments [list [number 3, number 4, number 5]] | 0 |  |
      | DSET-TIME-017-MINUTE-60 | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "time"; arguments [list [number 23, number 60, number 0]] | 0 |  |
      | DSET-TIME-018-SECOND-60 | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "time"; arguments [list [number 23, number 0, number 60]] | 0 |  |
      | DSET-TIME-019-HOUR-24-NONZERO | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "time"; arguments [list [number 24, number 1, number 0]] | 0 |  |
      | DSET-TIME-020-NEGATIVE-HOUR | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "time"; arguments [list [number -1, number 0, number 0]] | 0 |  |
      | DSET-DATE-011-SCALAR | valid "2040-02-29 16:05:09 America/Chicago" | selector text "date"; arguments [text "2041010203:04:05"] | 0 |  |
      | DSET-TIME-011-SCALAR | valid "2040-02-29 16:05:09 America/Chicago" | selector text "time"; arguments [text "03:04:05"] | 0 |  |
      | DSET-FIELD-001-YEAR | valid "2040-02-29 16:05:09 America/Chicago" | selector text "y"; arguments [number 2044] | 0 |  |
      | DSET-FIELD-002-MONTH | valid "2040-02-29 16:05:09 America/Chicago" | selector text "m"; arguments [number 1] | 0 |  |
      | DSET-FIELD-003-DAY | valid "2040-02-29 16:05:09 America/Chicago" | selector text "d"; arguments [number 1] | 0 |  |
      | DSET-FIELD-004-HOUR-ZERO | valid "2040-02-29 16:05:09 America/Chicago" | selector text "h"; arguments [number 0] | 0 |  |
      | DSET-FIELD-005-MINUTE-ZERO | valid "2040-02-29 16:05:09 America/Chicago" | selector text "mn"; arguments [number 0] | 0 |  |
      | DSET-FIELD-006-SECOND-ZERO | valid "2040-02-29 16:05:09 America/Chicago" | selector text "s"; arguments [number 0] | 0 |  |
      | DSET-FIELD-020-UPPERCASE | valid "2040-02-29 16:05:09 America/Chicago" | selector text "D"; arguments [number 1] | 0 |  |
      | DSET-FIELD-028-OVERLAP-STANDARD | valid "2024-11-03 00:30:00 America/New_York" | selector text "h"; arguments [number 1, number 0] | 0 |  |
      | DSET-FIELD-029-OVERLAP-DAYLIGHT | valid "2024-11-03 00:30:00 America/New_York" | selector text "h"; arguments [number 1, number 1] | 0 |  |
      | DSET-FIELD-027-OVERLAP-DEFAULT | valid "2024-11-03 00:30:00 America/New_York" | selector text "h"; arguments [number 1] | 0 |  |
      | DSET-FIELD-008-MONTH-ZERO | valid "2040-02-29 16:05:09 America/Chicago" | selector text "m"; arguments [number 0] | 0 |  |
      | DSET-FIELD-009-DAY-ZERO | valid "2040-02-29 16:05:09 America/Chicago" | selector text "d"; arguments [number 0] | 0 |  |
      | DSET-FIELD-010-MONTH-13 | valid "2040-02-29 16:05:09 America/Chicago" | selector text "m"; arguments [number 13] | 0 |  |
      | DSET-FIELD-011-DAY-31-COMPAT | valid "2040-02-29 16:05:09 America/Chicago" | selector text "d"; arguments [number 31] | 0 |  |
      | DSET-FIELD-012-DAY-32 | valid "2040-02-29 16:05:09 America/Chicago" | selector text "d"; arguments [number 32] | 0 |  |
      | DSET-FIELD-013-HOUR-24 | valid "2040-02-29 16:05:09 America/Chicago" | selector text "h"; arguments [number 24] | 0 |  |
      | DSET-FIELD-014-MINUTE-60 | valid "2040-02-29 16:05:09 America/Chicago" | selector text "mn"; arguments [number 60] | 0 |  |
      | DSET-FIELD-015-SECOND-60 | valid "2040-02-29 16:05:09 America/Chicago" | selector text "s"; arguments [number 60] | 0 |  |
      | DSET-FIELD-016-NONNUMERIC | valid "2040-02-29 16:05:09 America/Chicago" | selector text "d"; arguments [text "nope"] | 2 | 2 x Argument "nope" isn't numeric in integer multiplication (*) |
      | DSET-FIELD-017-UNDEFINED | valid "2040-02-29 16:05:09 America/Chicago" | selector text "d"; arguments [undefined] | 10 | 4 x Use of uninitialized value length($d) in integer eq (==); 4 x Use of uninitialized value $d in concatenation (.) or string; 2 x Use of uninitialized value $d in integer multiplication (*) |
      | DSET-FIELD-033-ISDST-TWO | valid "2040-02-29 16:05:09 America/New_York" | selector text "d"; arguments [number 1, number 2] | 0 |  |
      | DSET-FIELD-034-NEGATIVE-DAY | valid "2040-02-29 16:05:09 America/New_York" | selector text "d"; arguments [number -1] | 0 |  |
      | DSET-FIELD-007-YEAR-ZERO | valid "2040-02-29 16:05:09 America/Chicago" | selector text "y"; arguments [number 0] | 2 | 1 x Use of uninitialized value $beg in string comparison (cmp); 1 x Use of uninitialized value $end in string comparison (cmp) |
      | DSET-FIELD-018-OMITTED-VALUE | valid "2040-02-29 16:05:09 America/Chicago" | selector text "d"; arguments [] | 0 |  |
      | DSET-FIELD-019-EXTRA-ARGUMENT | valid "2040-02-29 16:05:09 America/Chicago" | selector text "d"; arguments [number 1, number 0, text "extra"] | 0 |  |
      | DSET-FIELD-021-UNKNOWN | valid "2040-02-29 16:05:09 America/Chicago" | selector text "bogus"; arguments [number 1] | 0 |  |
      | DSET-FIELD-022-EMPTY-NAME | valid "2040-02-29 16:05:09 America/Chicago" | selector text ""; arguments [number 1] | 0 |  |
      | DSET-FIELD-023-OMITTED-NAME | valid "2040-02-29 16:05:09 America/Chicago" | selector omitted; arguments [] | 1 | 1 x Use of uninitialized value $field in lc |
      | DSET-FIELD-024-MULTIPLE-FIELDS | valid "2040-02-29 16:05:09 America/Chicago" | selector text "y"; arguments [number 2044, text "m", number 1] | 0 |  |
      | DSET-FIELD-025-UNSET-RECEIVER | unset | selector text "d"; arguments [number 1] | 0 |  |
      | DSET-FIELD-026-ERROR-RECEIVER | valid "2040-02-29 16:05:09 Etc/UTC", then parse "not a valid date phrase" | selector text "d"; arguments [number 1] | 0 |  |
      | DSET-FIELD-030-GAP-DEFAULT | valid "2024-03-10 01:30:00 America/New_York" | selector text "h"; arguments [number 2] | 0 |  |
      | DSET-FIELD-031-GAP-STANDARD | valid "2024-03-10 01:30:00 America/New_York" | selector text "h"; arguments [number 2, number 0] | 0 |  |
      | DSET-FIELD-032-GAP-DAYLIGHT | valid "2024-03-10 01:30:00 America/New_York" | selector text "h"; arguments [number 2, number 1] | 0 |  |
      | DSE-ZONE-ETC-GMT | valid "2040-02-29 16:05:09 America/New_York" | selector text "zone"; arguments [text "Etc/GMT"] | 0 |  |
      | DSE-ZONE-GMT-ALIAS | valid "2040-02-29 16:05:09 America/New_York" | selector text "zone"; arguments [text "GMT"] | 0 |  |
      | DSE-ZDATE-ETC-GMT-UNSET | unset | selector text "zdate"; arguments [text "Etc/GMT", list [number 2041, number 1, number 2, number 3, number 4, number 5]] | 0 |  |
      | DSE-ZDATE-SPRING-GAP-LONDON | valid "2040-02-29 16:05:09 America/New_York" | selector text "zdate"; arguments [text "Europe/London", list [number 2040, number 3, number 25, number 1, number 30, number 0]] | 0 |  |
      | DSE-ZDATE-AUTUMN-DAYLIGHT-LONDON | valid "2040-02-29 16:05:09 America/New_York" | selector text "zdate"; arguments [text "Europe/London", list [number 2040, number 10, number 28, number 1, number 30, number 0], number 1] | 0 |  |
      | DSE-DATE-YEAR-9999 | valid "2040-02-29 16:05:09 America/New_York" | selector text "date"; arguments [list [number 9999, number 12, number 31, number 23, number 59, number 59]] | 0 |  |
      | DSE-DATE-YEAR-1 | valid "2040-02-29 16:05:09 America/New_York" | selector text "date"; arguments [list [number 1, number 1, number 1, number 0, number 0, number 0]] | 0 |  |
      | DSE-DATE-THREE-ARGUMENTS | valid "2040-02-29 16:05:09 America/New_York" | selector text "date"; arguments [list [number 2041, number 1, number 2, number 3, number 4, number 5], number 0, number 1] | 0 |  |
      | DSE-DATE-EMPTY-LIST | valid "2040-02-29 16:05:09 America/New_York" | selector text "date"; arguments [list []] | 3 | 1 x Use of uninitialized value $h in concatenation (.) or string; 1 x Use of uninitialized value $mn in concatenation (.) or string; 1 x Use of uninitialized value $s in concatenation (.) or string |
      | DSE-TIME-LAST-SECOND | valid "2040-02-29 16:05:09 America/New_York" | selector text "time"; arguments [list [number 23, number 59, number 59]] | 0 |  |
      | DSE-TIME-FALSE-ARGUMENT | valid "2040-02-29 16:05:09 America/New_York" | selector text "time"; arguments [number 0] | 0 |  |
      | DSE-SELECTOR-UPPER-DATE | valid "2040-02-29 16:05:09 America/New_York" | selector text "DATE"; arguments [list [number 2041, number 1, number 2, number 3, number 4, number 5]] | 0 |  |
      | DSE-SELECTOR-MIXED-TIME | valid "2040-02-29 16:05:09 America/New_York" | selector text "Time"; arguments [list [number 1, number 2, number 3]] | 0 |  |
      | DSE-YEAR-NEGATIVE | valid "2040-02-29 16:05:09 America/New_York" | selector text "y"; arguments [number -1] | 0 |  |
      | DSE-MONTH-NEGATIVE | valid "2040-02-29 16:05:09 America/New_York" | selector text "m"; arguments [number -1] | 0 |  |
      | DSE-MINUTE-NEGATIVE | valid "2040-02-29 16:05:09 America/New_York" | selector text "mn"; arguments [number -1] | 0 |  |
      | DSE-SECOND-NEGATIVE | valid "2040-02-29 16:05:09 America/New_York" | selector text "s"; arguments [number -30] | 0 |  |
      | DSE-HOUR-ON-ETC-GMT | valid "2040-02-29 16:05:09 Etc/GMT" | selector text "h"; arguments [number 3] | 0 |  |
      | DSE-TIME-ON-UNSET | unset | selector text "time"; arguments [list [number 1, number 2, number 3]] | 0 |  |
      | DSET-ZONE-001-EXPLICIT-NAMED | valid "2040-02-29 16:05:09 America/New_York" | selector text "zone"; arguments [text "America/Los_Angeles"] | 0 |  |
      | DSET-ZONE-002-OMITTED-LOCAL | valid "2040-02-29 16:05:09 America/New_York" | selector text "zone"; arguments [] | 0 |  |
      | DSET-ZONE-005-ALIAS | valid "2040-02-29 16:05:09 America/New_York" | selector text "zone"; arguments [text "EST"] | 0 |  |
      | DSET-ZONE-006-ZERO-AS-ISDST | valid "2040-02-29 16:05:09 America/New_York" | selector text "zone"; arguments [number 0] | 0 |  |
      | DSET-ZONE-007-ONE-AS-ISDST | valid "2040-02-29 16:05:09 America/New_York" | selector text "zone"; arguments [number 1] | 0 |  |
      | DSET-ZONE-013-OVERLAP-DEFAULT | valid "2024-11-03 01:30:00 Etc/UTC" | selector text "zone"; arguments [text "America/New_York"] | 0 |  |
      | DSET-ZONE-014-OVERLAP-STANDARD | valid "2024-11-03 01:30:00 Etc/UTC" | selector text "zone"; arguments [text "America/New_York", number 0] | 0 |  |
      | DSET-ZONE-015-OVERLAP-DAYLIGHT | valid "2024-11-03 01:30:00 Etc/UTC" | selector text "zone"; arguments [text "America/New_York", number 1] | 0 |  |
      | DSET-ZONE-008-EMPTY-ZONE | valid "2040-02-29 16:05:09 America/New_York" | selector text "zone"; arguments [text ""] | 0 |  |
      | DSET-ZONE-019-ISDST-TWO | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "zone"; arguments [text "America/New_York", number 2] | 0 |  |
      | DSET-ZDATE-001-LOCAL-UNSET | unset | selector text "zdate"; arguments [list [number 2041, number 1, number 2, number 3, number 4, number 5]] | 0 |  |
      | DSET-ZDATE-002-NAMED-ZONE | valid "2040-02-29 16:05:09 America/Chicago" | selector text "zdate"; arguments [text "America/Los_Angeles", list [number 2041, number 1, number 2, number 3, number 4, number 5]] | 0 |  |
      | DSET-ZDATE-004-OVERLAP-DEFAULT | unset | selector text "zdate"; arguments [text "America/New_York", list [number 2024, number 11, number 3, number 1, number 30, number 0]] | 0 |  |
      | DSET-ZDATE-005-OVERLAP-STANDARD | unset | selector text "zdate"; arguments [text "America/New_York", list [number 2024, number 11, number 3, number 1, number 30, number 0], number 0] | 0 |  |
      | DSET-ZDATE-006-OVERLAP-DAYLIGHT | unset | selector text "zdate"; arguments [text "America/New_York", list [number 2024, number 11, number 3, number 1, number 30, number 0], number 1] | 0 |  |
      | DSET-ZDATE-007-LOCAL-OVERLAP-ISDST | unset | selector text "zdate"; arguments [list [number 2024, number 11, number 3, number 1, number 30, number 0], number 1] | 0 |  |
      | DSET-ZDATE-014-ERROR-RECOVERY | valid "2040-02-29 16:05:09 Etc/UTC", then parse "not a valid date phrase" | selector text "zdate"; arguments [text "America/Chicago", list [number 2041, number 1, number 2, number 3, number 4, number 5]] | 0 |  |
      | DSET-ZDATE-013-ISDST-TWO | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "zdate"; arguments [text "America/New_York", list [number 2041, number 1, number 2, number 3, number 4, number 5], number 2] | 0 |  |
      | DSET-ZONE-010-EXTRA-ARGUMENT | valid "2040-02-29 16:05:09 America/New_York" | selector text "zone"; arguments [text "America/Chicago", number 0, text "extra"] | 0 |  |
      | DSET-ZONE-011-UNSET-RECEIVER | unset | selector text "zone"; arguments [text "America/Chicago"] | 0 |  |
      | DSET-ZONE-012-ERROR-RECEIVER | valid "2040-02-29 16:05:09 Etc/UTC", then parse "not a valid date phrase" | selector text "zone"; arguments [text "America/Chicago"] | 0 |  |
      | DSET-ZONE-016-GAP-DEFAULT | valid "2024-03-10 02:30:00 Etc/UTC" | selector text "zone"; arguments [text "America/New_York"] | 0 |  |
      | DSET-ZONE-017-GAP-STANDARD | valid "2024-03-10 02:30:00 Etc/UTC" | selector text "zone"; arguments [text "America/New_York", number 0] | 0 |  |
      | DSET-ZONE-018-GAP-DAYLIGHT | valid "2024-03-10 02:30:00 Etc/UTC" | selector text "zone"; arguments [text "America/New_York", number 1] | 0 |  |
      | DSET-ZDATE-008-GAP | unset | selector text "zdate"; arguments [text "America/New_York", list [number 2024, number 3, number 10, number 2, number 30, number 0]] | 0 |  |
      | DSET-ZDATE-009-INVALID-DATE | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "zdate"; arguments [text "America/New_York", list [number 2041, number 2, number 29, number 3, number 4, number 5]] | 0 |  |
      | DSET-ZDATE-011-OMITTED-DATE | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "zdate"; arguments [] | 0 |  |
      | DSET-ZDATE-012-EXTRA-ARGUMENT | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "zdate"; arguments [text "America/New_York", list [number 2041, number 1, number 2, number 3, number 4, number 5], number 0, text "extra"] | 0 |  |
      | DSET-ZONE-003-OFFSET-TEXT | valid "2040-02-29 16:05:09 America/New_York" | selector text "zone"; arguments [text "+05:30"] | 0 |  |
      | DSET-ZONE-004-OFFSET-LIST | valid "2040-02-29 16:05:09 America/New_York" | selector text "zone"; arguments [list [number 5, number 30, number 0]] | 0 |  |
      | DSET-ZONE-009-INVALID-ZONE | valid "2040-02-29 16:05:09 America/New_York" | selector text "zone"; arguments [text "Not/A_Zone"] | 0 |  |
      | DSET-ZONE-020-TWO-AS-SINGLE-ARG | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "zone"; arguments [number 2] | 0 |  |
      | DSET-ZDATE-003-OFFSET-LIST | unset | selector text "zdate"; arguments [list [number -5, number -30, number 0], list [number 2041, number 1, number 2, number 3, number 4, number 5]] | 0 |  |
      | DSET-ZDATE-010-INVALID-ZONE | valid "2040-02-29 16:05:09 Etc/UTC" | selector text "zdate"; arguments [text "Not/A_Zone", list [number 2041, number 1, number 2, number 3, number 4, number 5]] | 0 |  |
      | DSET-ZDATE-015-OFFSET-TEXT | unset | selector text "zdate"; arguments [text "-05:30", list [number 2041, number 1, number 2, number 3, number 4, number 5]] | 0 |  |
