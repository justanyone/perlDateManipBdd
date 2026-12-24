@parse-cache @edges @observed-compatibility
Feature: Earlier converted values across other parsing routes

  Background:
    Given a fresh English ASCII context with US numeric-date order and default time midnight
    And the fixed reference date-time is "2040-02-28 10:20:30 Etc/UTC"
    And the configured local zone is "Etc/UTC"
    And the receiver was parsed as "2039-12-31 07:08:09 America/New_York"

  Scenario: Pattern parsing refreshes previously read converted values
    Given the fixed-local serialized value "2039-12-31 12:08:09 Etc/UTC" was read
    And the UTC serialized value "2039-12-31 12:08:09 Etc/UTC" was read
    When I parse "2040-02-29" with the pattern "%Y-%m-%d"
    Then the fixed-local and UTC serialized values are each "2040-02-29 00:00:00 Etc/UTC"

  Scenario: An empty complete parse discards earlier converted values
    Given the fixed-local serialized value "2039-12-31 12:08:09 Etc/UTC" was read
    When I request a complete parse of an empty text
    Then reading the fixed-local serialized value gives empty text with error "value/no-value"

  Scenario: An empty date-only parse keeps earlier converted values behind its error
    Given the fixed-local serialized value "2039-12-31 12:08:09 Etc/UTC" was read
    When I request a date-only parse of an empty text
    Then reading the fixed-local serialized value gives empty text with error "date-only/empty"
    When I clear the error
    Then the fixed-local serialized value is "2039-12-31 12:08:09 Etc/UTC"

  Scenario: Repeated date-only parsing never refreshes the converted value read first
    Given the fixed-local serialized value "2039-12-31 12:08:09 Etc/UTC" was read
    When I request date-only parsing of "2040-03-10"
    And I request date-only parsing of "2040-03-11"
    Then the parsed-zone serialized value is "2040-03-11 07:08:09 Etc/UTC"
    And the fixed-local serialized value remains "2039-12-31 12:08:09 Etc/UTC"
