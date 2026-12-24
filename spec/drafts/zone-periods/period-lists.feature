@draft @timezone @periods @portable @reference-observed
Feature: List timezone periods by UTC year
  Beginning-period queries return records whose UTC starts fall in the requested
  years. Intersecting-period queries also include the carry-in record.

  Background:
    Given the timezone-period profile "tzdata-2026c-2040" has:
      | setting | value |
      | timezone data | tzdata2026c |
      | timezone rules | tzcode2026c |
      | fixed reference clock | 2040-02-28 10:20:30 in Etc/UTC |
      | process time zone | Etc/UTC |
      | input language | English |
      | external configuration | ignored |

  Scenario Outline: List exact ordered periods for <case>
    When I make the generic period-list request <request>
    Then exactly <count> records are returned
    And their ordered summaries are exactly "<periods>"

    Examples:
      | case | request | count | periods |
      | ZP-PERIODS-UTC-SINGLE | {"end_year":2040,"start_year":2040,"zone":"UTC"} | 0 | no records |
      | ZP-PERIODS-FIXED-SINGLE | {"end_year":2040,"start_year":2040,"zone":"Etc/GMT+5"} | 0 | no records |
      | ZP-PERIODS-DST-SINGLE | {"end_year":2040,"start_year":2040,"zone":"America/Chicago"} | 2 | 2040-03-11 08:00:00 UTC through 2040-11-04 06:59:59 UTC, -05:00:00, CDT, dst 1; 2040-11-04 07:00:00 UTC through 2041-03-10 07:59:59 UTC, -06:00:00, CST, dst 0 |
      | ZP-PERIODS-DST-RANGE | {"end_year":2040,"start_year":2039,"zone":"America/Chicago"} | 4 | 2039-03-13 08:00:00 UTC through 2039-11-06 06:59:59 UTC, -05:00:00, CDT, dst 1; 2039-11-06 07:00:00 UTC through 2040-03-11 07:59:59 UTC, -06:00:00, CST, dst 0; 2040-03-11 08:00:00 UTC through 2040-11-04 06:59:59 UTC, -05:00:00, CDT, dst 1; 2040-11-04 07:00:00 UTC through 2041-03-10 07:59:59 UTC, -06:00:00, CST, dst 0 |
      | ZP-PERIODS-OMITTED-START | {"end_year":1883,"start_year_presence":"omitted","zone":"America/Chicago"} | 2 | 0001-01-02 00:00:00 UTC through 1883-11-18 17:59:59 UTC, -05:50:36, LMT, dst 0; 1883-11-18 18:00:00 UTC through 1918-03-31 07:59:59 UTC, -06:00:00, CST, dst 0 |
      | ZP-PERIODS-DECREASING | {"end_year":2040,"start_year":2041,"zone":"America/Chicago"} | 0 | no records |
      | ZP-PERIODS-FUTURE-DST | {"end_year":2100,"start_year":2100,"zone":"America/Chicago"} | 2 | 2100-03-14 08:00:00 UTC through 2100-11-07 06:59:59 UTC, -05:00:00, CDT, dst 1; 2100-11-07 07:00:00 UTC through 2101-03-13 07:59:59 UTC, -06:00:00, CST, dst 0 |
      | ZP-PERIODS-FUTURE-STABLE | {"end_year":2100,"start_year":2100,"zone":"Etc/GMT+5"} | 0 | no records |
      | ZP-PERIODS-INVALID-ZONE | {"end_year":2040,"start_year":2040,"zone":"Not/A_Zone"} | 0 | no records |
      | ZP-ALL-UTC-ALIAS | {"year":2040,"zone":"UTC"} | 1 | 0001-01-02 00:00:00 UTC through 9999-12-31 00:00:00 UTC, +00:00:00, UTC, dst 0 |
      | ZP-ALL-DST | {"year":2040,"zone":"America/Chicago"} | 3 | 2039-11-06 07:00:00 UTC through 2040-03-11 07:59:59 UTC, -06:00:00, CST, dst 0; 2040-03-11 08:00:00 UTC through 2040-11-04 06:59:59 UTC, -05:00:00, CDT, dst 1; 2040-11-04 07:00:00 UTC through 2041-03-10 07:59:59 UTC, -06:00:00, CST, dst 0 |
      | ZP-ALL-FUTURE-DST | {"year":2100,"zone":"America/Chicago"} | 3 | 2099-11-01 07:00:00 UTC through 2100-03-14 07:59:59 UTC, -06:00:00, CST, dst 0; 2100-03-14 08:00:00 UTC through 2100-11-07 06:59:59 UTC, -05:00:00, CDT, dst 1; 2100-11-07 07:00:00 UTC through 2101-03-13 07:59:59 UTC, -06:00:00, CST, dst 0 |
      | ZP-ALL-ENDPOINT-0001 | {"year":1,"zone":"America/Chicago"} | 1 | 0001-01-02 00:00:00 UTC through 1883-11-18 17:59:59 UTC, -05:50:36, LMT, dst 0 |
      | ZP-ALL-ENDPOINT-9999 | {"year":9999,"zone":"America/Chicago"} | 3 | 9998-11-01 07:00:00 UTC through 9999-03-14 07:59:59 UTC, -06:00:00, CST, dst 0; 9999-03-14 08:00:00 UTC through 9999-11-07 06:59:59 UTC, -05:00:00, CDT, dst 1; 9999-11-07 07:00:00 UTC through 10000-03-12 07:59:59 UTC, -06:00:00, CST, dst 0 |
      | ZP-ALL-INVALID-ZONE | {"year":2040,"zone":"Not/A_Zone"} | 0 | no records |
