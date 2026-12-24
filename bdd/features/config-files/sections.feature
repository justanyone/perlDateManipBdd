@portable @configuration-files @reference-observed
Feature: Sections and unusual lines in a configuration file

  Background:
    Given a configuration context with the fixed reference time 2040-02-28 10:20:30 UTC

  Scenario: Holiday and event sections are loaded
    Given the file "extra.cnf" holds the lines:
      """
      *Holidays
      01/02/2040 = Founders Day
      3/5 = Sample Fair
      2nd Monday in June 2040 = Meadow Day
      07/09/2040 =

      *Events
      2040-04-10 = Picnic
      2040-05-01 ; 2040-05-03 = Spring Fair
      2040-06-01-10:00:00 ; +0:0:0:0:2:0:0 = Talk
      """
    When I set "ConfigFile" to "extra.cnf"
    Then the setting is accepted
    And the holiday names on "2040-01-02" are ["Founders Day"]
    And the holiday names on "2040-03-05" are ["Sample Fair"]
    And the holiday names on "2040-06-11" are ["Meadow Day"]
    And "2040-01-02" is not a business day
    And "2040-07-09" is not a business day
    And the event names on "2040-04-10" are ["Picnic"]
    And the event names on "2040-05-02" are ["Spring Fair"]
    And the event names on "2040-06-01 11:00:00" are ["Talk"]

  Scenario: A file may fix the clock and include another file
    Given the file "clock.cnf" holds the lines:
      """
      ForceDate=2041-01-02-03:04:05,Etc/UTC
      ConfigFile=extra.cnf
      """
    And the file "extra.cnf" holds the lines:
      """
      *Holidays
      01/02/2040 = Founders Day
      """
    When I set "ConfigFile" to "clock.cnf"
    Then formatting "now" with "%Y-%m-%d %H:%M:%S" gives "2041-01-02 03:04:05"
    And the holiday names on "2040-01-02" are ["Founders Day"]

  Scenario: Only the first equals sign separates a holiday rule from its name
    Given the file "lead.cnf" holds the lines:
      """
      *conf
      FirstDay = 7
      *holidays
      2040/01/04 = A = B
      """
    When I set "ConfigFile" to "lead.cnf"
    Then setting "FirstDay" reads "7"
    And the holiday names on "2040-01-04" are ["A = B"]

  @observed-compatibility
  Scenario: Empty names and empty values are reported per line
    Given the file "odd.cnf" holds the lines:
      """
      DateFormat=non-US
      =x
      FirstDay=
      """
    When I set "ConfigFile" to "odd.cnf"
    Then the reported diagnostics are ["unknown-setting","invalid-setting"]
    And reading settings ["DateFormat","FirstDay"] gives ["non-US",1]

  Scenario Outline: A path that is not a readable file is reported
    When I set "ConfigFile" to "<path>"
    Then the setting is rejected as "missing-file"

    Examples:
      | path |
      | . |
      | nope/x.cnf |
