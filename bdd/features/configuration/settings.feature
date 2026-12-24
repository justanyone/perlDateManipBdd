@portable @configuration @reference-observed
Feature: Every configuration setting on one reused context
  Each scenario starts a fresh context, applies the named settings in order and
  observes what they change.

  Background:
    Given a configuration context with the fixed reference time 2040-02-28 10:20:30 UTC

  Scenario: The full list of setting names
    Then the list of setting names is ["dateformat","defaults","defaulttime","eraseevents","eraseholidays","firstday","forcedate","format_mmmyyyy","jan1week1","language","maxrecurattempts","periodtimesep","printable","recurrange","setdate","tomorrowfirst","tz","use_posix_printf","week1ofyear","workday24hr","workdaybeg","workdayend","workweekbeg","workweekend","yytoyyyy"]

  Scenario: Several settings are read at once and names ignore letter case
    Then reading settings ["FIRSTDAY","Week1ofYear","DateFormat"] gives [1,"jan4","US"]

  Scenario Outline: A setting that was not changed reads its default
    Then setting "<name>" reads "<value>"

    Examples:
      | name | value |
      | DefaultTime | midnight |
      | DateFormat | US |
      | FirstDay | 1 |
      | Week1ofYear | jan4 |
      | WorkWeekBeg | 1 |
      | WorkWeekEnd | 5 |
      | WorkDay24Hr | 0 |
      | WorkDayBeg | 08:00:00 |
      | WorkDayEnd | 17:00:00 |
      | YYtoYYYY | 89 |
      | Printable | 0 |
      | TomorrowFirst | 1 |
      | RecurRange | none |
      | MaxRecurAttempts | 100 |
      | PeriodTimeSep | 0 |
      | Format_MMMYYYY |  |
      | Use_POSIX_Printf | 0 |

  Scenario: An unknown setting is reported and nothing else changes
    When I set "NoSuchSetting" to "1"
    Then the setting is rejected as "unknown-setting"
    And setting "DateFormat" reads "US"

  Scenario: The placeholder setting is silently accepted
    When I set "ignore" to "anything"
    Then the setting is accepted

  @observed-compatibility
  Scenario Outline: Numeric date order is month first only for the exact value US
    When I set "DateFormat" to "<value>"
    Then the setting is accepted
    And setting "DateFormat" reads "<value>"
    And parsing "04/05/2040" gives "<parsed>"

    Examples:
      | value | parsed |
      | US | 2040-04-05 00:00:00 |
      | non-US | 2040-05-04 00:00:00 |
      | us | 2040-05-04 00:00:00 |
      | nonsense | 2040-05-04 00:00:00 |
      |  | 2040-05-04 00:00:00 |

  Scenario: A setting changed twice keeps the latest value
    When I set "DateFormat" to "non-US"
    And I set "DateFormat" to "US"
    Then parsing "04/05/2040" gives "2040-04-05 00:00:00"

  Scenario: Resetting to defaults undoes earlier changes
    When I set "DateFormat" to "non-US"
    And I set "FirstDay" to "7"
    And I set "Defaults" to "1"
    Then the setting is accepted
    And reading settings ["DateFormat","FirstDay","Language"] gives ["US",1,"english"]
    And formatting "now" with "%Y-%m-%d %H:%M:%S" gives "2040-02-28 10:20:30"

  Scenario Outline: Selecting the text encoding
    When I set "Encoding" to "<value>"
    Then the setting is accepted

    Examples:
      | value |
      |  |
      | UTF-8 |
      | iso-8859-1 |
      | UTF-8,UTF-8 |
      | UTF-8, |
      | ,UTF-8 |
      | , |

  Scenario Outline: An unknown encoding on either side is rejected
    When I set "Encoding" to "iso-8859-1"
    And I set "Encoding" to "<value>"
    Then the setting is rejected as "invalid-setting"
    And setting "Encoding" reads "iso-8859-1"

    Examples:
      | value |
      | bogus |
      | bogus,UTF-8 |
      | UTF-8,bogus |

  Scenario: An unknown language leaves the current one active
    When I set "Language" to "klingon"
    Then the setting is rejected as "invalid-language"
    And setting "Language" reads "English"
    And parsing "3 March 2040" gives "2040-03-03 00:00:00"

  Scenario: Switching language and back
    When I set "Language" to "FR"
    Then setting "Language" reads "FR"
    And parsing "3 mars 2040" gives "2040-03-03 00:00:00"
    When I set "language" to "english"
    Then parsing "3 mars 2040" is rejected
    And parsing "3 March 2040" gives "2040-03-03 00:00:00"

  Scenario Outline: The first day of the week accepts 1 through 7
    When I set "FirstDay" to "<value>"
    Then the setting is accepted
    And setting "FirstDay" reads "<value>"

    Examples:
      | value |
      | 1 |
      | 2 |
      | 3 |
      | 4 |
      | 5 |
      | 6 |
      | 7 |

  Scenario Outline: A first day outside 1 through 7 is rejected
    When I set "FirstDay" to "<value>"
    Then the setting is rejected as "invalid-setting"
    And setting "FirstDay" reads "1"

    Examples:
      | value |
      | 0 |
      | 8 |
      | x |

  Scenario Outline: The week-one rule accepts every supported form
    When I set "Week1ofYear" to "<value>"
    Then the setting is accepted
    And setting "Week1ofYear" reads "<value>"

    Examples:
      | value |
      | jan1 |
      | JAN7 |
      | dow1 |
      | DOW4 |
      | dow7 |
      | firstday |
      | FirstDay |

  Scenario Outline: An unsupported week-one rule is rejected
    When I set "Week1ofYear" to "<value>"
    Then the setting is rejected as "invalid-setting"
    And setting "Week1ofYear" reads "jan4"

    Examples:
      | value |
      | jan |
      | jan0 |
      | jan8 |
      | dow0 |
      | dow8 |
      | first |

  @observed-compatibility
  Scenario Outline: The deprecated January-first flag chooses a week-one rule
    When I set "Jan1Week1" to "<value>"
    Then the setting is rejected as "deprecated-setting"
    And setting "Week1ofYear" reads "<rule>"
    And setting "Jan1Week1" reads ""

    Examples:
      | value | rule |
      | 0 | jan4 |
      | 1 | jan1 |

  Scenario Outline: The stored value layout follows the Printable setting
    When I set "Printable" to "<value>"
    Then the stored value of "2040-04-05 06:07:08" is "<stored>"

    Examples:
      | value | stored |
      | 0 | 2040040506:07:08 |
      | 1 | 20400405060708 |
      | 2 | 2040-04-05-06:07:08 |

  @observed-compatibility
  Scenario Outline: An unrecognised Printable value is accepted and behaves as zero
    When I set "Printable" to "<value>"
    Then the setting is accepted
    And the stored value of "2040-04-05 06:07:08" is "2040040506:07:08"

    Examples:
      | value |
      | x |
      |  |

  Scenario Outline: Work week limits accept integers in range
    When I set "WorkWeekEnd" to "<end>"
    And I set "WorkWeekBeg" to "<begin>"
    Then the setting is accepted
    And setting "WorkWeekBeg" reads "<begin>"
    And setting "WorkWeekEnd" reads "<end>"

    Examples:
      | begin | end |
      | 1 | 7 |
      | 6 | 7 |
      | +2 | 6 |

  Scenario Outline: A work week limit outside 1 through 7 is rejected
    When I set "<name>" to "<value>"
    Then the setting is rejected as "invalid-setting"
    And reading settings ["WorkWeekBeg","WorkWeekEnd"] gives [1,5]

    Examples:
      | name | value |
      | WorkWeekBeg | 0 |
      | WorkWeekBeg | 8 |
      | WorkWeekBeg | 1.5 |
      | WorkWeekBeg | x |
      | WorkWeekBeg | 5 |
      | WorkWeekEnd | 0 |
      | WorkWeekEnd | 8 |
      | WorkWeekEnd | 1 |
      | WorkWeekEnd | x |

  Scenario: The work week decides which days are business days
    When I set "WorkWeekEnd" to "7"
    And I set "WorkWeekBeg" to "6"
    Then "2040-03-03" is a business day
    And "2040-03-02" is not a business day

  Scenario Outline: Work day limits accept several time forms
    When I set "WorkDayBeg" to "<begin>"
    And I set "WorkDayEnd" to "<end>"
    Then the setting is accepted
    And reading settings ["WorkDayBeg","WorkDayEnd"] gives ["<read begin>","<read end>"]

    Examples:
      | begin | end | read begin | read end |
      | 8 | 173000 | 08:00:00 | 17:30:00 |
      | 09:30 | 1630 | 09:30:00 | 16:30:00 |
      | 07:15:30 | 18 | 07:15:30 | 18:00:00 |

  Scenario Outline: An unusable work day limit is rejected
    When I set "<name>" to "<value>"
    Then the setting is rejected as "invalid-setting"
    And reading settings ["WorkDayBeg","WorkDayEnd"] gives ["08:00:00","17:00:00"]

    Examples:
      | name | value |
      | WorkDayBeg | 25:00 |
      | WorkDayBeg | noon |
      | WorkDayEnd | 7:00 |
      | WorkDayEnd | later |

  Scenario: Work day limits decide the business hours
    When I set "WorkDayBeg" to "09:30"
    And I set "WorkDayEnd" to "1630"
    Then "2040-03-01 12:00:00" is inside business hours
    And "2040-03-01 09:00:00" is not inside business hours
    And "2040-03-01 16:45:00" is not inside business hours

  @observed-compatibility
  Scenario: Turning the 24-hour work day off keeps the widened limits
    When I set "WorkDay24Hr" to "1"
    Then reading settings ["WorkDay24Hr","WorkDayBeg","WorkDayEnd"] gives ["1","00:00:00","24:00:00"]
    When I set "WorkDay24Hr" to "0"
    Then reading settings ["WorkDay24Hr","WorkDayBeg","WorkDayEnd"] gives ["0","00:00:00","24:00:00"]
    When I set "WorkDayBeg" to "10:00"
    Then reading settings ["WorkDay24Hr","WorkDayBeg","WorkDayEnd"] gives [0,"10:00:00","24:00:00"]

  Scenario Outline: Two-digit years follow the YYtoYYYY setting
    When I set "YYtoYYYY" to "<value>"
    Then the setting is accepted
    And parsing "1/1/39" gives "<y39>-01-01 00:00:00"
    And parsing "1/1/41" gives "<y41>-01-01 00:00:00"
    And parsing "1/1/90" gives "<y90>-01-01 00:00:00"

    Examples:
      | value | y39 | y41 | y90 |
      | 0 | 2139 | 2041 | 2090 |
      | 50 | 2039 | 2041 | 1990 |
      | 89 | 2039 | 2041 | 1990 |
      | 99 | 2039 | 1941 | 1990 |
      | c | 2039 | 2041 | 2090 |
      | C | 2039 | 2041 | 2090 |
      | c19 | 1939 | 1941 | 1990 |
      | C20 | 2039 | 2041 | 2090 |
      | c1950 | 2039 | 2041 | 1990 |

  Scenario Outline: A malformed YYtoYYYY value is rejected
    When I set "YYtoYYYY" to "<value>"
    Then the setting is rejected as "invalid-setting"
    And setting "YYtoYYYY" reads "89"

    Examples:
      | value |
      | x |
      | -1 |
      | c1 |
      | c123 |

  Scenario Outline: A month and year are completed according to Format_MMMYYYY
    When I set "Format_MMMYYYY" to "<value>"
    Then the setting is accepted
    And parsing "Jun 2040" gives "<parsed>"

    Examples:
      | value | parsed |
      |  | 2040-06-20 00:00:00 |
      | first | 2040-06-01 00:00:00 |
      | last | 2040-06-30 23:59:59 |
      | LAST | 2040-06-30 23:59:59 |

  Scenario: The month-slash-year form needs Format_MMMYYYY
    Then parsing "June/2040" is rejected
    When I set "Format_MMMYYYY" to "first"
    Then parsing "June/2040" gives "2040-06-01 00:00:00"

  Scenario: An unsupported Format_MMMYYYY value is rejected
    When I set "Format_MMMYYYY" to "middle"
    Then the setting is rejected as "invalid-setting"
    And setting "Format_MMMYYYY" reads ""

  Scenario Outline: The default time fills a date written without a clock
    When I set "DefaultTime" to "<value>"
    Then the setting is accepted
    And parsing "May 7 2040" gives "2040-05-07 <time>"
    And parsing "tomorrow" gives "2040-02-29 <time>"
    And parsing "2040-05-06" gives "2040-05-06 00:00:00"

    Examples:
      | value | time |
      | curr | 10:20:30 |
      | CURR | 10:20:30 |
      | midnight | 00:00:00 |

  Scenario: An unsupported default time is rejected
    When I set "DefaultTime" to "noon"
    Then the setting is rejected as "invalid-setting"
    And setting "DefaultTime" reads "midnight"

  Scenario: A period is a time separator only when enabled
    Then parsing "2040-05-06 13.14.15" is rejected
    When I set "PeriodTimeSep" to "1"
    Then parsing "2040-05-06 13.14.15" gives "2040-05-06 13:14:15"
    And parsing "2040-05-06 13:14:15" gives "2040-05-06 13:14:15"

  Scenario Outline: The formatting directive family follows Use_POSIX_Printf
    When I set "Use_POSIX_Printf" to "<value>"
    Then formatting "2040-01-01 00:00:00" with "%g/%y/%C/%U/%W/%l/%P" gives "<text>"

    Examples:
      | value | text |
      | 0 | Sun, 01 Jan 2040 00:00:00 UTC/40/Sun Jan  1 00:00:00 UTC 2040/01/52/Jan  1 00:00/2040010100:00:00 |
      | 1 | 39/40/20/01/52/12/am |

  Scenario Outline: Choosing which neighbour wins when both are equally near
    When I set "WorkWeekEnd" to "4"
    And I set "TomorrowFirst" to "<value>"
    Then the business day nearest to "2040-03-03 12:00:00" is "<nearest>"

    Examples:
      | value | nearest |
      | 1 | 2040-03-05 12:00:00 |
      | 0 | 2040-03-01 12:00:00 |

  Scenario Outline: The recurrence range supplies missing limits
    When I set "RecurRange" to "<value>"
    Then the setting is accepted
    And the recurrence "0:0:0:1*0:0:0" from "" to "" lists <dates>

    Examples:
      | value | dates |
      | day | ["2040-02-28 00:00:00"] |
      | week | ["2040-02-27 00:00:00","2040-02-28 00:00:00","2040-02-29 00:00:00","2040-03-01 00:00:00","2040-03-02 00:00:00","2040-03-03 00:00:00","2040-03-04 00:00:00"] |
      | none | [] |

  @observed-compatibility @disputed
  Scenario: A capitalised recurrence range is accepted but supplies no limits
    When I set "RecurRange" to "WEEK"
    Then the setting is accepted
    And the recurrence "0:0:0:1*0:0:0" from "" to "" lists []

  Scenario: An unsupported recurrence range is rejected
    When I set "RecurRange" to "decade"
    Then the setting is rejected as "invalid-setting"
    And setting "RecurRange" reads "none"

  Scenario: The recurrence attempt limit is stored
    When I set "MaxRecurAttempts" to "3"
    Then the setting is accepted
    And setting "MaxRecurAttempts" reads "3"

  Scenario Outline: Fixing the current moment
    When I set "ForceDate" to "<value>"
    Then the setting is accepted
    And reading settings ["ForceDate","SetDate"] gives [1,0]
    And formatting "now" with "%Y-%m-%d %H:%M:%S %Z %z" gives "<now>"

    Examples:
      | value | now |
      | 2041-06-15-08:09:10 | 2041-06-15 08:09:10 UTC +0000 |
      | 2041061508:09:10 | 2041-06-15 08:09:10 UTC +0000 |
      | 2041-06-15-08:09:10,America/New_York | 2041-06-15 08:09:10 EDT -0400 |
      | 2041061508:09:10,std,Europe/London | 2041-06-15 08:09:10 BST +0100 |
      | 2041-06-15-08:09:10,dst,America/New_York | 2041-06-15 08:09:10 EDT -0400 |
      | 2041-06-15-08:09:10,dstonly,America/New_York | 2041-06-15 08:09:10 EDT -0400 |

  Scenario: Returning to the system clock is accepted
    When I set "ForceDate" to "now"
    Then the setting is accepted

  Scenario Outline: An impossible fixed moment is rejected and the old one stays
    When I set "ForceDate" to "<value>"
    Then the setting is rejected as "<kind>"
    And formatting "now" with "%Y-%m-%d %H:%M:%S %Z" gives "2040-02-28 10:20:30 UTC"

    Examples:
      | value | kind |
      | garbage | invalid-setting |
      | 2041-06-15-08:09:10,Nowhere/Land | invalid-zone |
      | 2041-03-10-02:30:00,America/New_York | invalid-zone |
      | 2041-06-15-08:09:10,stdonly,America/New_York | invalid-zone |

  Scenario Outline: Setting a running clock in a chosen zone
    When I set "SetDate" to "<value>"
    Then the setting is accepted
    And reading settings ["ForceDate","SetDate"] gives [1,1]
    And formatting "now" with "%Z" gives "<zone>"

    Examples:
      | value | zone |
      | 2041-06-15-08:09:10,America/New_York | EDT |
      | zone,Asia/Tokyo | JST |
      | zone,std,Europe/Paris | CET |
      | now,Asia/Tokyo | JST |

  Scenario: A malformed running clock value is rejected
    When I set "SetDate" to "bogus"
    Then the setting is rejected as "invalid-setting"
    And formatting "now" with "%Z" gives "UTC"

  @observed-compatibility
  Scenario: The deprecated zone setting still selects a zone
    When I set "TZ" to "America/Chicago"
    Then the setting is rejected as "deprecated-setting"
    And formatting "now" with "%Z" gives "CST"

  Scenario: Holidays and events can be erased separately
    Given the file "extra.cnf" holds the lines:
      """
      *Holidays
      01/02/2040 = Founders Day
      *Events
      2040-04-10 = Picnic
      """
    When I set "ConfigFile" to "extra.cnf"
    Then the holiday names on "2040-01-02" are ["Founders Day"]
    And the event names on "2040-04-10" are ["Picnic"]
    When I set "EraseHolidays" to "1"
    Then the holiday names on "2040-01-02" are []
    And the event names on "2040-04-10" are ["Picnic"]
    When I set "EraseEvents" to "1"
    Then the event names on "2040-04-10" are []

  Scenario Outline: A running clock in a zone with a chosen daylight rule
    When I set "SetDate" to "<value>"
    Then the setting is accepted
    And setting "SetDate" reads "1"

    Examples:
      | value |
      | 2041-01-15-08:09:10,stdonly,America/New_York |
      | 2041-06-15-08:09:10,dst,Europe/Paris |

  Scenario Outline: A running clock that cannot exist in its zone is rejected
    When I set "SetDate" to "<value>"
    Then the setting is rejected as "invalid-zone"

    Examples:
      | value |
      | 2041-06-15-08:09:10,stdonly,Europe/Paris |
      | 2041-01-15-08:09:10,dstonly,America/New_York |
      | 2041-03-10-02:30:00,America/New_York |
      | zone,Nowhere/Land |
      | now,Nowhere/Land |
