@perl-binding @excluded-from-portable-handoff @pattern-parsing @reference-dm700
Feature: Perl list-context named captures from explicit-pattern parsing
  These cases use Date-Manip 7.00 as the reference and the explicit-pattern syntax
  identified as DATE.PATTERN.DIRECTIVES. A pattern is a regular expression in which
  percent directives recognize date or time fields. In the tables, {TAB} denotes
  one tab character and {LF} denotes one line-feed character.

  Background:
    Given the explicit-pattern profile uses English names and ASCII text
    And its local zone is "Etc/UTC"
    And its numeric date order is "US month/day/year"
    And its fixed current date-time is "2040-02-28 10:20:30 Etc/UTC"
    And omitted clock fields default to midnight
    And weeks start on Monday and the week containing January 4 is week one

  @PTN-53 @PTN-54 @captures @reference-binding
  Scenario Outline: Return the complete reference named-capture record for <case>
    When I parse text "id=2040-02-29" in list-result form with explicit pattern "<pattern>"
    Then the object request succeeds with local date-time "2040-02-29 00:00:00 UTC"
    And the complete named-capture record is <captures>
    And the functional request returns local date-time "2040-02-29 00:00:00 UTC"

    Examples:
      | case   | pattern                    | captures                                      |
      | PTN-53 | (?<Label>id=)%Y-%m-%d      | {Label: "id=", d: "29", m: "02", y: "2040"} |
      | PTN-54 | (id=)%Y-%m-%d              | {d: "29", m: "02", y: "2040"}               |

