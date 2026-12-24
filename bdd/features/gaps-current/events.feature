@gaps-current @portable
Feature: Event listings from definitions

  Both forms of a definition are read: a day with no year and a day with a time.

  Scenario: GAP-EVT-001 every kind of definition over a quarter
    Given the definitions ["*Events", "2041-01-05 = Dated", "Jun 2041 = June", "Jan 20 = Yearly", "Jan 25;Jan 26 = Pair", "Jan 10 12:00;Jan 10 13:00 = Meeting", "Apr 2 09:00;+0:0:0:0:2:0:0 = Standup", "Apr 2 09:00;+0:0:0:0:2:0:0 = Briefing", "2041-07-01;2041-07-03 = Span", "0:1*0:15:0:0:0 = Payday", "0:1*0:22:0:0:0;+0:0:0:0:3:0:0 = Review"]
    And a date "a"
    When "a" does "parse" with ["2041-01-01"]
    And a date "b"
    When "b" does "parse" with ["2041-04-30 23:59:59"]
    Then "a" answers "events" with [{"value": "b"}] as [["2041-01-05 00:00:00", "2041-01-05 23:59:59", "Dated"], ["2041-01-10 12:00:00", "2041-01-10 13:00:00", "Meeting"], ["2041-01-15 00:00:00", "2041-01-15 00:59:59", "Payday"], ["2041-01-20 00:00:00", "2041-01-20 23:59:59", "Yearly"], ["2041-01-22 00:00:00", "2041-01-22 02:59:59", "Review"], ["2041-01-25 00:00:00", "2041-01-26 23:59:59", "Pair"], ["2041-02-15 00:00:00", "2041-02-15 00:59:59", "Payday"], ["2041-02-22 00:00:00", "2041-02-22 02:59:59", "Review"], ["2041-03-15 00:00:00", "2041-03-15 00:59:59", "Payday"], ["2041-03-22 00:00:00", "2041-03-22 02:59:59", "Review"], ["2041-04-02 09:00:00", "2041-04-02 10:59:59", "Briefing"], ["2041-04-02 09:00:00", "2041-04-02 10:59:59", "Standup"], ["2041-04-15 00:00:00", "2041-04-15 00:59:59", "Payday"], ["2041-04-22 00:00:00", "2041-04-22 02:59:59", "Review"]]

  Scenario: GAP-EVT-002 the same quarter as a list of starts and ends
    Given the definitions ["*Events", "2041-01-05 = Dated", "Jun 2041 = June", "Jan 20 = Yearly", "Jan 25;Jan 26 = Pair", "Jan 10 12:00;Jan 10 13:00 = Meeting", "Apr 2 09:00;+0:0:0:0:2:0:0 = Standup", "Apr 2 09:00;+0:0:0:0:2:0:0 = Briefing", "2041-07-01;2041-07-03 = Span", "0:1*0:15:0:0:0 = Payday", "0:1*0:22:0:0:0;+0:0:0:0:3:0:0 = Review"]
    And a date "a"
    When "a" does "parse" with ["2041-01-01"]
    And a date "b"
    When "b" does "parse" with ["2041-04-30 23:59:59"]
    Then "a" answers "events" with [{"value": "b"}, "dates"] as [["2041-01-01 00:00:00"], ["2041-01-05 00:00:00", "Dated"], ["2041-01-06 00:00:00"], ["2041-01-10 12:00:00", "Meeting"], ["2041-01-10 13:00:01"], ["2041-01-15 00:00:00", "Payday"], ["2041-01-15 01:00:00"], ["2041-01-20 00:00:00", "Yearly"], ["2041-01-21 00:00:00"], ["2041-01-22 00:00:00", "Review"], ["2041-01-22 03:00:00"], ["2041-01-25 00:00:00", "Pair"], ["2041-01-27 00:00:00"], ["2041-02-15 00:00:00", "Payday"], ["2041-02-15 01:00:00"], ["2041-02-22 00:00:00", "Review"], ["2041-02-22 03:00:00"], ["2041-03-15 00:00:00", "Payday"], ["2041-03-15 01:00:00"], ["2041-03-22 00:00:00", "Review"], ["2041-03-22 03:00:00"], ["2041-04-02 09:00:00", "Briefing", "Standup"], ["2041-04-02 11:00:00"], ["2041-04-15 00:00:00", "Payday"], ["2041-04-15 01:00:00"], ["2041-04-22 00:00:00", "Review"], ["2041-04-22 03:00:00"]]

  Scenario: GAP-EVT-003 a range given backwards
    Given the definitions ["*Events", "2041-01-05 = Dated", "Jun 2041 = June", "Jan 20 = Yearly", "Jan 25;Jan 26 = Pair", "Jan 10 12:00;Jan 10 13:00 = Meeting", "Apr 2 09:00;+0:0:0:0:2:0:0 = Standup", "Apr 2 09:00;+0:0:0:0:2:0:0 = Briefing", "2041-07-01;2041-07-03 = Span", "0:1*0:15:0:0:0 = Payday", "0:1*0:22:0:0:0;+0:0:0:0:3:0:0 = Review"]
    And a date "a"
    When "a" does "parse" with ["2041-04-30"]
    And a date "b"
    When "b" does "parse" with ["2041-01-01"]
    Then "a" answers "events" with [{"value": "b"}] as [["2041-01-05 00:00:00", "2041-01-05 23:59:59", "Dated"], ["2041-01-10 12:00:00", "2041-01-10 13:00:00", "Meeting"], ["2041-01-15 00:00:00", "2041-01-15 00:59:59", "Payday"], ["2041-01-20 00:00:00", "2041-01-20 23:59:59", "Yearly"], ["2041-01-22 00:00:00", "2041-01-22 02:59:59", "Review"], ["2041-01-25 00:00:00", "2041-01-26 23:59:59", "Pair"], ["2041-02-15 00:00:00", "2041-02-15 00:59:59", "Payday"], ["2041-02-22 00:00:00", "2041-02-22 02:59:59", "Review"], ["2041-03-15 00:00:00", "2041-03-15 00:59:59", "Payday"], ["2041-03-22 00:00:00", "2041-03-22 02:59:59", "Review"], ["2041-04-02 09:00:00", "2041-04-02 10:59:59", "Briefing"], ["2041-04-02 09:00:00", "2041-04-02 10:59:59", "Standup"], ["2041-04-15 00:00:00", "2041-04-15 00:59:59", "Payday"], ["2041-04-22 00:00:00", "2041-04-22 02:59:59", "Review"]]

  Scenario: GAP-EVT-004 the events of one day
    Given the definitions ["*Events", "2041-01-05 = Dated", "Jun 2041 = June", "Jan 20 = Yearly", "Jan 25;Jan 26 = Pair", "Jan 10 12:00;Jan 10 13:00 = Meeting", "Apr 2 09:00;+0:0:0:0:2:0:0 = Standup", "Apr 2 09:00;+0:0:0:0:2:0:0 = Briefing", "2041-07-01;2041-07-03 = Span", "0:1*0:15:0:0:0 = Payday", "0:1*0:22:0:0:0;+0:0:0:0:3:0:0 = Review"]
    And a date "a"
    When "a" does "parse" with ["2041-04-02 09:30"]
    Then "a" answers "events" with [0] as [["2041-04-02 09:00:00", "2041-04-02 10:59:59", "Briefing"], ["2041-04-02 09:00:00", "2041-04-02 10:59:59", "Standup"]]

  Scenario: GAP-EVT-005 the starts and ends of one day
    Given the definitions ["*Events", "2041-01-05 = Dated", "Jun 2041 = June", "Jan 20 = Yearly", "Jan 25;Jan 26 = Pair", "Jan 10 12:00;Jan 10 13:00 = Meeting", "Apr 2 09:00;+0:0:0:0:2:0:0 = Standup", "Apr 2 09:00;+0:0:0:0:2:0:0 = Briefing", "2041-07-01;2041-07-03 = Span", "0:1*0:15:0:0:0 = Payday", "0:1*0:22:0:0:0;+0:0:0:0:3:0:0 = Review"]
    And a date "a"
    When "a" does "parse" with ["2041-04-02 09:30"]
    Then "a" answers "events" with [0, "dates"] as [["2041-04-02 00:00:00"], ["2041-04-02 09:00:00", "Briefing", "Standup"], ["2041-04-02 11:00:00"]]

  Scenario: GAP-EVT-006 the events at one instant
    Given the definitions ["*Events", "2041-01-05 = Dated", "Jun 2041 = June", "Jan 20 = Yearly", "Jan 25;Jan 26 = Pair", "Jan 10 12:00;Jan 10 13:00 = Meeting", "Apr 2 09:00;+0:0:0:0:2:0:0 = Standup", "Apr 2 09:00;+0:0:0:0:2:0:0 = Briefing", "2041-07-01;2041-07-03 = Span", "0:1*0:15:0:0:0 = Payday", "0:1*0:22:0:0:0;+0:0:0:0:3:0:0 = Review"]
    And a date "a"
    When "a" does "parse" with ["2041-04-02 09:30"]
    Then "a" answers "events" as [["2041-04-02 09:00:00", "2041-04-02 10:59:59", "Briefing"], ["2041-04-02 09:00:00", "2041-04-02 10:59:59", "Standup"]]

  Scenario: GAP-EVT-007 the starts and ends at one instant
    Given the definitions ["*Events", "2041-01-05 = Dated", "Jun 2041 = June", "Jan 20 = Yearly", "Jan 25;Jan 26 = Pair", "Jan 10 12:00;Jan 10 13:00 = Meeting", "Apr 2 09:00;+0:0:0:0:2:0:0 = Standup", "Apr 2 09:00;+0:0:0:0:2:0:0 = Briefing", "2041-07-01;2041-07-03 = Span", "0:1*0:15:0:0:0 = Payday", "0:1*0:22:0:0:0;+0:0:0:0:3:0:0 = Review"]
    And a date "a"
    When "a" does "parse" with ["2041-04-02 09:30"]
    Then "a" answers "events" with ["dates"] as [["2041-04-02 09:30:00", "Briefing", "Standup"]]

  Scenario: GAP-EVT-008 asking twice for the same year
    Given the definitions ["*Events", "2041-01-05 = Dated", "Jun 2041 = June", "Jan 20 = Yearly", "Jan 25;Jan 26 = Pair", "Jan 10 12:00;Jan 10 13:00 = Meeting", "Apr 2 09:00;+0:0:0:0:2:0:0 = Standup", "Apr 2 09:00;+0:0:0:0:2:0:0 = Briefing", "2041-07-01;2041-07-03 = Span", "0:1*0:15:0:0:0 = Payday", "0:1*0:22:0:0:0;+0:0:0:0:3:0:0 = Review"]
    And a date "a"
    When "a" does "parse" with ["2041-01-20 10:00"]
    Then "a" answers "events" as [["2041-01-20 00:00:00", "2041-01-20 23:59:59", "Yearly"]]
    Then "a" answers "events" as [["2041-01-20 00:00:00", "2041-01-20 23:59:59", "Yearly"]]

  Scenario: GAP-EVT-009 a yearly day range in another year
    Given the definitions ["*Events", "2041-01-05 = Dated", "Jun 2041 = June", "Jan 20 = Yearly", "Jan 25;Jan 26 = Pair", "Jan 10 12:00;Jan 10 13:00 = Meeting", "Apr 2 09:00;+0:0:0:0:2:0:0 = Standup", "Apr 2 09:00;+0:0:0:0:2:0:0 = Briefing", "2041-07-01;2041-07-03 = Span", "0:1*0:15:0:0:0 = Payday", "0:1*0:22:0:0:0;+0:0:0:0:3:0:0 = Review"]
    And a date "a"
    When "a" does "parse" with ["2045-01-24"]
    And a date "b"
    When "b" does "parse" with ["2045-01-27"]
    Then "a" answers "events" with [{"value": "b"}] as [["2045-01-25 00:00:00", "2045-01-26 23:59:59", "Pair"]]

  Scenario: GAP-EVT-010 one timed definition with no year and no end
    Given the definitions ["*Events", "Feb 10 12:00 = Single"]
    And a date "a"
    When "a" does "parse" with ["2041-02-10 12:30"]
    Then "a" answers "events" as [["2041-02-10 12:00:00", "2041-02-10 12:59:59", "Single"]]

