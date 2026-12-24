@portable @observed-reference @week-year-start @configuration-state
Feature: Week-year starts after configuration changes
  Every row is one reused calendar service and gives its complete ordered request sequence.
  Rejected configuration requests retain the preceding valid week settings.

  Background:
    Given the fixed calendar-service profile is
      | property | value |
      | calendar | proleptic Gregorian |
      | first weekday | Monday, numbered 1 where Monday=1 through Sunday=7 |
      | week-one rule | jan4, meaning week one contains January 4 |
      | language | English |
      | timezone | Etc/UTC |
      | reference clock | no clock input is used by this operation |

  Scenario Outline: Read starts across a configuration sequence
    When I execute the public request sequence <request sequence>
    Then the returned start-date trace is <start-date trace>
    And the configuration outcome trace is <configuration outcome trace>
    And the request uses profile <profile>

    Examples:
      | case | profile | request sequence | start-date trace | configuration outcome trace |
      | WYS-CONFIG-ABA | fixed-calendar-service | [{"request":"read configured week-year start","typed arguments":[{"kind":"integer","value":2021}]},{"request":"apply calendar settings","settings":[{"name":"Week1ofYear","value":"jan1"}]},{"request":"read configured week-year start","typed arguments":[{"kind":"integer","value":2021}]},{"request":"apply calendar settings","settings":[{"name":"Week1ofYear","value":"jan4"}]},{"request":"read configured week-year start","typed arguments":[{"kind":"integer","value":2021}]}] | [{"year":2021,"month":1,"day":4},{"year":2020,"month":12,"day":28},{"year":2021,"month":1,"day":4}] | ["accepted","accepted"] |
      | WYS-BAD-FIRSTDAY | fixed-calendar-service | [{"request":"read configured week-year start","typed arguments":[{"kind":"integer","value":2021}]},{"request":"apply calendar settings","settings":[{"name":"FirstDay","value":9}]},{"request":"read configured week-year start","typed arguments":[{"kind":"integer","value":2021}]}] | [{"year":2021,"month":1,"day":4},{"year":2021,"month":1,"day":4}] | ["rejected"] |
      | WYS-BAD-WEEKRULE | fixed-calendar-service | [{"request":"read configured week-year start","typed arguments":[{"kind":"integer","value":2021}]},{"request":"apply calendar settings","settings":[{"name":"Week1ofYear","value":"dow9"}]},{"request":"read configured week-year start","typed arguments":[{"kind":"integer","value":2021}]}] | [{"year":2021,"month":1,"day":4},{"year":2021,"month":1,"day":4}] | ["rejected"] |
