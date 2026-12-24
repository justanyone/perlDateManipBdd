@zones-business @perl-binding @excluded-from-portable-handoff
Feature: Native error text of the working-date check

  Scenario: Keep the parse error text on an invalid date value
    When Perl checks the invalid text "not a date" as a working date
    Then parsing returns status 1 and the check returns an undefined value
    And the stored error text is "[parse] Invalid date string"
