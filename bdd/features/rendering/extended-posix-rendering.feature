@rendering @portable
Feature: Render extended selectors and POSIX-mode forms

  English ASCII text, local zone Etc/UTC unless stated, fixed clock 2040-02-28
  10:20:30, month-first numeric dates, omitted time midnight, weeks start on
  Monday and week one contains January 4. Patterns are rendered in row order.

  Scenario: RENDER-EXTENDED-ENDPOINTS Extended selector endpoints
    Given the object rendering profile
    And the date to render is "2040-02-29 16:05:09"
    Then rendering each pattern gives:
      | pattern | text |
      | "%<A=1>" | "Monday" |
      | "%<A=7>" | "Sunday" |
      | "%<a=1>" | "Mon" |
      | "%<a=7>" | "Sun" |
      | "%<v=1>" | "M" |
      | "%<v=7>" | "S" |
      | "%<B=1>" | "January" |
      | "%<B=12>" | "December" |
      | "%<b=01>" | "Jan" |
      | "%<b=12>" | "Dec" |
      | "%<p=1>" | "AM" |
      | "%<p=2>" | "PM" |
      | "%<E=1>" | "1st" |
      | "%<E=53>" | "53rd" |

  Scenario: RENDER-EXTENDED-OUTSIDE-DOMAIN Out-of-domain selectors stay as written
    Given the object rendering profile
    And the date to render is "2040-02-29 16:05:09"
    Then rendering each pattern gives:
      | pattern | text |
      | "%<A=0>" | "%<A=0>" |
      | "%<A=8>" | "%<A=8>" |
      | "%<B=00>" | "%<B=00>" |
      | "%<B=13>" | "%<B=13>" |
      | "%<E=54>" | "%<E=54>" |

  Scenario: RENDER-POSIX-DEFAULT Reinterpreted forms without POSIX mode
    Given the object rendering profile
    And the date to render is "2040-01-01 00:05:09"
    Then rendering each pattern gives:
      | pattern | text |
      | "%C" | "Sun Jan  1 00:05:09 UTC 2040" |
      | "%F" | "Sunday, January  1, 2040" |
      | "%l" | "Jan  1 00:05" |
      | "%P" | "2040010100:05:09" |
      | "%u" | "Sun Jan  1 00:05:09 UTC 2040" |
      | "%G" | "2039" |
      | "%g" | "Sun, 01 Jan 2040 00:05:09 UTC" |
      | "%W" | "52" |
      | "%V" | "0101000540" |
      | "%L" | "2040" |
      | "%U" | "01" |
      | "%J" | "2039-W52-7" |

  Scenario: RENDER-POSIX-OVERRIDES Reinterpreted forms with POSIX mode
    Given the object rendering profile
    And the rendering setting "use_posix_printf" is "1"
    And the date to render is "2040-01-01 00:05:09"
    Then rendering each pattern gives:
      | pattern | text |
      | "%C" | "20" |
      | "%F" | "2040-01-01" |
      | "%l" | "12" |
      | "%P" | "am" |
      | "%u" | "7" |
      | "%G" | "2039" |
      | "%g" | "39" |
      | "%W" | "52" |
      | "%V" | "52" |
      | "%L" | "2040" |
      | "%U" | "01" |
      | "%J" | "2039-W52-7" |

  Scenario: RENDER-POSIX-UNSUPPORTED-DEFAULT Other forms without POSIX mode
    Given the object rendering profile
    And the date to render is "2040-01-01 00:05:09"
    Then rendering each pattern gives:
      | pattern | text |
      | "%c" | "Sun Jan  1 00:05:09 2040" |
      | "%x" | "01/01/40" |
      | "%X" | "00:05:09" |
      | "%E" | "1st" |
      | "%O" | "2040-01-01T00:05:09" |
      | "%+" | "+" |

  Scenario: RENDER-POSIX-UNSUPPORTED-POSIX Other forms with POSIX mode
    Given the object rendering profile
    And the rendering setting "use_posix_printf" is "1"
    And the date to render is "2040-01-01 00:05:09"
    Then rendering each pattern gives:
      | pattern | text |
      | "%c" | "Sun Jan  1 00:05:09 2040" |
      | "%x" | "01/01/40" |
      | "%X" | "00:05:09" |
      | "%E" | "1st" |
      | "%O" | "2040-01-01T00:05:09" |
      | "%+" | "+" |

  Scenario: RENDER-ZONE-OFFSET Offset and epoch fields in a named zone
    Given the object rendering profile
    And the local zone is "America/New_York"
    And the date to render is "2040-06-01 12:00:00 America/New_York"
    Then rendering each pattern gives:
      | pattern | text |
      | "%Z" | "EDT" |
      | "%z" | "-0400" |
      | "%N" | "-04:00:00" |
      | "%s" | "2222179200" |
      | "%o" | "2222161200" |
