@zone-transition-boundaries @edge
Feature: Historical second offsets, fractional hours and very late instants

  Background:
    Given an English ASCII date-time context
    And the configured local zone is "Etc/UTC"
    And numeric dates use month/day/year order
    And the fixed reference date-time is "2040-02-28 10:20:30 Etc/UTC"

  Scenario Outline: Convert a UTC instant for <case>
    Given observation case "<case>" uses named zone "<zone>"
    And the UTC date-time is "<utc>"
    When I convert that UTC value to the named zone
    Then the conversion succeeds
    And the civil date-time is "<local>"
    And the offset is "<offset>"
    And the daylight-saving flag is <dst>
    And the abbreviation is "<abbreviation>"
    And absolute period lookup for that UTC value returns the same offset, abbreviation, and daylight-saving flag
    And parsing and conversion each return status 0 with an empty error
    And rendering it with pattern "%Y-%m-%d %H:%M:%S %Z %z" returns "<rendered>"

    Examples:
      | case | zone | utc | local | offset | dst | abbreviation | rendered |
      | ZTB-LMT-BEFORE | America/Chicago | 1883-11-18 17:59:59 | 1883-11-18 12:09:23 | -05:50:36 | 0 | LMT | 1883-11-18 12:09:23 LMT -055036 |
      | ZTB-LMT-AT | America/Chicago | 1883-11-18 18:00:00 | 1883-11-18 12:00:00 | -06:00:00 | 0 | CST | 1883-11-18 12:00:00 CST -0600 |
      | ZTB-KOLKATA-SECONDS | Asia/Kolkata | 1900-01-01 00:00:00 | 1900-01-01 05:21:10 | +05:21:10 | 0 | MMT | 1900-01-01 05:21:10 MMT +052110 |
      | ZTB-MONROVIA-SECONDS | Africa/Monrovia | 1971-01-01 00:00:00 | 1970-12-31 23:15:30 | -00:44:30 | 0 | MMT | 1970-12-31 23:15:30 MMT -004430 |
      | ZTB-AMSTERDAM-SECONDS | Europe/Amsterdam | 1930-01-01 00:00:00 | 1930-01-01 00:00:00 | +00:00:00 | 0 | WET | 1930-01-01 00:00:00 WET +0000 |
      | ZTB-KATHMANDU-BEFORE | Asia/Kathmandu | 1985-12-31 18:29:59 | 1985-12-31 23:59:59 | +05:30:00 | 0 | +0530 | 1985-12-31 23:59:59 +0530 +0530 |
      | ZTB-KATHMANDU-AT | Asia/Kathmandu | 1985-12-31 18:30:00 | 1986-01-01 00:15:00 | +05:45:00 | 0 | +0545 | 1986-01-01 00:15:00 +0545 +0545 |
      | ZTB-CHATHAM | Pacific/Chatham | 2040-06-01 00:00:00 | 2040-06-01 12:45:00 | +12:45:00 | 0 | +1245 | 2040-06-01 12:45:00 +1245 +1245 |
      | ZTB-ST-JOHNS | America/St_Johns | 2040-06-01 00:00:00 | 2040-05-31 21:30:00 | -02:30:00 | 1 | NDT | 2040-05-31 21:30:00 NDT -0230 |
      | ZTB-KIRITIMATI | Pacific/Kiritimati | 2040-12-31 12:00:00 | 2041-01-01 02:00:00 | +14:00:00 | 0 | +14 | 2041-01-01 02:00:00 +14 +1400 |
      | ZTB-DUBLIN-WINTER | Europe/Dublin | 2040-01-15 12:00:00 | 2040-01-15 12:00:00 | +00:00:00 | 1 | GMT | 2040-01-15 12:00:00 GMT +0000 |
      | ZTB-DUBLIN-SUMMER | Europe/Dublin | 2040-07-15 12:00:00 | 2040-07-15 13:00:00 | +01:00:00 | 0 | IST | 2040-07-15 13:00:00 IST +0100 |
      | ZTB-FAR-FUTURE | America/New_York | 9999-07-01 12:00:00 | 9999-07-01 08:00:00 | -04:00:00 | 1 | EDT | 9999-07-01 08:00:00 EDT -0400 |
      | ZTB-YEAR-CHANGE | Asia/Tokyo | 2040-12-31 20:00:00 | 2041-01-01 05:00:00 | +09:00:00 | 0 | JST | 2041-01-01 05:00:00 JST +0900 |

  Scenario Outline: A wall time with a period for <case>
    Given observation case "<case>" and named zone "<zone>"
    When I request the wall-clock period for "<wall>" with daylight selector <selector>
    Then the period offset is "<offset>"
    And its abbreviation is "<abbreviation>"
    And its daylight-saving flag is <dst>

    Examples:
      | case | zone | wall | selector | offset | abbreviation | dst |
      | ZTB-LMT-OVERLAP-DST0 | America/Chicago | 1883-11-18 12:00:00 | 0 | -05:50:36 | LMT | 0 |
      | ZTB-LMT-OVERLAP-DST1 | America/Chicago | 1883-11-18 12:00:00 | 1 | -06:00:00 | CST | 0 |
      | ZTB-CASABLANCA-GAP | Africa/Casablanca | 2040-06-17 02:30:00 | 0 | +00:00:00 | +00 | 0 |

  Scenario Outline: A skipped wall time for <case>
    Given observation case "<case>" and named zone "<zone>"
    When I request the wall-clock period for "<wall>" with daylight selector <selector>
    Then no period is returned

    Examples:
      | case | zone | wall | selector |
      | ZTB-APIA-DAY-NOON | Pacific/Apia | 2011-12-30 12:00:00 | 0 |
      | ZTB-KATHMANDU-GAP | Asia/Kathmandu | 1986-01-01 00:00:00 | 0 |
