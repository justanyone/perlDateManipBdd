@rendering @portable
Feature: Render native date presentation forms

  English ASCII text, local zone Etc/UTC unless stated, fixed clock 2040-02-28
  10:20:30, month-first numeric dates, omitted time midnight, weeks start on
  Monday and week one contains January 4. Patterns are rendered in row order.

  Scenario: RENDER-NATIVE-BASICS Ordered basic fields
    Given the object rendering profile
    And the date to render is "2040-02-29 16:05:09"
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
      | "%v" | "W" |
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
      | "%N" | "+00:00:00" |
      | "%s" | "2214144309" |
      | "%o" | "2214144309" |
      | "%G" | "2040" |
      | "%W" | "09" |
      | "%L" | "2040" |
      | "%U" | "09" |
      | "%J" | "2040-W09-3" |

  Scenario: RENDER-NATIVE-COMPOSITES Ordered composite forms
    Given the object rendering profile
    And the date to render is "2040-02-29 16:05:09"
    Then rendering each pattern gives:
      | pattern | text |
      | "%c" | "Wed Feb 29 16:05:09 2040" |
      | "%C" | "Wed Feb 29 16:05:09 UTC 2040" |
      | "%u" | "Wed Feb 29 16:05:09 UTC 2040" |
      | "%g" | "Wed, 29 Feb 2040 16:05:09 UTC" |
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

  Scenario: RENDER-NATIVE-LITERALS Literal forms
    Given the object rendering profile
    And the date to render is "2040-02-29 16:05:09"
    Then rendering each pattern gives:
      | pattern | text |
      | "%n" | "\n" |
      | "%t" | "\t" |
      | "%%" | "%" |
      | "%+" | "+" |

  Scenario: RENDER-UNKNOWN-AND-TRAILING-PERCENT Unknown and unfinished directive text
    Given the object rendering profile
    And the date to render is "2040-02-29 16:05:09"
    Then rendering each pattern gives:
      | pattern | text |
      | "before%?after" | "before?after" |
      | "end%" | "end" |
      | "%<nope>" | "%<nope>" |
