@date-gap2 @portable
Feature: Date readings, settings and events at the edges

  Scenario: DG2-PAR-001 reading EST
    Given a date "d"
    Then "d" answers "parse" with ["EST"] as 1
    Then "d" answers "value" as null
    Then "d" answers "error" as "[value] Object does not contain a date"

  Scenario: DG2-PAR-002 reading (EST)
    Given a date "d"
    Then "d" answers "parse" with ["(EST)"] as 1
    Then "d" answers "value" as null
    Then "d" answers "error" as "[value] Object does not contain a date"

  Scenario: DG2-PAR-003 reading Jan 5 2041 12:00 +0900 EST
    Given a date "d"
    Then "d" answers "parse" with ["Jan 5 2041 12:00 +0900 EST"] as 1
    Then "d" answers "value" as null
    Then "d" answers "error" as "[parse] Invalid date in timezone"

  Scenario: DG2-PAR-004 reading 2041-01-01 -0400 EST
    Given a date "d"
    Then "d" answers "parse" with ["2041-01-01 -0400 EST"] as 0
    Then "d" answers "value" as "2041-01-01 10:04:00"
    Then "d" answers "error" as ""

  Scenario: DG2-PAR-005 reading in 20000 years
    Given a date "d"
    Then "d" answers "parse" with ["in 20000 years"] as 1
    Then "d" answers "value" as null
    Then "d" answers "error" as "[value] Object does not contain a date"

  Scenario: DG2-PAR-006 reading in one week
    Given a date "d"
    Then "d" answers "parse" with ["in one week"] as 0
    Then "d" answers "value" as "2040-03-06 10:20:30"
    Then "d" answers "error" as ""

  @suspected-bug
  Scenario: DG2-PAR-007 reading 1-W02-3
    Given a date "d"
    Then "d" answers "parse" with ["1-W02-3"] as 0
    Then "d" answers "value" as "2040-01-11 00:00:00"
    Then "d" answers "error" as ""

  @suspected-bug
  Scenario: DG2-PAR-008 reading 4W023
    Given a date "d"
    Then "d" answers "parse" with ["4W023"] as 0
    Then "d" answers "value" as "2040-01-11 00:00:00"
    Then "d" answers "error" as ""

  Scenario: DG2-PAR-009 reading Jan 5 2041 at 24:00:00
    Given a date "d"
    Then "d" answers "parse" with ["Jan 5 2041 at 24:00:00"] as 0
    Then "d" answers "value" as "2041-01-06 00:00:00"
    Then "d" answers "error" as ""

  Scenario: DG2-PAR-010 reading epoch 2256000000 MET
    Given a date "d"
    Then "d" answers "parse" with ["epoch 2256000000 MET"] as 0
    Then "d" answers "value" as "2041-06-28 04:40:00"
    Then "d" answers "error" as ""

  Scenario: DG2-PAR-011 reading epoch 2256000000 WET
    Given a date "d"
    Then "d" answers "parse" with ["epoch 2256000000 WET"] as 1
    Then "d" answers "value" as null
    Then "d" answers "error" as "[parse] Invalid date in timezone"

  Scenario: DG2-PAR-012 reading epoch 2256000000 CET
    Given a date "d"
    Then "d" answers "parse" with ["epoch 2256000000 CET"] as 0
    Then "d" answers "value" as "2041-06-28 03:40:00"
    Then "d" answers "error" as ""

  Scenario: DG2-PAR-013 reading epoch 100 EST
    Given a date "d"
    Then "d" answers "parse" with ["epoch 100 EST"] as 0
    Then "d" answers "value" as "1969-12-31 19:01:40"
    Then "d" answers "error" as ""

  Scenario: DG2-PAR-014 reading Monday next Tuesday
    Given a date "d"
    Then "d" answers "parse" with ["Monday next Tuesday"] as 1
    Then "d" answers "value" as null
    Then "d" answers "error" as "[value] Object does not contain a date"

  Scenario: DG2-PAR-015 reading Jan 5 2041 12:00 +0900 MET
    Given a date "d"
    Then "d" answers "parse" with ["Jan 5 2041 12:00 +0900 MET"] as 1
    Then "d" answers "value" as null
    Then "d" answers "error" as "[value] Object does not contain a date"

  Scenario: DG2-NOW-001 reading now MET in summer
    Given a date "d"
    When "d" does "configure" with ["forcedate", "2040-07-01-10:00:00,Etc/UTC"]
    Then "d" answers "parse" with ["now MET"] as 0
    Then "d" answers "value" as "2040-07-01 12:00:00"
    Then "d" answers "error" as ""

  Scenario: DG2-NOW-002 reading today MET in summer
    Given a date "d"
    When "d" does "configure" with ["forcedate", "2040-07-01-10:00:00,Etc/UTC"]
    Then "d" answers "parse" with ["today MET"] as 0
    Then "d" answers "value" as "2040-07-01 00:00:00"
    Then "d" answers "error" as ""

  Scenario: DG2-NOW-003 reading tomorrow WET in summer
    Given a date "d"
    When "d" does "configure" with ["forcedate", "2040-07-01-10:00:00,Etc/UTC"]
    Then "d" answers "parse" with ["tomorrow WET"] as 0
    Then "d" answers "value" as "2040-07-02 00:00:00"
    Then "d" answers "error" as ""

  Scenario: DG2-NOW-004 reading now CET in summer
    Given a date "d"
    When "d" does "configure" with ["forcedate", "2040-07-01-10:00:00,Etc/UTC"]
    Then "d" answers "parse" with ["now CET"] as 0
    Then "d" answers "value" as "2040-07-01 11:00:00"
    Then "d" answers "error" as ""

  Scenario: DG2-TIM-001 time of day 240000
    Given a date "d"
    Then "d" answers "parse-time" with ["240000"] as 0
    Then "d" answers "value" as "2040-02-28 00:00:00"
    Then "d" answers "error" as ""

  Scenario: DG2-TIM-002 time of day 24:00:00
    Given a date "d"
    Then "d" answers "parse-time" with ["24:00:00"] as 0
    Then "d" answers "value" as "2040-02-28 00:00:00"
    Then "d" answers "error" as ""

  Scenario: DG2-TIM-003 time of day 24:00
    Given a date "d"
    Then "d" answers "parse-time" with ["24:00"] as 0
    Then "d" answers "value" as "2040-02-28 00:00:00"
    Then "d" answers "error" as ""

  Scenario: DG2-DAT-001 a century alone
    Given a date "d"
    Then "d" answers "parse-date" with ["12"] as 0
    Then "d" answers "value" as "1200-01-01 00:00:00"
    Then "d" answers "error" as ""

  Scenario: DG2-DAT-002 a weekday name when the week starts on Sunday
    Given a date "d"
    When "d" does "configure" with ["firstday", 7]
    Then "d" answers "parse-date" with ["Monday"] as 0
    Then "d" answers "value" as "2040-02-27 00:00:00"
    Then "d" answers "error" as ""

  @suspected-bug
  Scenario: DG2-FMT-001 pattern %s %Z on 1000 America/New_York
    Given a date "d"
    Then "d" answers "parse-format" with ["%s %Z", "1000 America/New_York"] as "Invalid zone"
    Then "d" answers "value" as null
    Then "d" answers "error" as "[value] Object does not contain a date"

  Scenario: DG2-FMT-002 pattern %s %z on 1000 +0137
    Given a date "d"
    Then "d" answers "parse-format" with ["%s %z", "1000 +0137"] as "Invalid zone"
    Then "d" answers "value" as null
    Then "d" answers "error" as "[value] Object does not contain a date"

  Scenario: DG2-FMT-003 pattern %s %Z on 1000 EST
    Given a date "d"
    Then "d" answers "parse-format" with ["%s %Z", "1000 EST"] as "Invalid zone"
    Then "d" answers "value" as null
    Then "d" answers "error" as "[value] Object does not contain a date"

  Scenario: DG2-FMT-004 pattern %o %Z on 1000 EST
    Given a date "d"
    Then "d" answers "parse-format" with ["%o %Z", "1000 EST"] as 0
    Then "d" answers "value" as "1970-01-01 00:16:40"
    Then "d" answers "error" as ""

  Scenario: DG2-FMT-005 pattern %G %W %W on 2041 01 01
    Given a date "d"
    Then "d" answers "parse-format" with ["%G %W %W", "2041 01 01"] as "Month specified multiple times"
    Then "d" answers "value" as null
    Then "d" answers "error" as "[value] Object does not contain a date"

  Scenario: DG2-FMT-006 pattern %L %U %U on 2041 01 01
    Given a date "d"
    Then "d" answers "parse-format" with ["%L %U %U", "2041 01 01"] as "Month specified multiple times"
    Then "d" answers "value" as null
    Then "d" answers "error" as "[value] Object does not contain a date"

  Scenario: DG2-FMT-007 pattern %s %Z on 1000 Japan
    Given a date "d"
    Then "d" answers "parse-format" with ["%s %Z", "1000 Japan"] as 0
    Then "d" answers "value" as "1970-01-01 09:16:40"
    Then "d" answers "error" as ""

  Scenario: DG2-FMT-008 pattern %s %Z on 1000 Jamaica
    Given a date "d"
    Then "d" answers "parse-format" with ["%s %Z", "1000 Jamaica"] as 0
    Then "d" answers "value" as "1969-12-31 19:16:40"
    Then "d" answers "error" as ""

  Scenario: DG2-FMT-009 pattern %Y%m%d %H:%M %Z on 20410101 12:00 America/New_York
    Given a date "d"
    Then "d" answers "parse-format" with ["%Y%m%d %H:%M %Z", "20410101 12:00 America/New_York"] as 0
    Then "d" answers "value" as "2041-01-01 12:00:00"
    Then "d" answers "error" as ""

  Scenario: DG2-FMT-010 pattern %Y%m%d %H:%M %Z on 20410101 12:00 Japan
    Given a date "d"
    Then "d" answers "parse-format" with ["%Y%m%d %H:%M %Z", "20410101 12:00 Japan"] as 0
    Then "d" answers "value" as "2041-01-01 12:00:00"
    Then "d" answers "error" as ""

  Scenario: DG2-VAL-001 universal time of a date already in Etc/GMT
    Given a date "d"
    When "d" does "configure" with ["setdate", "zone,Etc/GMT"]
    When "d" does "parse" with ["Jan 5 2041 12:00"]
    Then "d" answers "value" with ["gmt"] as "2041-01-05 12:00:00"
    Then "d" answers "error" as ""

  Scenario: DG2-VAL-002 universal and local time of an Etc/GMT date
    Given a date "d"
    When "d" does "parse" with ["Jan 5 2041 12:00 Etc/GMT"]
    Then "d" answers "value" with ["gmt"] as "2041-01-05 12:00:00"
    Then "d" answers "value" with ["local"] as "2041-01-05 12:00:00"

  Scenario: DG2-SET-001 replacing the date of a date read without a time
    Given a date "d"
    When "d" does "parse" with ["Jan 5 2041"]
    Then "d" answers "replace" with ["date", [2041, 2, 3, 4, 5, 6]] as 0
    Then "d" answers "value" as "2041-02-03 04:05:06"

  Scenario: DG2-SET-002 replacing the zdate of a date read without a time
    Given a date "d"
    When "d" does "parse" with ["Jan 5 2041"]
    Then "d" answers "replace" with ["zdate", [2041, 2, 3, 4, 5, 6]] as 0
    Then "d" answers "value" as "2041-02-03 04:05:06"

  @suspected-bug
  Scenario: DG2-SET-003 moving to zone +05:00 stops with a fault
    Given a date "d"
    When "d" does "parse" with ["Jan 5 2041 12:00"]
    Then "d" refuses "replace" with ["zone", "+05:00"]

  @suspected-bug
  Scenario: DG2-SET-004 moving to zone -04:00 1 stops with a fault
    Given a date "d"
    When "d" does "parse" with ["Jan 5 2041 12:00"]
    Then "d" refuses "replace" with ["zone", "-04:00", 1]

  @suspected-bug
  Scenario: DG2-SET-005 moving to zone bogus stops with a fault
    Given a date "d"
    When "d" does "parse" with ["Jan 5 2041 12:00"]
    Then "d" refuses "replace" with ["zone", "bogus"]

  Scenario: DG2-CNV-001 converting 9999-12-30 23:00:00 to Pacific/Kiritimati
    Given a date "d"
    When "d" does "parse" with ["9999-12-30 23:00:00"]
    Then "d" answers "change-zone" with ["Pacific/Kiritimati"] as 0
    Then "d" answers "value" as "9999-12-31 13:00:00"
    Then "d" answers "error" as ""

  Scenario: DG2-CNV-002 converting 0001-01-02 00:00:00 to Pacific/Pago_Pago
    Given a date "d"
    When "d" does "parse" with ["0001-01-02 00:00:00"]
    Then "d" answers "change-zone" with ["Pacific/Pago_Pago"] as 0
    Then "d" answers "value" as "0001-01-02 12:37:12"
    Then "d" answers "error" as ""

  Scenario: DG2-CAL-001 undoing 1 month 50000 hours from 0001-01-02
    Given a date "d"
    When "d" does "parse" with ["0001-01-02"]
    Given a duration "x"
    When "x" does "parse" with ["1 month 50000 hours"]
    Then "d" answers "undo" with [{"value": "x"}] as [null, "[calc] Unable to perform calculation"]

  Scenario: DG2-CAL-002 undoing -1 month 50000 hours from 9999-12-30
    Given a date "d"
    When "d" does "parse" with ["9999-12-30"]
    Given a duration "x"
    When "x" does "parse" with ["-1 month 50000 hours"]
    Then "d" answers "undo" with [{"value": "x"}] as [null, "[calc] Unable to perform calculation"]

  Scenario: DG2-EVT-001 the same definition twice, std listing
    Given the definitions ["*Events", "Jan 20 = Dup", "Jan 20 = Dup", "2041-03-01 = Twice", "2041-03-01 = Twice"]
    Given a date "a"
    When "a" does "parse" with ["2041-01-01"]
    Given a date "b"
    When "b" does "parse" with ["2041-12-31"]
    Then "a" answers "events" with [{"value": "b"}] as [["2041-01-20 00:00:00", "2041-01-20 23:59:59", "Dup"], ["2041-01-20 00:00:00", "2041-01-20 23:59:59", "Dup"], ["2041-03-01 00:00:00", "2041-03-01 23:59:59", "Twice"], ["2041-03-01 00:00:00", "2041-03-01 23:59:59", "Twice"]]

  Scenario: DG2-EVT-002 the same definition twice, dates listing
    Given the definitions ["*Events", "Jan 20 = Dup", "Jan 20 = Dup", "2041-03-01 = Twice", "2041-03-01 = Twice"]
    Given a date "a"
    When "a" does "parse" with ["2041-01-01"]
    Given a date "b"
    When "b" does "parse" with ["2041-12-31"]
    Then "a" answers "events" with [{"value": "b"}, "dates"] as [["2041-01-01 00:00:00"], ["2041-01-20 00:00:00", "Dup"], ["2041-01-21 00:00:00"], ["2041-03-01 00:00:00", "Twice"], ["2041-03-02 00:00:00"]]

  Scenario: DG2-EVT-003 a listing form that is not known
    Given the definitions ["*Events", "Jan 20 = Dup", "Jan 20 = Dup", "2041-03-01 = Twice", "2041-03-01 = Twice"]
    Given a date "a"
    When "a" does "parse" with ["2041-01-01"]
    Given a date "b"
    When "b" does "parse" with ["2041-12-31"]
    Then "a" answers "events" with [{"value": "b"}, "other"] as [[]]
