@recurrence @perl-binding @excluded-from-portable-handoff
Feature: Perl diagnostics for recurrences

  Background:
    Given the configuration:
      | setting       | value               |
      | language      | English             |
      | zone          | Etc/UTC             |
      | now           | 2040-02-28 10:20:30 |
      | date order    | month-day           |
      | omitted time  | midnight            |
      | first weekday | Monday              |
      | work week     | Monday-Friday       |
      | work hours    | 09:00-17:00         |
      | all-day work  | no                  |

  @RECUR-BIND-MAX-ATTEMPTS-DIAGNOSTIC @compatibility @disputed
  Scenario: The Perl binding reports its exact diagnostic for the impossible February lookup
    Given the setting "maximum attempts" is "1"
    And recurrence "r" has frequency "1*2:0:30:0:0:0"
    And the anchor of "r" is set to "2040-02-01 00:00:00"
    When "r" moves to the next event
    Then the Perl diagnostic contains "Can't use an undefined value as an ARRAY reference"

  Scenario Outline: Perl names the rejected frequency <case>
    Given recurrence "r" is created
    When the frequency of "r" is set to "<text>"
    Then the Perl object error of "r" is "<error>"
    When "r" is asked for event 0
    Then the Perl lookup error is "Invalid recurrence"

    Examples:
      | case                               | text               | error                                               |
      | RECUR-FREQ-INVALID-TOKEN           | 0:0:0:bad:0:0:0    | [frequency] Invalid frequency string                |
      | RECUR-FREQ-INVALID-FIELDS          | 0:0:0:1:0:0        | [frequency] Invalid frequency string                |
      | RECUR-FREQ-INVALID-SPLITS          | 0:0*0:1*0:0:0:0    | [frequency] Invalid frequency string                |
      | RECUR-FREQ-INVALID-WEEKDAY         | 0:0:1*9:0:0:0      | [frequency] Day of week must be 1-7                 |
      | RECUR-FREQ-INVALID-MONTH           | 1*13:0:1:0:0:0     | [frequency] Month of year must be 1-12              |
      | RECUR-FREQ-INVALID-MONTH-FIXED     | *2040:13:0:1:0:0:0 | [frequency] Month of year must be 1-12              |
      | RECUR-FREQ-INVALID-WEEK            | 1*0:54:1:0:0:0     | [frequency] Week of year must be 1-53 or -1 to -53  |
      | RECUR-FREQ-INVALID-MONTH-WEEK      | 1*1:6:1:0:0:0      | [frequency] Week of month must be 1-5 or -1 to -5   |
      | RECUR-FREQ-INVALID-MONTHLY-WEEK    | 0:1*6:1:0:0:0      | [frequency] Week of month must be 1-5 or -1 to -5   |
      | RECUR-FREQ-INVALID-YEAR-DAY        | 1*0:0:367:0:0:0    | [frequency] Day of year must be 1-366 or -1 to -366 |
      | RECUR-FREQ-INVALID-YEAR-DAY-ZERO   | 1*0:0:0-5:0:0:0    | [frequency] Day of year must be 1-366 or -1 to -366 |
      | RECUR-FREQ-INVALID-MONTH-DAY       | 1*1:0:32:0:0:0     | [frequency] Day of month must be 1-31 or -1 to -31  |
      | RECUR-FREQ-INVALID-MONTH-DAY-LOW   | 0:1*0:-32:0:0:0    | [frequency] Day of month must be 1-31 or -1 to -31  |
      | RECUR-FREQ-INVALID-MONTH-DAY-RANGE | 0:1*0:1-0:0:0:0    | [frequency] Day of month must be 1-31 or -1 to -31  |
      | RECUR-FREQ-INVALID-MONTH-DAY-ZERO  | 0:1*0:0-1:0:0:0    | [frequency] Day of month must be 1-31 or -1 to -31  |
      | RECUR-FREQ-INVALID-HOUR            | 0:0:0:1*24:0:0     | [frequency] Hour must be 0-23                       |
      | RECUR-FREQ-INVALID-HOUR-NEGATIVE   | 0:0:0:1*-1:0:0     | [frequency] Hour must be 0-23                       |
      | RECUR-FREQ-INVALID-MINUTE          | 0:0:0:1*0:60:0     | [frequency] Minute/second must be 0-59              |
      | RECUR-FREQ-INVALID-SECOND          | 0:0:0:1*0:0:60     | [frequency] Minute/second must be 0-59              |
      | RECUR-FREQ-INVALID-SECOND-WEEKLY   | 0:0:1*1:0:0:61     | [frequency] Minute/second must be 0-59              |
      | RECUR-FREQ-INVALID-YEAR            | *10000:1:0:1:0:0:0 | [frequency] Year must be in the range 1-9999        |
      | RECUR-FREQ-INVALID-REVERSED        | 1*5-3:0:1:0:0:0    | [frequency] Invalid rtime range string              |
      | RECUR-FREQ-INVALID-LIST-DASH       | 1*1,-:0:1:0:0:0    | [frequency] Invalid rtime string                    |
      | RECUR-FREQ-INVALID-LIST-LETTER     | 1*0:0:1,x:0:0:0    | [frequency] Invalid frequency string                |
      | RECUR-FREQ-INVALID-INTERVAL-LIST   | :1:*1,2:0:0:0:0    | [frequency] Invalid frequency string                |
      | RECUR-FREQ-INVALID-WORDS-1         | every day in 040   | [frequency] Invalid frequency string                |
      | RECUR-FREQ-INVALID-WORDS-2         | every week         | [frequency] Invalid frequency string                |
      | RECUR-FREQ-INVALID-WORDS-3         | tuesday            | [frequency] Invalid frequency string                |
      | RECUR-FREQ-INVALID-WORDS-4         | every 2 weeks      | [frequency] Invalid frequency string                |
      | RECUR-FREQ-INVALID-WORDS-5         | last day in 2040   | [frequency] Invalid frequency string                |
      | RECUR-FREQ-INVALID-WORDS-6         | every foo          | [frequency] Invalid frequency string                |
      | RECUR-FREQ-INVALID-WORDS-7         | every              | [frequency] Invalid frequency string                |
      | RECUR-FREQ-INVALID-WORDS-8         | on the of          | [frequency] Invalid frequency string                |
      | RECUR-FREQ-INVALID-WORDS-9         |                    | [frequency] Invalid frequency string                |
      | RECUR-FREQ-INVALID-WORDS-10        | :::::::            | [frequency] Invalid frequency string                |

  Scenario Outline: Perl names the rejected date field <case>
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    When the <field> of "r" is set to "<value>" <how>
    Then the Perl object error of "r" is "<error>"

    Examples:
      | case                       | field       | value      | how                  | error                       |
      | RECUR-SETTER-START-INVALID | lower bound | not a date |                      | [start] Invalid date string |
      | RECUR-SETTER-END-INVALID   | upper bound | not a date |                      | [end] Invalid date string   |
      | RECUR-SETTER-BASE-INVALID  | anchor      | not a date |                      | [base] Invalid date string  |
      | RECUR-SETTER-BASE-UNUSABLE | anchor      | x          |  as an unusable value | [base] Invalid date object  |

  Scenario Outline: Perl names the rejected modifier <case>
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    When the modifiers of "r" are set to "<modifier>"
    Then the Perl object error of "r" is "<error>"
    When the anchor of "r" is set to "2040-04-13 12:34:56"
    And "r" is asked for event 0
    Then the Perl lookup error is "Invalid recurrence"

    Examples:
      | case                   | modifier | error                             |
      | RECUR-MOD-PD-ZERO      | PD0      | [modifiers] Invalid modifier: pd0 |
      | RECUR-MOD-PD-EIGHT     | PD8      | [modifiers] Invalid modifier: pd8 |
      | RECUR-MOD-IW-ZERO      | IW0      | [modifiers] Invalid modifier: iw0 |
      | RECUR-MOD-IW-EIGHT     | IW8      | [modifiers] Invalid modifier: iw8 |
      | RECUR-MOD-PD-NINE      | PD9      | [modifiers] Invalid modifier: pd9 |
      | RECUR-MOD-FD-NO-NUMBER | FD       | [modifiers] Invalid modifier: fd  |
      | RECUR-MOD-WD-EIGHT     | WD8      | [modifiers] Invalid modifier: wd8 |
      | RECUR-MOD-UNKNOWN      | XX       | [modifiers] Invalid modifier: xx  |

  @RECUR-BIND-MOD-UPPERCASE
  Scenario: Perl names an uppercase token passed as a separate argument
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    When modifiers "FD1" and "ND2" are given to "r"
    Then the Perl object error of "r" is "[modifiers] Invalid modifier: FD1"

  @RECUR-MOD-REJECTED-RECOVERY
  Scenario: Perl keeps the rejected modifier message until the frequency is replaced
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    And the modifiers of "r" are set to "FD1"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    When modifier "nd2" is appended to "r"
    And the modifiers of "r" are set to "unknown"
    Then the Perl object error of "r" is "[modifiers] Invalid modifier: unknown"
    When the modifiers of "r" are set to "BD1"
    Then the Perl object error of "r" is "[modifiers] Invalid modifier: unknown"
    When the frequency of "r" is set to "0:0:0:1:0:0:0"
    Then the Perl object error of "r" is ""

  Scenario Outline: Perl explains a refused lookup for <case>
    Given recurrence "r" has frequency "<text>"
    And the lower bound of "r" is set to "<lower>"
    And the upper bound of "r" is set to "<upper>"
    When "r" moves to the next event
    Then the Perl lookup error is "<lookup>"

    Examples:
      | case                   | text           | lower               | upper               | lookup                |
      | reversed bounds        | 0:0:0:1:0:0:0  | 2040-04-15 00:00:00 | 2040-04-13 00:00:00 | Range invalid         |
      | no match in the window | 0:1*0:31:0:0:0 | 2040-04-01 00:00:00 | 2040-04-30 23:59:59 | Not found             |

  @RECUR-BIND-NOT-FOUND
  Scenario: Perl reports a window without a match as not found
    Given recurrence "r" has frequency "0:1*0:31:0:0:0"
    And the anchor of "r" is set to "2040-04-13 12:34:56"
    And the lower bound of "r" is set to "2040-04-01 00:00:00"
    And the upper bound of "r" is set to "2040-04-30 23:59:59"
    When "r" moves to the next event
    Then the Perl lookup error is "Not found"

  @RECUR-BIND-INCOMPLETE
  Scenario: Perl reports missing information as an incomplete recurrence
    Given recurrence "r" has frequency "0:0:0:1:0:0:0"
    When "r" is asked for event 0
    Then the Perl lookup error is "Incomplete recurrence"

  @RECUR-BIND-ATTEMPT-LIMIT
  Scenario: Perl records the attempt limit on enumeration
    Given the setting "maximum attempts" is "3"
    And recurrence "r" has frequency "1*2:0:30:0:0:0"
    And the anchor of "r" is set to "2040-02-01 00:00:00"
    When "r" is enumerated from "2040-01-01 00:00:00" through "2040-12-31 00:00:00"
    Then the Perl enumeration error is "[_locate_n] Unable to find an interval in 3 attempts"

  Scenario Outline: Perl names the rejected serialized recurrence <case>
    Given recurrence "r" is created
    When "r" is parsed from "<text>"
    Then the Perl object error of "r" is "<error>"

    Examples:
      | case             | text                                                                                  | error                                    |
      | too many parts   | 0:0:0:1:0:0:0*FD1*2040-04-13 12:34:56*2040-04-13 00:00:00*2040-04-15 23:59:59*0*extra | [parse] String contains invalid elements |
      | not a recurrence | not a recurrence                                                                      | [parse] Invalid frequency string         |
      | bad modifier     | 0:0:0:1:0:0:0*zz                                                                      | [modifiers] Invalid modifier: zz         |
      | bad anchor       | 0:0:0:1:0:0:0**junk                                                                   | [base] Invalid date string               |
      | bad lower bound  | 0:0:0:1:0:0:0***junk*2040-04-15 23:59:59                                              | [start] Invalid date string              |
      | bad upper bound  | 0:0:0:1:0:0:0***2040-04-13 00:00:00*junk                                              | [end] Invalid date string                |

  @RECUR-BIND-PARSE-EXTRA
  Scenario: Perl names unknown extra parse arguments
    Given recurrence "r" is created
    When "r" is parsed from "0:0:0:1:0:0:0" with arguments "null, 2040-04-13 12:34:56, 2040-04-13 00:00:00, 2040-04-15 23:59:59, 1"
    Then the Perl object error of "r" is "[parse] Unknown arguments"

  @RECUR-PARSE-TEXT-SECOND-ARGUMENT @compatibility @disputed
  Scenario: Perl reports a text modifier argument that is a date
    Given recurrence "r" is created
    When "r" is parsed from "0:0:0:1:0:0:0" with arguments "2040-04-13 12:34:56"
    Then the Perl object error of "r" is "[modifiers] Invalid modifier: 2040-04-13 12:34:56"
    When "r" is asked for event 0
    Then the Perl lookup error is "Invalid recurrence"

  @RECUR-BIND-NEGATIVE-CLAMP @disputed
  Scenario: A negative index landing on a missing month end warns and yields nothing
    Given recurrence "r" has frequency "0:1:0:0:0:0:0"
    And the anchor of "r" is set to "2040-03-31 12:00:00"
    When "r" is asked for event -1
    Then no event is returned
    And Perl warns "Use of uninitialized value"

  @RECUR-BIND-NEGATIVE-LEAP @disputed
  Scenario: A negative index landing on a missing leap day warns and yields nothing
    Given recurrence "r" has frequency "1:0:0:0:0:0:0"
    And the anchor of "r" is set to "2040-02-29 10:00:00"
    When "r" is asked for event -1
    Then no event is returned
    And Perl warns "Use of uninitialized value"

  @RECUR-BIND-DM5-DEPRECATED
  Scenario: The legacy function announces its deprecation
    When the legacy recurrence function describes "0:0:0:1:0:0:0"
    Then Perl warns "Date::Manip::DM5 is deprecated"

  @RECUR-BIND-DM6-SILENT
  Scenario: The current function is silent
    When the current recurrence function describes "0:0:0:1:0:0:0"
    Then Perl warns nothing
