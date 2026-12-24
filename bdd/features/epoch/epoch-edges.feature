@epoch @edge
Feature: Epoch seconds at boundaries
  Seconds are signed and count from 1970-01-01 00:00:00 UTC.

  Scenario Outline: Civil fields far from the epoch [<case>]
    When the <profile> profile computes <function> of <arguments>
    Then the computed value is <value>

    Examples:
      | case | profile | function | arguments | value |
      | FIRST-SERVICE | calendar-service | epoch-seconds | [["0001", 1, 1, 0, 0, 0]] | -62135596800 |
      | 1900-SERVICE | calendar-service | epoch-seconds | [[1900, 3, 1, 0, 0, 0]] | -2203891200 |
      | INT32-MIN-SERVICE | calendar-service | epoch-seconds | [[1901, 12, 13, 20, 45, 52]] | -2147483648 |
      | DAY-BEFORE-SERVICE | calendar-service | epoch-seconds | [[1969, 12, 31, 0, 0, 0]] | -86400 |
      | INT32-MAX-SERVICE | calendar-service | epoch-seconds | [[2038, 1, 19, 3, 14, 7]] | 2147483647 |
      | 2100-SERVICE | calendar-service | epoch-seconds | [[2100, 3, 1, 0, 0, 0]] | 4107542400 |
      | LAST-SERVICE | calendar-service | epoch-seconds | [[9999, 12, 31, 23, 59, 59]] | 253402300799 |
      | END-OF-DAY-SERVICE | calendar-service | epoch-seconds | [[2040, 2, 29, 24, 0, 0]] | 2214172800 |
      | FIRST-CURRENT | current functional | epoch-seconds | [1, 1, "0001", 0, 0, 0] | -62135596800 |
      | 1900-CURRENT | current functional | epoch-seconds | [3, 1, 1900, 0, 0, 0] | -2203891200 |
      | INT32-MIN-CURRENT | current functional | epoch-seconds | [12, 13, 1901, 20, 45, 52] | -2147483648 |
      | DAY-BEFORE-CURRENT | current functional | epoch-seconds | [12, 31, 1969, 0, 0, 0] | -86400 |
      | INT32-MAX-CURRENT | current functional | epoch-seconds | [1, 19, 2038, 3, 14, 7] | 2147483647 |
      | 2100-CURRENT | current functional | epoch-seconds | [3, 1, 2100, 0, 0, 0] | 4107542400 |
      | LAST-CURRENT | current functional | epoch-seconds | [12, 31, 9999, 23, 59, 59] | 253402300799 |
      | END-OF-DAY-CURRENT | current functional | epoch-seconds | [2, 29, 2040, 24, 0, 0] | 2214172800 |
      | FIRST-LEGACY | legacy functional | epoch-seconds | [1, 1, "0001", 0, 0, 0] | -62135596800 |
      | 1900-LEGACY | legacy functional | epoch-seconds | [3, 1, 1900, 0, 0, 0] | -2203891200 |
      | INT32-MIN-LEGACY | legacy functional | epoch-seconds | [12, 13, 1901, 20, 45, 52] | -2147483648 |
      | DAY-BEFORE-LEGACY | legacy functional | epoch-seconds | [12, 31, 1969, 0, 0, 0] | -86400 |
      | INT32-MAX-LEGACY | legacy functional | epoch-seconds | [1, 19, 2038, 3, 14, 7] | 2147483647 |
      | 2100-LEGACY | legacy functional | epoch-seconds | [3, 1, 2100, 0, 0, 0] | 4107542400 |
      | LAST-LEGACY | legacy functional | epoch-seconds | [12, 31, 9999, 23, 59, 59] | 253402300799 |
      | END-OF-DAY-LEGACY | legacy functional | epoch-seconds | [2, 29, 2040, 24, 0, 0] | 2214172800 |

  Scenario Outline: Recover civil fields far from the epoch [<case>]
    When the <profile> profile computes <function> of <arguments>
    Then the computed value is <value>

    Examples:
      | case | profile | function | arguments | value |
      | FIRST | calendar-service | epoch-seconds | [-62135596800] | [1, 1, 1, 0, 0, 0] |
      | 1900 | calendar-service | epoch-seconds | [-2208988800] | [1900, 1, 1, 0, 0, 0] |
      | BELOW-INT32 | calendar-service | epoch-seconds | [-2147483649] | [1901, 12, 13, 20, 45, 51] |
      | MINUS-ONE-DAY-AND-ONE | calendar-service | epoch-seconds | [-86401] | [1969, 12, 30, 23, 59, 59] |
      | MINUS-ONE-DAY | calendar-service | epoch-seconds | [-86400] | [1969, 12, 31, 0, 0, 0] |
      | INT32-MAX | calendar-service | epoch-seconds | [2147483647] | [2038, 1, 19, 3, 14, 7] |
      | 2100 | calendar-service | epoch-seconds | [4107542400] | [2100, 3, 1, 0, 0, 0] |
      | LAST | calendar-service | epoch-seconds | [253402300799] | [9999, 12, 31, 23, 59, 59] |

  @observed-compatibility @disputed
  Scenario Outline: Seconds outside the supported years and fractional seconds [<case>]
    When the <profile> profile computes <function> of <arguments>
    Then the computed value is <value>

    Examples:
      | case | profile | function | arguments | value |
      | AFTER-LAST-YEAR | calendar-service | epoch-seconds | [253402300800] | [10000, 1, 1, 0, 0, 0] |
      | BEFORE-FIRST-YEAR | calendar-service | epoch-seconds | [-62135596801] | [1, 1, 1, 0, 0, -1] |
      | FRACTION | calendar-service | epoch-seconds | [1.5] | [1970, 1, 1, 0, 0, 1.5] |
      | NEGATIVE-FRACTION | calendar-service | epoch-seconds | [-1.5] | [1969, 12, 31, 23, 59, 58.5] |

  Scenario: A date that was never set has no epoch seconds
    When I request epoch seconds from a date that was never set
    Then no epoch value is returned

  @observed-compatibility
  Scenario: Replacing an instant with one after year 9999 fails and keeps the value
    Given a stored date-time "2040-04-13 12:34:56" in "Etc/UTC"
    When I replace its instant with epoch seconds 253402300800
    Then replacement reports failure status 1 with an empty error
    And the stored date-time is "2040-04-13 12:34:56" in "Etc/UTC"
