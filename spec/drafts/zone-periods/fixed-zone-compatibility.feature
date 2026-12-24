@draft @timezone @periods @compatibility @disputed @reference-observed
Feature: Preserve the pinned fixed-zone sign observation for review
  Independent IANA zoneinfo interprets Etc/GMT+5 as UTC minus five hours.
  The pinned reference period records below instead contain UTC plus five hours.

  Background:
    Given timezone data "tzdata2026c" and rules "tzcode2026c"
    And the process zone is "Etc/UTC"

  Scenario Outline: Record the reference fixed-zone period for <case>
    When I make the generic request <request>
    Then the exact reference period summary is "<period>"

    Examples:
      | case | request | period |
      | ZP-ALL-FIXED | {"year":2040,"zone":"Etc/GMT+5"} | 0001-01-02 00:00:00 UTC through 9999-12-31 00:00:00 UTC, +05:00:00, GMT+5, dst 0 |
      | ZP-DATE-WALL-FIXED | {"date":[2040,6,1,12,0,0],"isdst":0,"wall_clock":true,"zone":"Etc/GMT+5"} | 0001-01-02 00:00:00 UTC through 9999-12-31 00:00:00 UTC, +05:00:00, GMT+5, dst 0 |
