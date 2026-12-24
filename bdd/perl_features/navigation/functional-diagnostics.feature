@perl-binding @excluded-from-portable-handoff @navigation
Feature: Native diagnostics of functional navigation

  @disputed
  Scenario Outline: Invalid requests can raise profile-specific native exceptions [<case>]
    When the <profile> profile looks for the <direction> occurrence of "<input text>" with <exact arguments>
    Then the call raises an exception beginning "<exact exception prefix>"

    Examples:
      | case | profile | direction | input text | exact arguments | exact exception prefix |
      | NAV-DM6-NEXT-BAD-TIME | current | next | 2040-11-23 18:15:00 Etc/UTC | [number 5, number 1, text "25:00"] | Can't use an undefined value as an ARRAY reference |
      | NAV-DM5-PREV-MISSING-PREDICATE | compatibility | previous | 2040-11-23 18:15:00 | [null, number 0] | ERROR: invalid arguments in Date_GetPrev. |

  Scenario: Compatibility loading warns about deprecation only
    When the dm5 profile looks for the previous occurrence of "2040-11-23 18:15:00" with [null, number 0]
    Then the only load warning begins "Date::Manip::DM5 is deprecated and will be removed from the Date::Manip package starting in version 7.00"

  @disputed
  Scenario Outline: Omitted inclusion mode acts as strict navigation and warns [<case>]
    When the <profile> profile looks for the <direction> occurrence of "<input text>" with <exact arguments>
    Then the navigation text is "2040-11-30 18:15:00"
    And the call emits <count> inclusion-mode warnings

    Examples:
      | case | profile | direction | input text | exact arguments | count |
      | NAV-DM6-NEXT-OMITTED-CURR | current | next | 2040-11-23 18:15:00 Etc/UTC | [number 5] | 2 |
      | NAV-DM5-NEXT-OMITTED-CURR | compatibility | next | 2040-11-23 18:15:00 | [number 5] | 1 |

  Scenario: Loading the compatibility profile emits its deprecation warning
    When the dm5 profile looks for the next occurrence of "2040-11-23 18:15:00" with [number 5, number 0]
    Then the only load warning begins "Date::Manip::DM5 is deprecated and will be removed from the Date::Manip package starting in version 7.00"
