@rendering @portable @legacy-profile
Feature: Render with the legacy functional profile

  Legacy functional profile: English, Etc/UTC, fixed clock 2040-02-28 10:20:30,
  month-first numeric dates.

  @observed-compatibility
  Scenario: RENDER-DM5-NATIVE-BASICS Ordered basic fields
    Given the legacy rendering profile
    And the date to render is "02/29/2040 16:05:09"
    Then rendering each pattern gives:
      | pattern | text |
      | "%Y" | "2040" |
      | "%y" | "40" |
      | "%m" | "02" |
      | "%f" | " 2" |
      | "%b" | "Feb" |
      | "%h" | "Feb" |
      | "%B" | "February" |
      | "%j" | "060" |
      | "%d" | "29" |
      | "%e" | "29" |
      | "%v" | " W" |
      | "%a" | "Wed" |
      | "%A" | "Wednesday" |
      | "%w" | "3" |
      | "%E" | "29th" |
      | "%H" | "16" |
      | "%k" | "16" |
      | "%i" | " 4" |
      | "%I" | "04" |
      | "%p" | "PM" |
      | "%M" | "05" |
      | "%S" | "09" |
      | "%Z" | "UTC" |
      | "%z" | "+0000" |
      | "%s" | "2214144309" |
      | "%o" | "2214144309" |
      | "%G" | "2040" |
      | "%W" | "09" |
      | "%L" | "2040" |
      | "%U" | "09" |
      | "%J" | "2040-W09-3" |

  @observed-compatibility
  Scenario: RENDER-DM5-NATIVE-COMPOSITES Ordered composite forms
    Given the legacy rendering profile
    And the date to render is "02/29/2040 16:05:09"
    Then rendering each pattern gives:
      | pattern | text |
      | "%c" | "Wed Feb 29 16:05:09 2040" |
      | "%C" | "Wed Feb 29 16:05:09 +0000 2040" |
      | "%u" | "Wed Feb 29 16:05:09 +0000 2040" |
      | "%g" | "Wed, 29 Feb 2040 16:05:09 +0000" |
      | "%D" | "02/29/40" |
      | "%x" | "02/29/40" |
      | "%l" | "Feb 29 16:05" |
      | "%r" | "04:05:09 PM" |
      | "%R" | "16:05" |
      | "%T" | "16:05:09" |
      | "%X" | "16:05:09" |
      | "%V" | "0229160540" |
      | "%Q" | "20400229" |
      | "%q" | "20400229160509" |
      | "%P" | "2040022916:05:09" |
      | "%O" | "2040-02-29T16:05:09" |
      | "%F" | "Wednesday, February 29, 2040" |
      | "%K" | "2040-060" |

  @observed-compatibility
  Scenario: RENDER-DM5-NATIVE-LITERALS Literal forms
    Given the legacy rendering profile
    And the date to render is "02/29/2040 16:05:09"
    Then rendering each pattern gives:
      | pattern | text |
      | "%n" | "\n" |
      | "%t" | "\t" |
      | "%%" | "%" |
      | "%+" | "+" |

  @observed-compatibility
  Scenario: RENDER-DM5-UNSUPPORTED-N-EXTENDED Fallback text for unsupported forms
    Given the legacy rendering profile
    And the date to render is "02/29/2040 16:05:09"
    Then rendering each pattern gives:
      | pattern | text |
      | "%N" | "N" |
      | "%<A=1>" | "<A=1>" |

  @observed-compatibility
  Scenario: RENDER-DM5-EDGE Unknown, unfinished and early-year forms
    Given the legacy rendering profile
    And the date to render is "01/05/0999 00:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%?" | "?" |
      | "end%" | "end" |
      | "%y" | "99" |
      | "%Y" | "0999" |
      | "%G" | "0999" |
      | "%W" | "01" |
      | "%U" | "01" |
      | "%L" | "0999" |
      | "%J" | "0999-W01-6" |
      | "%i" | "12" |
      | "%I" | "12" |
      | "%p" | "AM" |
      | "%k" | " 0" |
      | "%f" | " 1" |
      | "%e" | " 5" |
      | "%j" | "005" |

  @observed-compatibility
  Scenario: RENDER-DM5-YEAR-END Week fields in the last week of a year
    Given the legacy rendering profile
    And the date to render is "12/31/2040 12:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%G" | "2041" |
      | "%W" | "01" |
      | "%L" | "2041" |
      | "%U" | "01" |
      | "%J" | "2041-W01-1" |
      | "%j" | "366" |
      | "%p" | "PM" |
      | "%i" | "12" |

  @observed-compatibility
  Scenario: RENDER-DM5-YEAR-START Week fields in the first week of a year
    Given the legacy rendering profile
    And the date to render is "01/01/2039 23:59:59"
    Then rendering each pattern gives:
      | pattern | text |
      | "%G" | "2038" |
      | "%W" | "52" |
      | "%L" | "2038" |
      | "%U" | "52" |
      | "%J" | "2038-W52-6" |
      | "%j" | "001" |
      | "%i" | "11" |
      | "%I" | "11" |

  @observed-compatibility
  Scenario: RENDER-DM5-NON-US-SIX-MONTHS Order of numeric dates and distant dates
    Given the legacy rendering profile
    And the rendering setting "DateFormat" is "non-US"
    And the date to render is "02/03/2038 13:00:00"
    Then rendering each pattern gives:
      | pattern | text |
      | "%x" | "02/03/38" |
      | "%D" | "03/02/38" |
      | "%l" | "Mar  2  2038" |
      | "%i" | " 1" |
      | "%I" | "01" |

  Scenario: RENDER-DM6-BASICS The current functional profile renders like the object profile
    Given the current rendering profile
    And the date to render is "2040-02-29 16:05:09"
    Then rendering each pattern gives:
      | pattern | text |
      | "%Y" | "2040" |
      | "%m" | "02" |
      | "%d" | "29" |
      | "%J" | "2040-W09-3" |
      | "%l" | "Feb 29 16:05" |
      | "%N" | "+00:00:00" |
