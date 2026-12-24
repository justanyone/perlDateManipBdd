@calendar-lengths @edge
Feature: Month lengths at century and year boundaries
  A year of fewer than four digits is written with leading zeros.

  Scenario Outline: February and the limit months [<case>]
    When the <profile> profile computes <function> of <arguments>
    Then the computed value is <value>

    Examples:
      | case | profile | function | arguments | value |
      | FEB-1900-SERVICE | calendar-service | days-in-month | [1900, 2] | 28 |
      | FEB-2000-SERVICE | calendar-service | days-in-month | [2000, 2] | 29 |
      | FEB-2100-SERVICE | calendar-service | days-in-month | [2100, 2] | 28 |
      | FEB-2400-SERVICE | calendar-service | days-in-month | [2400, 2] | 29 |
      | FEB-9999-SERVICE | calendar-service | days-in-month | [9999, 2] | 28 |
      | FEB-0004-SERVICE | calendar-service | days-in-month | ["0004", 2] | 29 |
      | DEC-9999-SERVICE | calendar-service | days-in-month | [9999, 12] | 31 |
      | JAN-0001-SERVICE | calendar-service | days-in-month | ["0001", 1] | 31 |
      | FEB-1900-CURRENT | current functional | days-in-month | [2, 1900] | 28 |
      | FEB-2000-CURRENT | current functional | days-in-month | [2, 2000] | 29 |
      | FEB-2100-CURRENT | current functional | days-in-month | [2, 2100] | 28 |
      | FEB-2400-CURRENT | current functional | days-in-month | [2, 2400] | 29 |
      | FEB-9999-CURRENT | current functional | days-in-month | [2, 9999] | 28 |
      | FEB-0004-CURRENT | current functional | days-in-month | [2, "0004"] | 29 |
      | DEC-9999-CURRENT | current functional | days-in-month | [12, 9999] | 31 |
      | JAN-0001-CURRENT | current functional | days-in-month | [1, "0001"] | 31 |
      | FEB-1900-LEGACY | legacy functional | days-in-month | [2, 1900] | 28 |
      | FEB-2000-LEGACY | legacy functional | days-in-month | [2, 2000] | 29 |
      | FEB-2100-LEGACY | legacy functional | days-in-month | [2, 2100] | 28 |
      | FEB-2400-LEGACY | legacy functional | days-in-month | [2, 2400] | 29 |
      | FEB-9999-LEGACY | legacy functional | days-in-month | [2, 9999] | 28 |
      | FEB-0004-LEGACY | legacy functional | days-in-month | [2, "0004"] | 29 |
      | DEC-9999-LEGACY | legacy functional | days-in-month | [12, 9999] | 31 |
      | JAN-0001-LEGACY | legacy functional | days-in-month | [1, "0001"] | 31 |
