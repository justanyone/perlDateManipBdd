@portable @configuration @legacy-language-profile @reference-observed
Feature: Every setting of the older backend
  Answers are written as the older backend returns them.

  Background:
    Given the older backend starts from the fixed reference time 2040-02-28 10:20:30 UTC

  Scenario Outline: A setting is accepted and the probe queries answer
    When I initialise the older backend with "<setting>"
    Then the older backend answers:
      | query | answer |
      | ["parse","today"] | "<today>" |
      | ["parse","04/05/39"] | "<short year>" |
      | ["duration","in 2 days"] | "<two days>" |
      | ["format","2040010100:00:00","%U %W"] | "<weeks>" |
      | ["workday","2040030213:00",1] | <friday> |
      | ["calculate","today","+ 1 business day"] | "<next>" |

    Examples:
      | setting | today | short year | two days | weeks | friday | next |
      | PathSep=: | 2040022810:20:30 | 2039040500:00:00 | +0:0:0:2:0:0:0 | 01 52 | 1 | 2040022910:20:30 |
      | ConvTZ=IGNORE | 2040022810:20:30 | 2039040500:00:00 | +0:0:0:2:0:0:0 | 01 52 | 1 | 2040022910:20:30 |
      | Internal=1 | 20400228102030 | 20390405000000 | +0:0:0:2:0:0:0 | 01 52 | 1 | 20400229102030 |
      | DeltaSigns=1 | 2040022810:20:30 | 2039040500:00:00 | +0:+0:+0:+2:+0:+0:+0 | 01 52 | 1 | 2040022910:20:30 |
      | Jan1Week1=1 | 2040022810:20:30 | 2039040500:00:00 | +0:0:0:2:0:0:0 | 01 01 | 1 | 2040022910:20:30 |
      | YYtoYYYY=c19 | 2040022810:20:30 | 1939040500:00:00 | +0:0:0:2:0:0:0 | 01 52 | 1 | 2040022910:20:30 |
      | UpdateCurrTZ=1 | 2040022810:20:30 | 2039040500:00:00 | +0:0:0:2:0:0:0 | 01 52 | 1 | 2040022910:20:30 |
      | IntCharSet=1 | 2040022810:20:30 | 2039040500:00:00 | +0:0:0:2:0:0:0 | 01 52 | 1 | 2040022910:20:30 |
      | TomorrowFirst=0 | 2040022810:20:30 | 2039040500:00:00 | +0:0:0:2:0:0:0 | 01 52 | 1 | 2040022910:20:30 |
      | TodayIsMidnight=1 | 2040022800:00:00 | 2039040500:00:00 | +0:0:0:2:0:0:0 | 01 52 | 1 | 2040022908:00:00 |
      | WorkDay24Hr=1 | 2040022810:20:30 | 2039040500:00:00 | +0:0:0:2:0:0:0 | 01 52 | 1 | 2040022910:20:30 |
      | WorkDayEnd=12:00 | 2040022810:20:30 | 2039040500:00:00 | +0:0:0:2:0:0:0 | 01 52 | 0 | 2040022910:20:30 |
      | EraseHolidays=1 | 2040022810:20:30 | 2039040500:00:00 | +0:0:0:2:0:0:0 | 01 52 | 1 | 2040022910:20:30 |
      | FirstDay=7 | 2040022810:20:30 | 2039040500:00:00 | +0:0:0:2:0:0:0 | 01 52 | 1 | 2040022910:20:30 |

  Scenario Outline: An unusable setting stops the older backend
    When I initialise the older backend with "<setting>"
    Then the older backend refuses to start with "<message>"

    Examples:
      | setting | message |
      | Nope=1 | ERROR: Unknown configuration variable Nope in Date::Manip. |
      | FirstDay=8 | ERROR: Unknown FirstDay in Date::Manip. |
      | WorkWeekBeg=0 | ERROR: Unknown WorkWeekBeg in Date::Manip. |
      | WorkWeekEnd=9 | ERROR: Unknown WorkWeekEnd in Date::Manip. |
      | WorkWeekBeg=6 | ERROR: Invalid WorkWeek in Date::Manip. |
      | Language=Klingon | ERROR: Unknown language in Date::Manip. |

  Scenario: The version of the older backend
    Then the older backend answers:
      | query | answer |
      | ["version"] | "5.66" |

  Scenario: Global and personal files are both read
    Given global configuration files are not ignored
    And the file "global.cnf" holds the lines:
      """
      # comment

      DateFormat=non-US
      *Holiday
      January 2 2040 = Founders Day
      *Events
      2040-04-10 = Picnic
      """
    And the file "sub/own.cnf" holds the lines:
      """
      *Holiday
      March 5 2040 = Sample Fair
      """
    When I initialise the older backend with "GlobalCnf=global.cnf"
    And I initialise the older backend with "PersonalCnf=own.cnf"
    And I initialise the older backend with "PersonalCnfPath=sub:."
    Then the older backend answers:
      | query | answer |
      | ["parse","04/05/2040"] | "2040050400:00:00" |
      | ["holiday","2040010200:00"] | "Founders Day" |
      | ["holiday","2040030500:00"] | "Sample Fair" |

  Scenario Outline: A personal file is searched along the path
    Given the file "me.cnf" holds the lines:
      """
      DateFormat=non-US
      """
    When I initialise the older backend with "PathSep=<separator>"
    And I initialise the older backend with "PersonalCnf=me.cnf"
    And I initialise the older backend with "PersonalCnfPath=<path>"
    Then the older backend answers:
      | query | answer |
      | ["parse","04/05/2040"] | "<parsed>" |

    Examples:
      | separator | path | parsed |
      | : | . | 2040050400:00:00 |
      | ; | nowhere;. | 2040050400:00:00 |
      | : | missing | 2040040500:00:00 |

  Scenario: An explicit setting overrides the same setting in a file
    Given the file "me.cnf" holds the lines:
      """
      DateFormat=non-US
      """
    When I initialise the older backend with "PersonalCnf=me.cnf"
    And I initialise the older backend with "PersonalCnfPath=."
    And I initialise the older backend with "DateFormat=US"
    Then the older backend answers:
      | query | answer |
      | ["parse","04/05/2040"] | "2040040500:00:00" |

  Scenario: An ignored global file has no effect
    Given the file "global.cnf" holds the lines:
      """
      DateFormat=non-US
      """
    When I initialise the older backend with "GlobalCnf=global.cnf"
    Then the older backend answers:
      | query | answer |
      | ["parse","04/05/2040"] | "2040040500:00:00" |

  Scenario Outline: A bad line in a file of the older backend stops it
    Given global configuration files are not ignored
    And the file "global.cnf" holds the lines:
      """
      <line one>
      <line two>
      """
    When I initialise the older backend with "GlobalCnf=global.cnf"
    Then the older backend refuses to start with "<message>"

    Examples:
      | line one | line two | message |
      | junk |  | ERROR: invalid Date::Manip config file line. |
      | *Holiday | junk | ERROR: invalid Date::Manip config file line. |
      | *Events | junk | ERROR: invalid Date::Manip config file line. |
      | Nope=1 |  | ERROR: Unknown configuration variable Nope in Date::Manip. |

  Scenario: Holidays of the older backend can be erased
    Given global configuration files are not ignored
    And the file "global.cnf" holds the lines:
      """
      *Holiday
      January 2 2040 = Founders Day
      """
    When I initialise the older backend with "GlobalCnf=global.cnf"
    Then the older backend answers:
      | query | answer |
      | ["holiday","2040010200:00"] | "Founders Day" |
      | ["erase-holidays"] | "erased" |
      | ["holiday","2040010200:00"] | null |

  Scenario: The older backend lists its settings
    Then the older backend answers:
      | query | answer |
      | ["settings","DateFormat","FirstDay","Language"] | ["IgnoreGlobalCnf=1", "GlobalCnf=", "PersonalCnf=.DateManip.cnf", "PersonalCnfPath=.:~", "DateFormat=US", "FirstDay=1", "Language=English"] |

  Scenario Outline: Week-numbered input of the older backend
    Then the older backend answers:
      | query | answer |
      | ["parse","<text>"] | "<parsed>" |

    Examples:
      | text | parsed |
      | 2040-W22-1 | 2040052800:00:00 |
      | 2040W22 | 2040052800:00:00 |
      | 2040-W00-1 | 2039122600:00:00 |
      | 2040-W22 | 2040052800:00:00 |
      | sunday week 1 2040 | 2040010800:00:00 |
      | monday week 53 2040 | 2040123100:00:00 |
      | monday week 22 | 2040052800:00:00 |
      | monday 2nd week in 2040 | 2040010900:00:00 |

  @observed-compatibility @disputed
  Scenario Outline: An impossible week or day number gives the current day
    Then the older backend answers:
      | query | answer |
      | ["parse","<text>"] | "2040022800:00:00" |

    Examples:
      | text |
      | 2040-W54-1 |
      | 2040-W22-9 |

  Scenario Outline: A work day whose limits are not whole hours apart
    When I initialise the older backend with "WorkDayBeg=<begin>"
    And I initialise the older backend with "WorkDayEnd=<end>"
    Then the older backend answers:
      | query | answer |
      | ["calculate","2040010916:30:00","+1 business hour"] | "<sum>" |

    Examples:
      | begin | end | sum |
      | 08:45 | 17:15 | 2040011009:00:00 |

  Scenario: Command-style settings are accepted inside a file
    Given global configuration files are not ignored
    And the file "global.cnf" holds the lines:
      """
      PathSep=:
      PersonalCnf=none.cnf
      PersonalCnfPath=.
      EraseHolidays=1
      IgnoreGlobalCnf=1
      GlobalCnf=other.cnf
      Debug=
      *Events
      2040-04-10 = Picnic
      """
    When I initialise the older backend with "GlobalCnf=global.cnf"
    Then the older backend answers:
      | query | answer |
      | ["parse","04/05/2040"] | "2040040500:00:00" |

  Scenario: An unusable fixed clock leaves the older backend on the system clock
    When I initialise the older backend with "ForceDate=bad"
    Then the older backend answers:
      | query | answer |
      | ["parse","1/9/2040"] | "2040010900:00:00" |
      | ["week",1,9,40,1] | 2 |
