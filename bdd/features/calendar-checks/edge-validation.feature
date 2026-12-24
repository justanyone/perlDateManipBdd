@calendar-validation @edge
Feature: Validation at boundaries
  The value 1 means valid and 0 means invalid.

  Scenario Outline: Century rule, epoch limits and negative fields [<case>]
    When the <profile> profile computes <function> of <arguments>
    Then the computed value is <value>

    Examples:
      | case | profile | function | arguments | value |
      | CENTURY-1900 | calendar-service | validate-date | [[1900, 2, 29, 0, 0, 0]] | 0 |
      | CENTURY-2000 | calendar-service | validate-date | [[2000, 2, 29, 0, 0, 0]] | 1 |
      | CENTURY-2100 | calendar-service | validate-date | [[2100, 2, 29, 0, 0, 0]] | 0 |
      | CENTURY-2400 | calendar-service | validate-date | [[2400, 2, 29, 0, 0, 0]] | 1 |
      | PRE-EPOCH | calendar-service | validate-date | [[1969, 12, 31, 23, 59, 59]] | 1 |
      | AFTER-2038 | calendar-service | validate-date | [[2038, 1, 19, 3, 14, 8]] | 1 |
      | NEGATIVE-YEAR | calendar-service | validate-date | [[-1, 1, 1, 0, 0, 0]] | 0 |
      | NEGATIVE-MONTH | calendar-service | validate-date | [[2040, -1, 1, 0, 0, 0]] | 0 |
      | NEGATIVE-DAY | calendar-service | validate-date | [[2040, 1, -1, 0, 0, 0]] | 0 |
      | DAY-32 | calendar-service | validate-date | [[2040, 1, 32, 0, 0, 0]] | 0 |
      | HOUR-100 | calendar-service | validate-date | [[2040, 1, 1, 100, 0, 0]] | 0 |

  Scenario Outline: Clock text widths and negative fields [<case>]
    When the <profile> profile computes <function> of <arguments>
    Then the computed value is <value>

    Examples:
      | case | profile | function | arguments | value |
      | ONE-AND-TWO-DIGITS | calendar-service | validate-time | [["9", "09", "9"]] | 1 |
      | THREE-DIGITS | calendar-service | validate-time | [["100", 0, 0]] | 0 |
      | NEGATIVE-MINUTE | calendar-service | validate-time | [[0, -1, 0]] | 0 |
      | NEGATIVE-SECOND | calendar-service | validate-time | [[0, 0, -1]] | 0 |
      | END-OF-DAY-NUMBERS | calendar-service | validate-time | [[24, 0, 0]] | 1 |

  @observed-compatibility @suspected-bug
  Scenario Outline: End of day written with two-digit zero text is rejected [<case>]
    When the <profile> profile computes <function> of <arguments>
    Then the computed value is <value>

    Examples:
      | case | profile | function | arguments | value |
      | END-OF-DAY-ZERO-TEXT | calendar-service | validate-time | [["24", "00", "00"]] | 0 |
