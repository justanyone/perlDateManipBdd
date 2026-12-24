@fixed-offsets @edge
Feature: Offset spellings, zone names and daylight-saving edges when parsing

  Scenario Outline: Accept civil time text in <case>
    When I parse the civil time "<text>" with the fixed-offset parser
    Then the UTC text is "<utc>"
    And formatting as local date, time, numeric offset, and zone text is "<formatted>"
    And the selected zone name is "<zone>"
    And the parse error is empty

    Examples:
      | case | text | utc | formatted | zone |
      | FO-FORM-HOURS | 2040-02-29 12:34:56 +05 | 2040022907:34:56 | 2040-02-29 12:34:56 +0500 +05 | +05:00:00 |
      | FO-FORM-COMPACT | 2040-02-29 12:34:56 +0530 | 2040022907:04:56 | 2040-02-29 12:34:56 +0530 +0530 | +05:30:00 |
      | FO-FORM-COLON | 2040-02-29 12:34:56 +05:30 | 2040022907:04:56 | 2040-02-29 12:34:56 +0530 +0530 | +05:30:00 |
      | FO-FORM-COMPACT-SECONDS | 2040-02-29 12:34:56 +053000 | 2040022907:04:56 | 2040-02-29 12:34:56 +0530 +0530 | +05:30:00 |
      | FO-FORM-NEGATIVE-HOURS | 2040-02-29 12:34:56 -05 | 2040022917:34:56 | 2040-02-29 12:34:56 -0500 -05 | -05:00:00 |
      | FO-FORM-PARENTHESIS | 2040-02-29 12:34:56 +0530 (IST) | 2040022907:04:56 | 2040-02-29 12:34:56 +0530 IST | +05:30:00 |
      | FO-ABBREV-ONLY | 2040-02-29 12:34:56 EST | 2040022917:34:56 | 2040-02-29 12:34:56 -0500 EST | -05:00:00 |
      | FO-ABBREV-LOWER | 2040-02-29 12:34:56 est | 2040022917:34:56 | 2040-02-29 12:34:56 -0500 EST | -05:00:00 |
      | FO-ZONE-NAME | 2040-02-29 12:34:56 Asia/Kathmandu | 2040022906:49:56 | 2040-02-29 12:34:56 +0545 +0545 | +05:45:00 |
      | FO-ZONE-ALIAS | 2040-02-29 12:34:56 US/Eastern | 2040022917:34:56 | 2040-02-29 12:34:56 -0500 EST | -05:00:00 |
      | FO-ZULU | 2040-02-29 12:34:56 Z | 2040022912:34:56 | 2040-02-29 12:34:56 +0000 Z | +00:00:00 |
      | FO-GMT | 2040-02-29 12:34:56 GMT | 2040022912:34:56 | 2040-02-29 12:34:56 +0000 GMT | +00:00:00 |
      | FO-ETC-NAME | 2040-02-29 12:34:56 Etc/GMT+5 | 2040022907:34:56 | 2040-02-29 12:34:56 +0500 GMT+5 | +05:00:00 |
      | FO-HALF-HOUR-DST | 2040-02-29 12:34:56 +1030 | 2040022902:04:56 | 2040-02-29 12:34:56 +1030 ACDT | +10:30:00 |
      | FO-GAP-OFFSET | 2040-03-11 02:30:00 -0500 | 2040031107:30:00 | 2040-03-11 02:30:00 -0500 -05 | -05:00:00 |
      | FO-OVERLAP-ZONE | 2040-11-04 01:30:00 America/New_York | 2040110406:30:00 | 2040-11-04 01:30:00 -0500 EST | -05:00:00 |
      | FO-OVERLAP-EDT | 2040-11-04 01:30:00 EDT | 2040110405:30:00 | 2040-11-04 01:30:00 -0400 EDT | -04:00:00 |
      | FO-OVERLAP-EST | 2040-11-04 01:30:00 EST | 2040110406:30:00 | 2040-11-04 01:30:00 -0500 EST | -05:00:00 |
      | FO-OVERLAP-OFFSET-EDT | 2040-11-04 01:30:00 -0400 | 2040110405:30:00 | 2040-11-04 01:30:00 -0400 EDT | -04:00:00 |
      | FO-OVERLAP-OFFSET-EST | 2040-11-04 01:30:00 -0500 | 2040110406:30:00 | 2040-11-04 01:30:00 -0500 CDT | -05:00:00 |
      | FO-YEAR-ROLLOVER | 2040-01-01 00:15:00 +0545 | 2039123118:30:00 | 2040-01-01 00:15:00 +0545 +0545 | +05:45:00 |
      | FO-HISTORIC-SECONDS | 1880-01-01 00:00:00 America/Chicago | 1880010105:50:36 | 1880-01-01 00:00:00 -055036 LMT | -05:50:36 |
      | FO-FORM-ABBREV-SUMMER | 2040-07-01 12:00:00 +0100 BST | 2040070111:00:00 | 2040-07-01 12:00:00 +0100 BST | +01:00:00 |

  Scenario Outline: Reject civil time text in <case>
    When I parse the civil time "<text>" with the fixed-offset parser
    Then the parse is rejected

    Examples:
      | case | text |
      | FO-FORM-ABBREV | 2040-02-29 12:34:56 +0100 BST |
      | FO-SECOND-LMT | 2040-02-29 12:34:56 -05:50:36 |
      | FO-UNUSED-OFFSET | 2040-02-29 12:34:56 +00:01 |
      | FO-OUT-OF-RANGE | 2040-02-29 12:34:56 +25:00 |
      | FO-BAD-MINUTES | 2040-02-29 12:34:56 +05:75 |
      | FO-UNKNOWN-ABBREV | 2040-02-29 12:34:56 QQQ |
      | FO-WRONG-PAIR | 2040-02-29 12:34:56 +0545 EST |
      | FO-UNKNOWN-NAME | 2040-02-29 12:34:56 No/Such_Zone |
      | FO-GAP-ZONE | 2040-03-11 02:30:00 America/New_York |
      | FO-SKIPPED-DAY | 2011-12-30 12:00:00 Pacific/Apia |

  Scenario: Parse with an offset zone preference in FO-PREFERENCE-WHOLE-HOUR
    Given the offset zone preference ["-05:00","America/Toronto"]
    When I parse the civil time "2040-02-29 12:34:56 -0500" with the fixed-offset parser
    Then the parsed-zone text is "2040022912:34:56"
    And the UTC text is "2040022917:34:56"
    And formatting as local date, time, numeric offset, and zone text is "2040-02-29 12:34:56 -0500 EST"
    And the parse error is empty

  Scenario: Parse with an offset zone preference in FO-PREFERENCE-CHICAGO
    Given the offset zone preference ["-05:00","America/Chicago"]
    When I parse the civil time "2040-07-01 12:34:56 -0500" with the fixed-offset parser
    Then the parsed-zone text is "2040070112:34:56"
    And the UTC text is "2040070117:34:56"
    And formatting as local date, time, numeric offset, and zone text is "2040-07-01 12:34:56 -0500 CDT"
    And the parse error is empty

