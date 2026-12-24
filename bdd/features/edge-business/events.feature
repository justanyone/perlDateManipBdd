@edge-business
Feature: Events at the edges of days, years and each other
  An event with one date and a clock lasts an hour; a bare day lasts the day. The range
  asked for includes both of its ends.

  Scenario Outline: The events running at an instant [<case>]
    Given these events:
      | definition | name |
      | 2040-02-29 | Leap |
      | 2040-02-28 23:30:00 | Late |
      | 2040-02-28 22:00:00 ; 2040-03-01 02:00:00 | Night |
      | 2040-12-31 ; 2041-01-01 | Turn |
      | 2040-06-01 10:00:00 ; 2:00:00 | Clocklike |
      | 2040-06-01 10:00:00 ; 2 hours | Morning |
      | 2040-06-01 12:00:00 ; +1:00:00 | Noon |
      | 2040-06-01 11:00:00 ; 2040-06-01 11:30:00 | Inside |
      | 2040-06-01 10:00:00 ; 120 minutes | Twin |
      | 2040-07-01 09:00:00 ; 2040-07-01 09:00:00 | Instant |
      | 1*8:0:1:9:0:0 ; 30:00:00 | Yearly |
      | Sep 10 | Bare |
    And the date "<date>"
    Then the list of events at that instant is "<events>"

    Examples:
      | case        | date                | events                                                                                                                                             |
      | BUS-EVT-001 | 2040-02-28 21:59:59 | none                                                                                                                                               |
      | BUS-EVT-002 | 2040-02-28 22:00:00 | 2040-02-28 22:00:00 to 2040-03-01 02:00:00 Night                                                                                                   |
      | BUS-EVT-003 | 2040-02-28 23:59:59 | 2040-02-28 22:00:00 to 2040-03-01 02:00:00 Night; 2040-02-28 23:30:00 to 2040-02-29 00:29:59 Late                                                  |
      | BUS-EVT-004 | 2040-02-29 00:00:00 | 2040-02-28 22:00:00 to 2040-03-01 02:00:00 Night; 2040-02-28 23:30:00 to 2040-02-29 00:29:59 Late; 2040-02-29 00:00:00 to 2040-02-29 23:59:59 Leap |
      | BUS-EVT-005 | 2040-02-29 00:29:59 | 2040-02-28 22:00:00 to 2040-03-01 02:00:00 Night; 2040-02-28 23:30:00 to 2040-02-29 00:29:59 Late; 2040-02-29 00:00:00 to 2040-02-29 23:59:59 Leap |
      | BUS-EVT-006 | 2040-02-29 00:30:00 | 2040-02-28 22:00:00 to 2040-03-01 02:00:00 Night; 2040-02-29 00:00:00 to 2040-02-29 23:59:59 Leap                                                  |
      | BUS-EVT-007 | 2040-02-29 23:59:59 | 2040-02-28 22:00:00 to 2040-03-01 02:00:00 Night; 2040-02-29 00:00:00 to 2040-02-29 23:59:59 Leap                                                  |
      | BUS-EVT-008 | 2040-03-01 02:00:00 | 2040-02-28 22:00:00 to 2040-03-01 02:00:00 Night                                                                                                   |
      | BUS-EVT-009 | 2040-03-01 02:00:01 | none                                                                                                                                               |
      | BUS-EVT-010 | 2040-12-31 00:00:00 | 2040-12-31 00:00:00 to 2041-01-01 23:59:59 Turn                                                                                                    |
      | BUS-EVT-011 | 2041-01-01 23:59:59 | 2040-12-31 00:00:00 to 2041-01-01 23:59:59 Turn                                                                                                    |
      | BUS-EVT-012 | 2041-01-02 00:00:00 | none                                                                                                                                               |
      | BUS-EVT-013 | 2040-06-01 09:59:59 | none                                                                                                                                               |
      | BUS-EVT-014 | 2040-06-01 12:00:00 | 2040-06-01 12:00:00 to 2040-06-01 12:59:59 Noon                                                                                                    |
      | BUS-EVT-015 | 2040-06-01 12:59:59 | 2040-06-01 12:00:00 to 2040-06-01 12:59:59 Noon                                                                                                    |
      | BUS-EVT-016 | 2040-06-01 13:00:00 | none                                                                                                                                               |
      | BUS-EVT-017 | 2040-07-01 09:00:00 | 2040-07-01 09:00:00 to 2040-07-01 09:00:00 Instant                                                                                                 |
      | BUS-EVT-018 | 2040-08-01 08:59:59 | none                                                                                                                                               |
      | BUS-EVT-019 | 2040-08-01 09:00:00 | 2040-08-01 09:00:00 to 2040-08-02 14:59:59 Yearly                                                                                                  |
      | BUS-EVT-020 | 2040-08-02 15:00:00 | none                                                                                                                                               |
      | BUS-EVT-021 | 2041-08-01 09:00:00 | 2041-08-01 09:00:00 to 2041-08-02 14:59:59 Yearly                                                                                                  |
      | BUS-EVT-022 | 2040-09-10 12:00:00 | 2040-09-10 00:00:00 to 2040-09-10 23:59:59 Bare                                                                                                    |
      | BUS-EVT-023 | 2041-09-10 12:00:00 | 2041-09-10 00:00:00 to 2041-09-10 23:59:59 Bare                                                                                                    |

  @suspected-bug
  Scenario Outline: The events running at an instant: differs from the independent answer [<case>]
    The reference takes 2:00:00 after a date as a clock time and drops the event, and it finds a repeated event only from its first day.
    Given these events:
      | definition | name |
      | 2040-02-29 | Leap |
      | 2040-02-28 23:30:00 | Late |
      | 2040-02-28 22:00:00 ; 2040-03-01 02:00:00 | Night |
      | 2040-12-31 ; 2041-01-01 | Turn |
      | 2040-06-01 10:00:00 ; 2:00:00 | Clocklike |
      | 2040-06-01 10:00:00 ; 2 hours | Morning |
      | 2040-06-01 12:00:00 ; +1:00:00 | Noon |
      | 2040-06-01 11:00:00 ; 2040-06-01 11:30:00 | Inside |
      | 2040-06-01 10:00:00 ; 120 minutes | Twin |
      | 2040-07-01 09:00:00 ; 2040-07-01 09:00:00 | Instant |
      | 1*8:0:1:9:0:0 ; 30:00:00 | Yearly |
      | Sep 10 | Bare |
    And the date "<date>"
    Then the list of events at that instant is "<events>"

    Examples:
      | case        | date                | events                                                                                                                                                 | independent events                                                                                                                                                                                           |
      | BUS-EVT-024 | 2040-06-01 10:00:00 | 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Morning; 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Twin                                                    | 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Clocklike; 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Morning; 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Twin                                                    |
      | BUS-EVT-025 | 2040-06-01 11:00:00 | 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Morning; 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Twin; 2040-06-01 11:00:00 to 2040-06-01 11:30:00 Inside | 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Clocklike; 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Morning; 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Twin; 2040-06-01 11:00:00 to 2040-06-01 11:30:00 Inside |
      | BUS-EVT-026 | 2040-06-01 11:30:00 | 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Morning; 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Twin; 2040-06-01 11:00:00 to 2040-06-01 11:30:00 Inside | 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Clocklike; 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Morning; 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Twin; 2040-06-01 11:00:00 to 2040-06-01 11:30:00 Inside |
      | BUS-EVT-027 | 2040-06-01 11:30:01 | 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Morning; 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Twin                                                    | 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Clocklike; 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Morning; 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Twin                                                    |
      | BUS-EVT-028 | 2040-06-01 11:59:59 | 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Morning; 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Twin                                                    | 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Clocklike; 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Morning; 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Twin                                                    |
      | BUS-EVT-029 | 2040-08-02 14:59:59 | none                                                                                                                                                   | 2040-08-01 09:00:00 to 2040-08-02 14:59:59 Yearly                                                                                                                                                            |

  Scenario Outline: The events touching a day [<case>]
    Given these events:
      | definition | name |
      | 2040-02-29 | Leap |
      | 2040-02-28 23:30:00 | Late |
      | 2040-02-28 22:00:00 ; 2040-03-01 02:00:00 | Night |
      | 2040-12-31 ; 2041-01-01 | Turn |
      | 2040-06-01 10:00:00 ; 2:00:00 | Clocklike |
      | 2040-06-01 10:00:00 ; 2 hours | Morning |
      | 2040-06-01 12:00:00 ; +1:00:00 | Noon |
      | 2040-06-01 11:00:00 ; 2040-06-01 11:30:00 | Inside |
      | 2040-06-01 10:00:00 ; 120 minutes | Twin |
      | 2040-07-01 09:00:00 ; 2040-07-01 09:00:00 | Instant |
      | 1*8:0:1:9:0:0 ; 30:00:00 | Yearly |
      | Sep 10 | Bare |
    And the date "<date> 12:00:00"
    Then the list of events during that day is "<events>"
    And the list of event changes during that day is "<changes>"

    Examples:
      | case        | date       | events                                                                                                                                             | changes                                                                          |
      | BUS-EVT-030 | 2040-02-27 | none                                                                                                                                               | none                                                                             |
      | BUS-EVT-031 | 2040-02-28 | 2040-02-28 22:00:00 to 2040-03-01 02:00:00 Night; 2040-02-28 23:30:00 to 2040-02-29 00:29:59 Late                                                  | 2040-02-28 00:00:00 -; 2040-02-28 22:00:00 Night; 2040-02-28 23:30:00 Late+Night |
      | BUS-EVT-032 | 2040-02-29 | 2040-02-28 22:00:00 to 2040-03-01 02:00:00 Night; 2040-02-28 23:30:00 to 2040-02-29 00:29:59 Late; 2040-02-29 00:00:00 to 2040-02-29 23:59:59 Leap | 2040-02-29 00:00:00 Late+Leap+Night; 2040-02-29 00:30:00 Leap+Night              |
      | BUS-EVT-033 | 2040-03-01 | 2040-02-28 22:00:00 to 2040-03-01 02:00:00 Night                                                                                                   | 2040-03-01 00:00:00 Night; 2040-03-01 02:00:01 -                                 |
      | BUS-EVT-034 | 2040-07-01 | 2040-07-01 09:00:00 to 2040-07-01 09:00:00 Instant                                                                                                 | 2040-07-01 00:00:00 -; 2040-07-01 09:00:00 Instant; 2040-07-01 09:00:01 -        |
      | BUS-EVT-035 | 2040-08-01 | 2040-08-01 09:00:00 to 2040-08-02 14:59:59 Yearly                                                                                                  | 2040-08-01 00:00:00 -; 2040-08-01 09:00:00 Yearly                                |
      | BUS-EVT-036 | 2040-12-31 | 2040-12-31 00:00:00 to 2041-01-01 23:59:59 Turn                                                                                                    | 2040-12-31 00:00:00 Turn                                                         |
      | BUS-EVT-037 | 2041-01-01 | 2040-12-31 00:00:00 to 2041-01-01 23:59:59 Turn                                                                                                    | 2041-01-01 00:00:00 Turn                                                         |
      | BUS-EVT-038 | 2040-09-10 | 2040-09-10 00:00:00 to 2040-09-10 23:59:59 Bare                                                                                                    | 2040-09-10 00:00:00 Bare                                                         |

  @suspected-bug
  Scenario Outline: The events touching a day: differs from the independent answer [<case>]
    The reference takes 2:00:00 after a date as a clock time and drops the event, and it finds a repeated event only from its first day.
    Given these events:
      | definition | name |
      | 2040-02-29 | Leap |
      | 2040-02-28 23:30:00 | Late |
      | 2040-02-28 22:00:00 ; 2040-03-01 02:00:00 | Night |
      | 2040-12-31 ; 2041-01-01 | Turn |
      | 2040-06-01 10:00:00 ; 2:00:00 | Clocklike |
      | 2040-06-01 10:00:00 ; 2 hours | Morning |
      | 2040-06-01 12:00:00 ; +1:00:00 | Noon |
      | 2040-06-01 11:00:00 ; 2040-06-01 11:30:00 | Inside |
      | 2040-06-01 10:00:00 ; 120 minutes | Twin |
      | 2040-07-01 09:00:00 ; 2040-07-01 09:00:00 | Instant |
      | 1*8:0:1:9:0:0 ; 30:00:00 | Yearly |
      | Sep 10 | Bare |
    And the date "<date> 12:00:00"
    Then the list of events during that day is "<events>"
    And the list of event changes during that day is "<changes>"

    Examples:
      | case        | date       | events                                                                                                                                                                                                  | changes                                                                                                                                                                             | independent events                                                                                                                                                                                                                                            | independent changes                                                                                                                                                                                               |
      | BUS-EVT-039 | 2040-06-01 | 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Morning; 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Twin; 2040-06-01 11:00:00 to 2040-06-01 11:30:00 Inside; 2040-06-01 12:00:00 to 2040-06-01 12:59:59 Noon | 2040-06-01 00:00:00 -; 2040-06-01 10:00:00 Morning+Twin; 2040-06-01 11:00:00 Inside+Morning+Twin; 2040-06-01 11:30:01 Morning+Twin; 2040-06-01 12:00:00 Noon; 2040-06-01 13:00:00 - | 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Clocklike; 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Morning; 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Twin; 2040-06-01 11:00:00 to 2040-06-01 11:30:00 Inside; 2040-06-01 12:00:00 to 2040-06-01 12:59:59 Noon | 2040-06-01 00:00:00 -; 2040-06-01 10:00:00 Clocklike+Morning+Twin; 2040-06-01 11:00:00 Clocklike+Inside+Morning+Twin; 2040-06-01 11:30:01 Clocklike+Morning+Twin; 2040-06-01 12:00:00 Noon; 2040-06-01 13:00:00 - |
      | BUS-EVT-040 | 2040-08-02 | none                                                                                                                                                                                                    | none                                                                                                                                                                                | 2040-08-01 09:00:00 to 2040-08-02 14:59:59 Yearly                                                                                                                                                                                                             | 2040-08-02 00:00:00 Yearly; 2040-08-02 15:00:00 -                                                                                                                                                                 |

  Scenario Outline: The events touching a range [<case>]
    Given these events:
      | definition | name |
      | 2040-02-29 | Leap |
      | 2040-02-28 23:30:00 | Late |
      | 2040-02-28 22:00:00 ; 2040-03-01 02:00:00 | Night |
      | 2040-12-31 ; 2041-01-01 | Turn |
      | 2040-06-01 10:00:00 ; 2:00:00 | Clocklike |
      | 2040-06-01 10:00:00 ; 2 hours | Morning |
      | 2040-06-01 12:00:00 ; +1:00:00 | Noon |
      | 2040-06-01 11:00:00 ; 2040-06-01 11:30:00 | Inside |
      | 2040-06-01 10:00:00 ; 120 minutes | Twin |
      | 2040-07-01 09:00:00 ; 2040-07-01 09:00:00 | Instant |
      | 1*8:0:1:9:0:0 ; 30:00:00 | Yearly |
      | Sep 10 | Bare |
    And the date "<from>"
    And the second date "<to>"
    Then the list of events up to the second date is "<events>"
    And the list of event changes up to the second date is "<changes>"

    Examples:
      | case        | from                | to                  | events                                                                                                                                              | changes                                                                                                                                                                                                 |
      | BUS-EVT-041 | 2040-02-28 23:59:59 | 2040-02-29 00:00:00 | 2040-02-28 22:00:00 to 2040-03-01 02:00:00 Night; 2040-02-28 23:30:00 to 2040-02-29 00:29:59 Late; 2040-02-29 00:00:00 to 2040-02-29 23:59:59 Leap  | 2040-02-28 23:59:59 Late+Night; 2040-02-29 00:00:00 Late+Leap+Night                                                                                                                                     |
      | BUS-EVT-042 | 2040-03-01 02:00:00 | 2040-03-01 02:00:00 | 2040-02-28 22:00:00 to 2040-03-01 02:00:00 Night                                                                                                    | 2040-03-01 02:00:00 Night                                                                                                                                                                               |
      | BUS-EVT-043 | 2040-06-01 13:00:00 | 2040-06-30 00:00:00 | none                                                                                                                                                | none                                                                                                                                                                                                    |
      | BUS-EVT-044 | 2040-12-31 23:59:59 | 2041-01-01 00:00:00 | 2040-12-31 00:00:00 to 2041-01-01 23:59:59 Turn                                                                                                     | 2040-12-31 23:59:59 Turn                                                                                                                                                                                |
      | BUS-EVT-045 | 2040-02-01 00:00:00 | 2040-05-31 23:59:59 | 2040-02-28 22:00:00 to 2040-03-01 02:00:00 Night; 2040-02-28 23:30:00 to 2040-02-29 00:29:59 Late; 2040-02-29 00:00:00 to 2040-02-29 23:59:59 Leap  | 2040-02-01 00:00:00 -; 2040-02-28 22:00:00 Night; 2040-02-28 23:30:00 Late+Night; 2040-02-29 00:00:00 Late+Leap+Night; 2040-02-29 00:30:00 Leap+Night; 2040-03-01 00:00:00 Night; 2040-03-01 02:00:01 - |
      | BUS-EVT-046 | 2040-06-30 00:00:00 | 2040-07-31 00:00:00 | 2040-07-01 09:00:00 to 2040-07-01 09:00:00 Instant                                                                                                  | 2040-06-30 00:00:00 -; 2040-07-01 09:00:00 Instant; 2040-07-01 09:00:01 -                                                                                                                               |
      | BUS-EVT-047 | 2040-08-02 15:00:00 | 2041-08-01 09:00:00 | 2040-09-10 00:00:00 to 2040-09-10 23:59:59 Bare; 2040-12-31 00:00:00 to 2041-01-01 23:59:59 Turn; 2041-08-01 09:00:00 to 2041-08-02 14:59:59 Yearly | 2040-08-02 15:00:00 -; 2040-09-10 00:00:00 Bare; 2040-09-11 00:00:00 -; 2040-12-31 00:00:00 Turn; 2041-01-02 00:00:00 -; 2041-08-01 09:00:00 Yearly                                                     |

  @suspected-bug
  Scenario Outline: The events touching a range: differs from the independent answer [<case>]
    The reference takes 2:00:00 after a date as a clock time and drops the event, and it finds a repeated event only from its first day.
    Given these events:
      | definition | name |
      | 2040-02-29 | Leap |
      | 2040-02-28 23:30:00 | Late |
      | 2040-02-28 22:00:00 ; 2040-03-01 02:00:00 | Night |
      | 2040-12-31 ; 2041-01-01 | Turn |
      | 2040-06-01 10:00:00 ; 2:00:00 | Clocklike |
      | 2040-06-01 10:00:00 ; 2 hours | Morning |
      | 2040-06-01 12:00:00 ; +1:00:00 | Noon |
      | 2040-06-01 11:00:00 ; 2040-06-01 11:30:00 | Inside |
      | 2040-06-01 10:00:00 ; 120 minutes | Twin |
      | 2040-07-01 09:00:00 ; 2040-07-01 09:00:00 | Instant |
      | 1*8:0:1:9:0:0 ; 30:00:00 | Yearly |
      | Sep 10 | Bare |
    And the date "<from>"
    And the second date "<to>"
    Then the list of events up to the second date is "<events>"
    And the list of event changes up to the second date is "<changes>"

    Examples:
      | case        | from                | to                  | events                                                                                                                                                                                                  | changes                                                                                                                                                                             | independent events                                                                                                                                                                                                                                            | independent changes                                                                                                                                                                                               |
      | BUS-EVT-048 | 2040-06-01 11:30:00 | 2040-06-01 12:00:00 | 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Morning; 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Twin; 2040-06-01 11:00:00 to 2040-06-01 11:30:00 Inside; 2040-06-01 12:00:00 to 2040-06-01 12:59:59 Noon | 2040-06-01 11:30:00 Inside+Morning+Twin; 2040-06-01 11:30:01 Morning+Twin; 2040-06-01 12:00:00 Morning+Noon+Twin                                                                    | 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Clocklike; 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Morning; 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Twin; 2040-06-01 11:00:00 to 2040-06-01 11:30:00 Inside; 2040-06-01 12:00:00 to 2040-06-01 12:59:59 Noon | 2040-06-01 11:30:00 Clocklike+Inside+Morning+Twin; 2040-06-01 11:30:01 Clocklike+Morning+Twin; 2040-06-01 12:00:00 Noon                                                                                           |
      | BUS-EVT-049 | 2040-08-01 12:00:00 | 2040-08-03 00:00:00 | none                                                                                                                                                                                                    | none                                                                                                                                                                                | 2040-08-01 09:00:00 to 2040-08-02 14:59:59 Yearly                                                                                                                                                                                                             | 2040-08-01 12:00:00 Yearly; 2040-08-02 15:00:00 -                                                                                                                                                                 |
      | BUS-EVT-050 | 2040-08-02 12:00:00 | 2040-08-03 00:00:00 | none                                                                                                                                                                                                    | none                                                                                                                                                                                | 2040-08-01 09:00:00 to 2040-08-02 14:59:59 Yearly                                                                                                                                                                                                             | 2040-08-02 12:00:00 Yearly; 2040-08-02 15:00:00 -                                                                                                                                                                 |
      | BUS-EVT-051 | 2040-06-02 00:00:00 | 2040-05-31 00:00:00 | 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Morning; 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Twin; 2040-06-01 11:00:00 to 2040-06-01 11:30:00 Inside; 2040-06-01 12:00:00 to 2040-06-01 12:59:59 Noon | 2040-05-31 00:00:00 -; 2040-06-01 10:00:00 Morning+Twin; 2040-06-01 11:00:00 Inside+Morning+Twin; 2040-06-01 11:30:01 Morning+Twin; 2040-06-01 12:00:00 Noon; 2040-06-01 13:00:00 - | 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Clocklike; 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Morning; 2040-06-01 10:00:00 to 2040-06-01 11:59:59 Twin; 2040-06-01 11:00:00 to 2040-06-01 11:30:00 Inside; 2040-06-01 12:00:00 to 2040-06-01 12:59:59 Noon | 2040-05-31 00:00:00 -; 2040-06-01 10:00:00 Clocklike+Morning+Twin; 2040-06-01 11:00:00 Clocklike+Inside+Morning+Twin; 2040-06-01 11:30:01 Clocklike+Morning+Twin; 2040-06-01 12:00:00 Noon; 2040-06-01 13:00:00 - |

  @suspected-bug
  Scenario: The clock of the session after a list of events
    Asking for events should leave the present moment alone.
    Given these events:
      | definition | name |
      | 2040-06-08 | Fair |
    And the clock is "2040-02-28 10:20:30 Etc/UTC"
    When I read the date "now"
    Then the date is "2040-02-28 10:20:30"
    When I read the date "2040-06-08 12:00:00"
    Then the list of events at that instant is "2040-06-08 00:00:00 to 2040-06-08 23:59:59 Fair"
    When I read the date "now"
    Then the date is "2040-01-01 00:00:00"
    When I read the date "tomorrow"
    Then the date is "2040-01-02 00:00:00"

  @suspected-bug
  Scenario: The clock of the session after a list of events in another year
    A text without a year takes the year of the present moment.
    Given these events:
      | definition | name |
      | 2042-06-08 | Fair |
    And the date "2042-06-08 12:00:00"
    Then the list of events during that day is "2042-06-08 00:00:00 to 2042-06-08 23:59:59 Fair"
    When I read the date "now"
    Then the date is "2042-01-01 00:00:00"
    When I read the date "Mar 1"
    Then the date is "2042-03-01 00:00:00"

  Scenario: Events do not stop work
    Given these events:
      | definition | name |
      | 2040-06-08 ; 2040-06-12 | Fair |
    And the date "2040-06-08 16:00:00"
    Then the date as a workday with its clock is "yes"
    When I add "2 business hours"
    Then the date is "2040-06-11 10:00:00"
    And the list of events at that instant is "2040-06-08 00:00:00 to 2040-06-12 23:59:59 Fair"

  Scenario: Forgotten events are gone while holidays stay
    Given these events:
      | definition | name |
      | 2040-06-08 | Fair |
    And these holidays:
      | definition | name |
      | 2040-06-08 | Rest |
    And the date "2040-06-08 12:00:00"
    Then the list of events at that instant is "2040-06-08 00:00:00 to 2040-06-08 23:59:59 Fair"
    When I change the forget events setting to "yes"
    Then the list of events at that instant is "none"
    And the list of holiday names on the date is "Rest"
