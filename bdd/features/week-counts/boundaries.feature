@portable @calendar @week-numbering @reference-observed
Feature: Week numbers of dates at a year boundary
  A date that belongs to the next week-year is reported as week 53, and a date
  that belongs to the previous week-year as week 0.

  Scenario Outline: Dates at both ends of a year
    When I number the weeks of <dates> with weeks starting on day <first>
    Then the date value and the functional call both give <numbers>
    And a date value that holds no date gives no week number

    Examples:
      | dates | first | numbers |
      | ["2040-12-31","2040-06-15","2039-01-01"] | 1 | [53, 24, 0] |
      | ["2040-12-31","2040-06-15","2041-01-01"] | 7 | [53, 24, 1] |
