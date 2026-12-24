@draft @timezone @periods @portable @reference-observed
Feature: Select the timezone period for an instant or wall time

  Background:
    Given timezone data "tzdata2026c" and rules "tzcode2026c"
    And the process zone is "Etc/UTC" with fixed reference clock "2040-02-28 10:20:30"
    And English input and external-configuration isolation are enabled

  Scenario Outline: Select the exact period for <case>
    When I make the generic period-for-date request <request>
    Then exactly <count> records are returned
    And the ordered period summary is exactly "<period>"

    Examples:
      | case | request | count | period |
      | ZP-DATE-ABSOLUTE-NORMAL | {"date":[2040,1,15,12,0,0],"isdst":0,"wall_clock":false,"zone":"America/Chicago"} | 1 | 2039-11-06 07:00:00 UTC through 2040-03-11 07:59:59 UTC, -06:00:00, CST, dst 0 |
      | ZP-DATE-WALL-NORMAL | {"date":[2040,1,15,12,0,0],"isdst":0,"wall_clock":true,"zone":"America/Chicago"} | 1 | 2039-11-06 07:00:00 UTC through 2040-03-11 07:59:59 UTC, -06:00:00, CST, dst 0 |
      | ZP-DATE-WALL-GAP | {"date":[2040,3,11,2,30,0],"isdst":0,"wall_clock":true,"zone":"America/Chicago"} | 0 | no records |
      | ZP-DATE-WALL-OVERLAP-STANDARD | {"date":[2040,11,4,1,30,0],"isdst":0,"wall_clock":true,"zone":"America/Chicago"} | 1 | 2040-11-04 07:00:00 UTC through 2041-03-10 07:59:59 UTC, -06:00:00, CST, dst 0 |
      | ZP-DATE-WALL-OVERLAP-DAYLIGHT | {"date":[2040,11,4,1,30,0],"isdst":1,"wall_clock":true,"zone":"America/Chicago"} | 1 | 2040-03-11 08:00:00 UTC through 2040-11-04 06:59:59 UTC, -05:00:00, CDT, dst 1 |
      | ZP-DATE-INVALID-ZONE | {"date":[2040,1,15,12,0,0],"isdst":0,"wall_clock":false,"zone":"Not/A_Zone"} | 0 | no records |
      | ZP-DATE-YEAR-NEGATIVE | {"date":[-1,1,1,0,0,0],"isdst":0,"wall_clock":false,"zone":"America/Chicago"} | 0 | no records |
      | ZP-DATE-YEAR-10000 | {"date":[10000,1,1,0,0,0],"isdst":0,"wall_clock":false,"zone":"America/Chicago"} | 0 | no records |
