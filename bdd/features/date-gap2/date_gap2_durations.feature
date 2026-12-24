@date-gap2 @portable
Feature: Duration fields after a failure and repeated formatting

  Scenario: DG2-DUR-001 setting one field of a duration that failed to read
    Given a duration "x"
    When "x" does "parse" with ["junk"]
    Then "x" answers "assign" with ["y", 1] as 1
    Then "x" answers "error" as "[parse] Invalid delta string"

  Scenario: DG2-DUR-002 formatting the same duration again and again
    Given a duration "x"
    When "x" does "parse" with ["1:2:3:4:5:6:7"]
    Then "x" answers "format" with ["%yv %Mv"] as ["1 2"]
    Then "x" answers "format" with ["%dv"] as ["4"]
    Then "x" answers "format" with ["%yv %dhs"] as ["1 0.212581018518519"]
