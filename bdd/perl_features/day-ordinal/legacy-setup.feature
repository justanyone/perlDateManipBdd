@perl-binding @excluded-from-portable-handoff
Feature: Legacy ordinal language setup failure

  @setup-failure @suspected-bug @source-binding @excluded-from-portable-handoff
  Scenario: The declared legacy Catalan profile fails before an ordinal request
    Given the stable setup case ID is "DO-DM5-CATALAN-DAYS"
    And the selected legacy language is Catalan
    When the exact legacy fixture is configured
    Then configuration raises an undefined-array-reference exception
    And no date.localized-day-ordinal request is made
