@calendar @year-day @edge
Feature: Ordinal conversion at boundaries
  Ordinals below one or above the year length are not rejected by every profile.

  Scenario Outline: Century, 400-year and supported-year boundaries [<case>]
    When the <profile> profile computes <function> of <arguments>
    Then the computed value is <value>

    Examples:
      | case | profile | function | arguments | value |
      | INV-CENTURY-SERVICE | calendar-service | date-of-ordinal | [1900, 60] | [1900, 3, 1] |
      | INV-400-SERVICE | calendar-service | date-of-ordinal | [2000, 60] | [2000, 2, 29] |
      | INV-FIRST-YEAR-SERVICE | calendar-service | date-of-ordinal | ["0001", 1] | [1, 1, 1] |
      | INV-LAST-YEAR-SERVICE | calendar-service | date-of-ordinal | [9999, 365] | [9999, 12, 31] |
      | INV-CENTURY-CURRENT | current functional | date-of-ordinal | [1900, 60] | [1900, 3, 1, 0, 0, 0] |
      | INV-400-CURRENT | current functional | date-of-ordinal | [2000, 60] | [2000, 2, 29, 0, 0, 0] |
      | INV-FIRST-YEAR-CURRENT | current functional | date-of-ordinal | ["0001", 1] | [1, 1, 1, 0, 0, 0] |
      | INV-LAST-YEAR-CURRENT | current functional | date-of-ordinal | [9999, 365] | [9999, 12, 31, 0, 0, 0] |
      | INV-CENTURY-LEGACY | legacy functional | date-of-ordinal | [1900, 60] | [1900, 3, 1, 0, 0, 0] |
      | INV-400-LEGACY | legacy functional | date-of-ordinal | [2000, 60] | [2000, 2, 29, 0, 0, 0] |
      | INV-FIRST-YEAR-LEGACY | legacy functional | date-of-ordinal | ["0001", 1] | [1, 1, 1, 0, 0, 0] |
      | INV-LAST-YEAR-LEGACY | legacy functional | date-of-ordinal | [9999, 365] | [9999, 12, 31, 0, 0, 0] |

  @observed-compatibility @disputed
  Scenario Outline: Out-of-range and fractional ordinals [<case>]
    When the <profile> profile computes <function> of <arguments>
    Then the computed value is <value>

    Examples:
      | case | profile | function | arguments | value |
      | OVERFLOW-SERVICE | calendar-service | date-of-ordinal | [2100, 366] | [2100, 13, 1] |
      | OVERFLOW-CURRENT | current functional | date-of-ordinal | [2100, 366] | [2100, 13, 1, 0, 0, 0] |
      | OVERFLOW-LEGACY | legacy functional | date-of-ordinal | [2100, 366] | [] |
      | HALF-SERVICE | calendar-service | date-of-ordinal | [2040, 0.5] | [2040, 1, 0, 12, 0, 0] |
      | HALF-CURRENT | current functional | date-of-ordinal | [2040, 0.5] | [2040, 1, 0, 12, 0, 0] |
      | HALF-LEGACY | legacy functional | date-of-ordinal | [2040, 0.5] | [] |
      | MINUS-HALF-SERVICE | calendar-service | date-of-ordinal | [2040, -0.5] | [2040, 1, 0, -12, 0, 0] |
      | MINUS-HALF-LEGACY | legacy functional | date-of-ordinal | [2040, -0.5] | [] |
      | NEARLY-367-SERVICE | calendar-service | date-of-ordinal | [2040, 366.999999] | [2040, 12, 31, 23, 59, "59.91"] |
