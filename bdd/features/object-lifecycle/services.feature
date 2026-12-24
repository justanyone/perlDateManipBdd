@object-lifecycle @portable @edge
Feature: Calendar and zone services behind typed values

  Scenario: A date provides its calendar and zone services
    Given I construct a date "d" from "2040-02-29 16:05:09"
    And "d" sets numeric date order to "US"
    When "d" provides its calendar service as "cal"
    And "d" provides its zone service as "zone"
    Then "cal" is a calendar service
    And "zone" is a zone service
    And the numeric date order of "cal" is "US"
    And the numeric date order of "zone" is "US"
    And "cal" offers calendar and zone services [0, 0]
    And "zone" offers calendar and zone services [1, 0]
    And "d" offers calendar and zone services [1, 1]
    And the library version reported by "cal" is "7.00"
    And the library version reported by "zone" is "7.00 [etc/utc]" with its zone
    And reading configuration names ["dateformat"] from "cal" gives ["US"]

  Scenario: A calendar service copied from another is independent
    Given I construct a new calendar service "cal" with numeric date order "US"
    When I construct a new calendar service "copy" on "cal"
    And "copy" sets numeric date order to "non-US"
    Then the numeric date order of "cal" is "US"
    And the numeric date order of "copy" is "non-US"
    When I construct a new calendar service "other" on "cal" with numeric date order "non-US"
    Then the numeric date order of "cal" is "US"
    And the numeric date order of "other" is "non-US"

  @observed-compatibility
  Scenario: A copied zone service keeps sharing its calendar settings
    Given I construct a new zone service "zone"
    When I construct a new zone service "copy" on "zone"
    And "copy" sets numeric date order to "non-US"
    Then "copy" is a zone service
    And the numeric date order of "copy" is "non-US"
    And the numeric date order of "zone" is "non-US"

  Scenario: A zone service constructed with new settings is independent
    Given I construct a new zone service "zone"
    When I construct a new zone service "other" on "zone" with numeric date order "non-US"
    Then the numeric date order of "other" is "non-US"
    And the numeric date order of "zone" is "US"

  Scenario Outline: A <kind> is constructed on a <service>
    Given I construct a date "d" from "2040-02-29 16:05:09"
    And "d" sets numeric date order to "US"
    When "d" provides its <service> as "s"
    And I construct a new <kind> "v" on "s"
    Then the numeric date order of "v" is "US"
    When I construct a new <kind> "w" on "s" with numeric date order "non-US"
    Then the numeric date order of "w" is "non-US"
    And the numeric date order of "d" is "US"

    Examples:
      | kind | service |
      | date | calendar service |
      | date | zone service |
      | duration | zone service |
      | recurrence | calendar service |
      | zone service | calendar service |

  Scenario: An independent child without new settings copies the current ones
    Given I construct a date "d" from "2040-02-29 16:05:09"
    And "d" sets numeric date order to "US"
    When "d" creates an independent child "c" without settings
    And "c" sets numeric date order to "non-US"
    Then the numeric date order of "d" is "US"
    And the numeric date order of "c" is "non-US"

  Scenario: A new service without a source starts its own calendar settings
    Given I construct a new calendar service "cal" with numeric date order "non-US"
    And I construct a new zone service "zone"
    Then "cal" is a calendar service
    And "zone" is a zone service
    And the numeric date order of "cal" is "non-US"
    And the numeric date order of "zone" is "US"
