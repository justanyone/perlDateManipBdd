@portable @configuration @object-lifecycle @reference-observed
Feature: Configuration through each service and value kind

  Scenario Outline: Every receiver accepts an ordinary setting
    When I send these settings to a new <receiver>:
      | name | value |
      | DateFormat | non-US |
    Then the receiver reports diagnostics [] and reads ["dateformat"] as ["non-US"]

    Examples:
      | receiver |
      | calendar service |
      | zone service |
      | date value |
      | duration value |
      | recurrence value |

  Scenario Outline: The calendar service alone cannot fix the clock
    When I send these settings to a new calendar service:
      | name | value |
      | <name> | 2041-01-02-03:04:05 |
    Then the receiver reports diagnostics ["needs-zone-service"] and reads ["forcedate","setdate"] as [0,0]

    Examples:
      | name |
      | ForceDate |
      | SetDate |

  Scenario: The calendar service alone cannot select a zone
    When I send these settings to a new calendar service:
      | name | value |
      | TZ | Etc/UTC |
    Then the receiver reports diagnostics ["needs-zone-service"] and reads ["tz"] as [""]

  Scenario: The zone service reads configuration files
    Given the file "zone.cnf" holds the lines:
      """
      ForceDate=2041-01-02-03:04:05,Etc/UTC
      FirstDay=7
      *Holidays
      1/2/2041 = Founders Day
      *Notes
      a = b
      """
    When I send these settings to a new zone service:
      | name | value |
      | ConfigFile | zone.cnf |
    Then the receiver reports diagnostics ["unknown-section"] and reads ["forcedate","firstday"] as [1,"7"]

  Scenario Outline: Construction routes carry or isolate configuration
    When I construct a <route>
    Then it reads numeric date order "<order>" and its source still reads "US"
    And it has a calendar service <calendar> and a zone service <zones>
    And it reports library version "7.00"

    Examples:
      | route | order | calendar | zones |
      | calendar service from calendar service | US | 0 | 0 |
      | calendar service copied and changed | non-US | 0 | 0 |
      | calendar service copied unchanged | US | 0 | 0 |
      | zone service from nothing with settings | non-US | 1 | 0 |
      | zone service from calendar service | US | 1 | 0 |
      | zone service copied | US | 1 | 0 |
      | zone service copied and changed | non-US | 1 | 0 |
      | date value from calendar service | US | 1 | 1 |
      | date value from zone service | US | 1 | 1 |
      | date value from zone service and changed | non-US | 1 | 1 |
      | date value from a date value | US | 1 | 1 |
      | date value with settings | non-US | 1 | 1 |
      | date value with a new configuration | US | 1 | 1 |
      | duration value with settings | non-US | 1 | 1 |
      | recurrence value with settings | non-US | 1 | 1 |
      | duration value from a date value | US | 1 | 1 |
      | recurrence value from a date value | US | 1 | 1 |

  Scenario: The functional interface applies name=value arguments
    When the functional interface is initialised with ["ForceDate=2040-02-28-10:20:30,Etc/UTC","DateFormat = non-US"] and parses "04/05/2040"
    Then the functional result is "2040-05-04 00:00:00" with failure flag 0 and 0 warnings
    And the functional interface reports version "7.00"

  Scenario: The functional interface reports an argument without an equals sign
    When the functional interface is initialised with ["DateFormat"] and parses "04/05/2040"
    Then the functional result is "2040-04-05 00:00:00" with failure flag 0 and 1 warnings

  Scenario: A calendar service loads a configuration file with every section
    Given the file "base.cnf" holds the lines:
      """
      FirstDay=7
      *Holidays
      01/02/2040 =
      *Events
      2040-04-10 = Picnic
      """
    When I send these settings to a new calendar service:
      | name | value |
      | ConfigFile | base.cnf |
    Then the receiver reports diagnostics [] and reads ["firstday"] as ["7"]

  Scenario: A file without read permission is reported
    Given the file "locked.cnf" holds the lines:
      """
      FirstDay=7
      """
    And the file "locked.cnf" cannot be read
    When I send these settings to a new date value:
      | name | value |
      | ConfigFile | locked.cnf |
    Then the receiver reports diagnostics ["unreadable-file"] and reads ["firstday"] as [1]

  Scenario: Reading a name that is not a setting gives an empty value
    When I send these settings to a new date value:
      | name | value |
      | FirstDay | 2 |
    Then the receiver reports diagnostics [] and reads ["nosuchsetting"] as [""]

  Scenario Outline: The version can name the system zone
    When I construct a <route>
    Then it reports library version "7.00"
    And its version with the system zone is "<full>"

    Examples:
      | route | full |
      | calendar service copied unchanged | 7.00 |
      | zone service copied | 7.00 [etc/utc] |
      | date value from a date value | 7.00 [etc/utc] |

  Scenario: An argument the constructor does not understand is ignored
    When I construct a date value with a stray argument
    Then it reads numeric date order "US" and its source still reads "US"
    And it reports library version "7.00"
