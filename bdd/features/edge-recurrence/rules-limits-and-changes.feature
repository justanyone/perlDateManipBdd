@edge-recurrence
Feature: Rules that say nothing, limits and changes between answers
  A rule that cannot be read is refused. A rule that can be read but never has an event
  answers an empty list or a refusal.

  Scenario Outline: Rules outside the grammar: refused [<case>]
    Given the recurrence "<rule>"
    Then the request is refused

    Examples:
      | case        | rule                      |
      | REC-LIM-001 | 1:2*3:4:5*6:7             |
      | REC-LIM-002 | 0:1*0:32:0:0:0            |
      | REC-LIM-003 | 0:1*0:-32:0:0:0           |
      | REC-LIM-004 | 0:1*6:1:0:0:0             |
      | REC-LIM-005 | 0:1*-6:1:0:0:0            |
      | REC-LIM-006 | 1*13:0:1:0:0:0            |
      | REC-LIM-007 | 1*0:0:367:0:0:0           |
      | REC-LIM-008 | 1*0:0:-367:0:0:0          |
      | REC-LIM-009 | 1*0:54:1:0:0:0            |
      | REC-LIM-010 | 1*0:54:0:0:0:0            |
      | REC-LIM-011 | 0:0:1*8:0:0:0             |
      | REC-LIM-012 | 0:0:1*-1:0:0:0            |
      | REC-LIM-013 | 0:0:0:1*24:0:0            |
      | REC-LIM-014 | 0:0:0:1*0:60:0            |
      | REC-LIM-015 | 0:0:0:1*0:0:60            |
      | REC-LIM-016 | 0:0:0:1*-1:0:0            |
      | REC-LIM-017 | 0:0:0:-1:0:0:0            |
      | REC-LIM-018 | 0:0:0:1.5:0:0:0           |
      | REC-LIM-019 | 0:0:0:1                   |
      | REC-LIM-020 | 0:0:0:0:0:0:0:1           |
      | REC-LIM-021 | 1*2-:0:1:0:0:0            |
      | REC-LIM-022 | 1*3,,4:0:1:0:0:0          |
      | REC-LIM-023 | 1*a:0:1:0:0:0             |
      | REC-LIM-024 | *0:0:0:0:0:0:0:0          |
      | REC-LIM-025 | *10000:1:0:1:0:0:0        |
      | REC-LIM-026 | *-1:1:0:1:0:0:0           |
      | REC-LIM-027 | every blue day            |
      | REC-LIM-028 | 0:1*0:5-3:0:0:0           |
      | REC-LIM-029 | 0:1*0:-1--3:0:0:0         |
      | REC-LIM-030 | 0th Monday of every month |

  @suspected-bug
  Scenario Outline: Rules outside the grammar: differs from the independent answer [<case>]
    The manual allows numbers up to 31 in a written rule.
    Given the recurrence "<rule>"
    Then the request is "<result>"

    Examples:
      | case        | rule           | result         | independent result |
      | REC-LIM-031 | every 32nd day | 0:0:0:32*0:0:0 | refused            |

  Scenario Outline: Ranges and lists in odd order [<case>]
    Given the recurrence "<rule>" anchored at "2040-01-01" from "2040-01-01" to "2040-03-31"
    Then the list of occurrences is "<events>"

    Examples:
      | case        | rule               | events                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
      | REC-LIM-032 | 0:1*0:5,3:0:0:0    | 2040-01-03 00:00:00; 2040-01-05 00:00:00; 2040-02-03 00:00:00; 2040-02-05 00:00:00; 2040-03-03 00:00:00; 2040-03-05 00:00:00                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
      | REC-LIM-033 | 0:1*0:3,3:0:0:0    | 2040-01-03 00:00:00; 2040-01-03 00:00:00; 2040-02-03 00:00:00; 2040-02-03 00:00:00; 2040-03-03 00:00:00; 2040-03-03 00:00:00                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
      | REC-LIM-034 | 0:1*0:3-5,4:0:0:0  | 2040-01-03 00:00:00; 2040-01-04 00:00:00; 2040-01-04 00:00:00; 2040-01-05 00:00:00; 2040-02-03 00:00:00; 2040-02-04 00:00:00; 2040-02-04 00:00:00; 2040-02-05 00:00:00; 2040-03-03 00:00:00; 2040-03-04 00:00:00; 2040-03-04 00:00:00; 2040-03-05 00:00:00                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | REC-LIM-035 | 0:1*0:5-5:0:0:0    | 2040-01-05 00:00:00; 2040-02-05 00:00:00; 2040-03-05 00:00:00                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |
      | REC-LIM-036 | 0:1*0:-3--1:0:0:0  | 2040-01-29 00:00:00; 2040-01-30 00:00:00; 2040-01-31 00:00:00; 2040-02-27 00:00:00; 2040-02-28 00:00:00; 2040-02-29 00:00:00; 2040-03-29 00:00:00; 2040-03-30 00:00:00; 2040-03-31 00:00:00                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
      | REC-LIM-037 | 0:1*0:-1,1:0:0:0   | 2040-01-01 00:00:00; 2040-01-31 00:00:00; 2040-02-01 00:00:00; 2040-02-29 00:00:00; 2040-03-01 00:00:00; 2040-03-31 00:00:00                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
      | REC-LIM-038 | 0:1*0:27--1:0:0:0  | 2040-01-27 00:00:00; 2040-01-28 00:00:00; 2040-01-29 00:00:00; 2040-01-30 00:00:00; 2040-01-31 00:00:00; 2040-02-27 00:00:00; 2040-02-28 00:00:00; 2040-02-29 00:00:00; 2040-03-27 00:00:00; 2040-03-28 00:00:00; 2040-03-29 00:00:00; 2040-03-30 00:00:00; 2040-03-31 00:00:00                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
      | REC-LIM-039 | 0:1*0:31,-1:0:0:0  | 2040-01-31 00:00:00; 2040-01-31 00:00:00; 2040-02-29 00:00:00; 2040-03-31 00:00:00; 2040-03-31 00:00:00                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
      | REC-LIM-040 | 0:1*2--2:1:0:0:0   | 2040-01-09 00:00:00; 2040-01-16 00:00:00; 2040-01-23 00:00:00; 2040-02-13 00:00:00; 2040-02-20 00:00:00; 2040-03-12 00:00:00; 2040-03-19 00:00:00                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
      | REC-LIM-041 | 0:1*1,-5:1:0:0:0   | 2040-01-02 00:00:00; 2040-01-02 00:00:00; 2040-02-06 00:00:00; 2040-03-05 00:00:00                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
      | REC-LIM-042 | 0:0:1*7,1:12,6:0:0 | 2040-01-01 06:00:00; 2040-01-01 12:00:00; 2040-01-02 06:00:00; 2040-01-02 12:00:00; 2040-01-08 06:00:00; 2040-01-08 12:00:00; 2040-01-09 06:00:00; 2040-01-09 12:00:00; 2040-01-15 06:00:00; 2040-01-15 12:00:00; 2040-01-16 06:00:00; 2040-01-16 12:00:00; 2040-01-22 06:00:00; 2040-01-22 12:00:00; 2040-01-23 06:00:00; 2040-01-23 12:00:00; 2040-01-29 06:00:00; 2040-01-29 12:00:00; 2040-01-30 06:00:00; 2040-01-30 12:00:00; 2040-02-05 06:00:00; 2040-02-05 12:00:00; 2040-02-06 06:00:00; 2040-02-06 12:00:00; 2040-02-12 06:00:00; 2040-02-12 12:00:00; 2040-02-13 06:00:00; 2040-02-13 12:00:00; 2040-02-19 06:00:00; 2040-02-19 12:00:00; 2040-02-20 06:00:00; 2040-02-20 12:00:00; 2040-02-26 06:00:00; 2040-02-26 12:00:00; 2040-02-27 06:00:00; 2040-02-27 12:00:00; 2040-03-04 06:00:00; 2040-03-04 12:00:00; 2040-03-05 06:00:00; 2040-03-05 12:00:00; 2040-03-11 06:00:00; 2040-03-11 12:00:00; 2040-03-12 06:00:00; 2040-03-12 12:00:00; 2040-03-18 06:00:00; 2040-03-18 12:00:00; 2040-03-19 06:00:00; 2040-03-19 12:00:00; 2040-03-25 06:00:00; 2040-03-25 12:00:00; 2040-03-26 06:00:00; 2040-03-26 12:00:00 |

  Scenario Outline: Selections that never have an event: refused [<case>]
    Given the maximum attempts is "<attempts>"
    And the recurrence "<rule>" anchored at "2040-01-01" from "2040-01-01" to "2045-12-31"
    Then the list of occurrences is refused

    Examples:
      | case        | attempts | rule             |
      | REC-LIM-043 | 1        | 1*2:0:30:0:0:0   |
      | REC-LIM-044 | 1        | 1*4,6:0:31:0:0:0 |
      | REC-LIM-045 | 1        | 1*2:0:-30:0:0:0  |
      | REC-LIM-046 | 20       | 1*2:0:30:0:0:0   |
      | REC-LIM-047 | 20       | 1*4,6:0:31:0:0:0 |
      | REC-LIM-048 | 20       | 1*2:0:-30:0:0:0  |

  Scenario Outline: Rare selections and the number of attempts: refused [<case>]
    Given the maximum attempts is "<attempts>"
    And the recurrence "1*2:0:29:0:0:0" anchored at "<anchor>" from "<from>" to "2112-12-31"
    Then the following occurrence is refused

    Examples:
      | case        | attempts | anchor     | from       |
      | REC-LIM-049 | 1        | 2041-01-01 | 2041-01-01 |
      | REC-LIM-050 | 1        | 2097-01-01 | 2097-01-01 |
      | REC-LIM-051 | 2        | 2041-01-01 | 2041-01-01 |
      | REC-LIM-052 | 2        | 2097-01-01 | 2097-01-01 |
      | REC-LIM-053 | 5        | 2097-01-01 | 2097-01-01 |

  Scenario Outline: Rare selections and the number of attempts [<case>]
    Given the maximum attempts is "<attempts>"
    And the recurrence "1*2:0:29:0:0:0" anchored at "<anchor>" from "<from>" to "2112-12-31"
    Then the following occurrence is "<event>"

    Examples:
      | case        | attempts | anchor     | from       | event               |
      | REC-LIM-054 | 5        | 2041-01-01 | 2041-01-01 | 2044-02-29 00:00:00 |
      | REC-LIM-055 | 20       | 2041-01-01 | 2041-01-01 | 2044-02-29 00:00:00 |
      | REC-LIM-056 | 20       | 2097-01-01 | 2097-01-01 | 2104-02-29 00:00:00 |
      | REC-LIM-057 | 100      | 2041-01-01 | 2041-01-01 | 2044-02-29 00:00:00 |
      | REC-LIM-058 | 100      | 2097-01-01 | 2097-01-01 | 2104-02-29 00:00:00 |

  Scenario Outline: Bounds without any event [<case>]
    Given the recurrence "<rule>" anchored at "2040-01-01" from "<from>" to "<to>"
    Then the list of occurrences is "<events>"

    Examples:
      | case        | rule           | from                | to                  | events |
      | REC-LIM-059 | 0:1*0:1:0:0:0  | 2040-01-02          | 2040-01-31          | none   |
      | REC-LIM-060 | 0:1*0:1:0:0:0  | 2040-06-01          | 2040-05-01          | none   |
      | REC-LIM-061 | 1*2:0:29:0:0:0 | 2041-01-01          | 2043-12-31          | none   |
      | REC-LIM-062 | 0:0:0:0:1:0:0  | 2040-01-01 00:00:01 | 2040-01-01 00:59:59 | none   |

  Scenario Outline: A step of nothing [<case>]
    Given the recurrence "0:0:0:0:0:0:0" anchored at "2040-01-01" from "2040-01-01" to "<to>"
    Then the list of occurrences is "<events>"

    Examples:
      | case        | to                  | events                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
      | REC-LIM-063 | 2040-01-01 00:00:03 | 2040-01-01 00:00:00; 2040-01-01 00:00:01; 2040-01-01 00:00:02; 2040-01-01 00:00:03                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
      | REC-LIM-064 | 2040-01-01 00:01:00 | 2040-01-01 00:00:00; 2040-01-01 00:00:01; 2040-01-01 00:00:02; 2040-01-01 00:00:03; 2040-01-01 00:00:04; 2040-01-01 00:00:05; 2040-01-01 00:00:06; 2040-01-01 00:00:07; 2040-01-01 00:00:08; 2040-01-01 00:00:09; 2040-01-01 00:00:10; 2040-01-01 00:00:11; 2040-01-01 00:00:12; 2040-01-01 00:00:13; 2040-01-01 00:00:14; 2040-01-01 00:00:15; 2040-01-01 00:00:16; 2040-01-01 00:00:17; 2040-01-01 00:00:18; 2040-01-01 00:00:19; 2040-01-01 00:00:20; 2040-01-01 00:00:21; 2040-01-01 00:00:22; 2040-01-01 00:00:23; 2040-01-01 00:00:24; 2040-01-01 00:00:25; 2040-01-01 00:00:26; 2040-01-01 00:00:27; 2040-01-01 00:00:28; 2040-01-01 00:00:29; 2040-01-01 00:00:30; 2040-01-01 00:00:31; 2040-01-01 00:00:32; 2040-01-01 00:00:33; 2040-01-01 00:00:34; 2040-01-01 00:00:35; 2040-01-01 00:00:36; 2040-01-01 00:00:37; 2040-01-01 00:00:38; 2040-01-01 00:00:39; 2040-01-01 00:00:40; 2040-01-01 00:00:41; 2040-01-01 00:00:42; 2040-01-01 00:00:43; 2040-01-01 00:00:44; 2040-01-01 00:00:45; 2040-01-01 00:00:46; 2040-01-01 00:00:47; 2040-01-01 00:00:48; 2040-01-01 00:00:49; 2040-01-01 00:00:50; 2040-01-01 00:00:51; 2040-01-01 00:00:52; 2040-01-01 00:00:53; 2040-01-01 00:00:54; 2040-01-01 00:00:55; 2040-01-01 00:00:56; 2040-01-01 00:00:57; 2040-01-01 00:00:58; 2040-01-01 00:00:59; 2040-01-01 00:01:00 |

  Scenario Outline: A step of nothing without close bounds [<case>]
    Given the recurrence range is "<range>"
    And the recurrence "0:0:0:0:0:0:0" anchored at "2040-01-01"
    Then the list of occurrences is "<events>"

    Examples:
      | case        | range | events |
      | REC-LIM-065 | none  | none   |

  @hang
  Scenario Outline: A step of nothing without close bounds: no answer in the time limit [<case>]
    Given the recurrence range is "<range>"
    And the recurrence "0:0:0:0:0:0:0" anchored at "2040-01-01"
    Then the list of occurrences is refused

    Examples:
      | case        | range |
      | REC-LIM-066 | year  |
      | REC-LIM-067 | all   |

  @suspected-bug
  Scenario Outline: A following event of a selection that never has one: refused without a reported reason [<case>]
    Given the maximum attempts is "<attempts>"
    And the recurrence "<rule>" anchored at "2040-01-01"
    Then the following occurrence is refused

    Examples:
      | case        | attempts | rule             |
      | REC-LIM-068 | 1        | 1*2:0:30:0:0:0   |
      | REC-LIM-069 | 1        | 1*4,6:0:31:0:0:0 |
      | REC-LIM-070 | 20       | 1*2:0:30:0:0:0   |
      | REC-LIM-071 | 20       | 1*4,6:0:31:0:0:0 |

  @hang
  Scenario Outline: A preceding event of a selection that never has one: no answer in the time limit [<case>]
    Given the maximum attempts is "<attempts>"
    And the recurrence "1*2:0:30:0:0:0" anchored at "2040-01-01"
    Then the preceding occurrence is refused

    Examples:
      | case        | attempts |
      | REC-LIM-072 | 1        |
      | REC-LIM-073 | 3        |

  @hang
  Scenario Outline: Mixed day ranges across a clock change: no answer in the time limit [<case>]
    Given the clock is "2040-02-28 10:20:30 America/New_York"
    And the recurrence "0:1*0:10--22:2:30:0" anchored at "2041-03-10" from "2041-01-01" to "<to>"
    Then the list of occurrences is refused

    Examples:
      | case        | to         |
      | REC-LIM-074 | 2041-02-20 |
      | REC-LIM-075 | 2041-03-20 |

  Scenario: Replace the adjustment, the bounds and then the rule
    Given the recurrence "0:1*0:1:0:0:0" adjusted by "NWD" anchored at "2040-01-01" from "2040-01-01" to "2040-04-30"
    Then the list of occurrences is "2040-01-02 00:00:00; 2040-02-01 00:00:00; 2040-03-01 00:00:00; 2040-04-02 00:00:00"
    When I change the adjust part of the recurrence to "PWD"
    Then the list of occurrences is "2040-02-01 00:00:00; 2040-03-01 00:00:00; 2040-03-30 00:00:00"
    When I change the to part of the recurrence to "2040-02-29"
    Then the list of occurrences is "2040-02-01 00:00:00"
    When I change the rule part of the recurrence to "0:1*0:2:0:0:0"
    Then the list of occurrences is "none"

  Scenario: Move the anchor of a two-month step
    Given the recurrence "0:2*0:1:0:0:0" anchored at "2040-01-01" from "2040-01-01" to "2040-06-30"
    Then the list of occurrences is "2040-01-01 00:00:00; 2040-03-01 00:00:00; 2040-05-01 00:00:00"
    When I change the anchor part of the recurrence to "2040-02-01"
    Then the list of occurrences is "2040-02-01 00:00:00; 2040-04-01 00:00:00; 2040-06-01 00:00:00"
    And occurrence 0 is "2040-02-01 00:00:00"

  @suspected-bug
  Scenario: Holidays that change between two lists
    The events found first are kept, although the setting they rest on has changed.
    Given the holidays are "2040-02-01"
    And the recurrence "0:1*0:1:0:0:0" adjusted by "NWD" anchored at "2040-01-01" from "2040-01-01" to "2040-04-30"
    Then the list of occurrences is "2040-01-02 00:00:00; 2040-02-02 00:00:00; 2040-03-01 00:00:00; 2040-04-02 00:00:00"
    When I change the forget holidays setting to "yes"
    Then the list of occurrences is "2040-01-02 00:00:00; 2040-02-02 00:00:00; 2040-03-01 00:00:00; 2040-04-02 00:00:00"

  @suspected-bug
  Scenario: A changed first weekday after the first list
    The events found first are kept, although the setting they rest on has changed.
    Given the recurrence "0:0:2*0:0:0:0" anchored at "2040-01-01" from "2039-12-20" to "2040-02-05"
    Then the list of occurrences is "2039-12-26 00:00:00; 2040-01-09 00:00:00; 2040-01-23 00:00:00"
    When I change the first weekday setting to "Sunday"
    Then the list of occurrences is "2039-12-26 00:00:00; 2040-01-09 00:00:00; 2040-01-23 00:00:00"

  @suspected-bug
  Scenario: The preferred side of a tie changes after the first list
    The events found first are kept, although the setting they rest on has changed.
    Given the holidays are "2040-05-01, 2040-05-02, 2040-05-03"
    And the prefer later day is "yes"
    And the recurrence "*2040:5:0:2:0:0:0" adjusted by "DWD"
    Then the list of occurrences is "2040-05-04 00:00:00"
    When I change the prefer later day setting to "no"
    Then the list of occurrences is "2040-05-04 00:00:00"

  Scenario: Temporary bounds wider than the stored ones
    Temporary bounds replace the stored ones.
    Given the recurrence "0:1*0:1:0:0:0" anchored at "2040-01-01" from "2040-03-01" to "2040-04-30"
    Then the list of occurrences from "2040-01-01" to "2040-12-31" is "2040-01-01 00:00:00; 2040-02-01 00:00:00; 2040-03-01 00:00:00; 2040-04-01 00:00:00; 2040-05-01 00:00:00; 2040-06-01 00:00:00; 2040-07-01 00:00:00; 2040-08-01 00:00:00; 2040-09-01 00:00:00; 2040-10-01 00:00:00; 2040-11-01 00:00:00; 2040-12-01 00:00:00"
    And the list of occurrences from "2040-04-01" is "2040-04-01 00:00:00"
    And the list of occurrences to "2040-03-31" is "2040-03-01 00:00:00"
    And the list of occurrences is "2040-03-01 00:00:00; 2040-04-01 00:00:00"

  Scenario: Temporary bounds that count before adjustment
    Given the recurrence "1*1:0:1:0:0:0" adjusted by "DWD" anchored at "2037-01-01"
    Then the list of occurrences from "2039-01-01" to "2039-12-31" is "none"
    And the list of occurrences from "2039-01-01" to "2039-12-31" limited before adjustment is "2038-12-31 00:00:00"
    And the list of occurrences from "2038-12-31" to "2039-12-31" is "2038-12-31 00:00:00"
