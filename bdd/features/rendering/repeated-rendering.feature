@rendering @portable @edge
Feature: Render one value several times

  English ASCII text, local zone Etc/UTC unless stated, fixed clock 2040-02-28
  10:20:30, month-first numeric dates, omitted time midnight, weeks start on
  Monday and week one contains January 4. Patterns are rendered in row order.

  Scenario: Rendering again after a new parse uses the new date
    Given the object rendering profile
    When the value parses "2040-02-29 16:05:09"
    Then the value renders ["%Y", "%d"] as ["2040", "29"]
    When the value parses "2041-03-05 01:02:03"
    Then the value renders ["%Y", "%d"] as ["2041", "05"]

  @observed-compatibility @suspected-bug
  Scenario: A directive already rendered keeps its text after the mode changes
    Given the object rendering profile
    When the value parses "2040-01-01 00:05:09"
    Then the value renders ["%g", "%l"] as ["Sun, 01 Jan 2040 00:05:09 UTC", "Jan  1 00:05"]
    When the rendering setting "use_posix_printf" changes to "1"
    Then the value renders ["%g", "%l", "%P"] as ["39", "12", "am"]
