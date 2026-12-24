@epoch @edge @observed-compatibility
Feature: Legacy conversion-zone, short-year and no-setup calls
  The conversion zone is the zone in which the supplied civil fields are read.

  Scenario Outline: Legacy functions under settings [<case>]
    When the <profile> profile computes <function> of <arguments> with settings <settings>
    Then the computed value is <value>

    Examples:
      | case | profile | function | arguments | settings | value |
      | CONVERSION-ZONE-IGNORE | legacy functional | epoch-seconds-utc | [1, 1, 1970, 0, 0, 0] | {"conversion_zone": "IGNORE"} | 0 |
      | CONVERSION-ZONE-MINUS0500 | legacy functional | epoch-seconds-utc | [1, 1, 1970, 0, 0, 0] | {"conversion_zone": "-0500"} | 18000 |
      | CONVERSION-ZONE-PLUS0130 | legacy functional | epoch-seconds-utc | [1, 1, 1970, 0, 0, 0] | {"conversion_zone": "+0130"} | -5400 |
      | CONVERSION-ZONE-EST | legacy functional | epoch-seconds-utc | [1, 1, 1970, 0, 0, 0] | {"conversion_zone": "EST"} | 18000 |
      | CONVERSION-ZONE-UTC | legacy functional | epoch-seconds-utc | [1, 1, 1970, 0, 0, 0] | {"conversion_zone": "UTC"} | 0 |
      | SHORT-YEAR-UTC-SECONDS | legacy functional | epoch-seconds-utc | [1, 1, "70", 0, 0, 0] | {} | 0 |
      | SHORT-YEAR-SECONDS | legacy functional | epoch-seconds | [1, 1, "70", 0, 0, 0] | {} | 0 |
      | SHORT-YEAR-DAY-NUMBER | legacy functional | days-since-epoch-origin | [1, 1, "70"] | {} | 719529 |
      | SHORT-YEAR-ORDINAL | legacy functional | date-of-ordinal | ["99", 1] | {} | [1999, 1, 1, 0, 0, 0] |
      | NO-SETUP-UTC-SECONDS | legacy functional | epoch-seconds-utc | [1, 1, 1970, 0, 0, 0] | {"without_setup": true} | 0 |
      | NO-SETUP-SUFFIX | legacy functional | ordinal-suffix | [2] | {"without_setup": true} | "2nd" |
      | NO-SETUP-ORDINAL | legacy functional | date-of-ordinal | [2040, 60] | {"without_setup": true} | [2040, 2, 29, 0, 0, 0] |
      | NO-SETUP-WEEKDAY | legacy functional | weekday | [1, 1, 2040] | {"without_setup": true} | 7 |
