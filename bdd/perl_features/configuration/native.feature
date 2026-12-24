@reference-dm700 @configuration @source-binding @perl-binding @excluded-from-portable-handoff
Feature: Preserve native configuration binding diagnostics
  This exact warning is reference-binding evidence and is not a portable requirement.

  Scenario Outline: Preserve the native deprecated-setting warning
    Given native profile <native profile> and request <request>
    When the public configuration request is executed
    Then the exact native warning sequence is <native warnings>

    Examples:
      | binding case | native profile | request | native warnings |
      | CFG-DM6-JAN1WEEK1 | oo | {"settings":[["Jan1Week1","1"]],"read":["jan1week1"]} | ["WARNING: the jan1week1 Date::Manip config variable is deprecated\\n         and will be removed in version 7.00.  Please use\\n         the Week1ofYear config variable instead.\\n at <lib>/Date/Manip/Obj.pm line 286.\\n"] |

  Scenario Outline: Preserve the wording of one diagnostic
    Given native configuration profile <profile> and request <request>
    When the native configuration request is executed
    Then one native warning contains the text <text>

    Examples:
      | binding case | profile | request | text |
      | CFG-DM6-CONFIGFILE-MISSING | current-object | {"settings":[{"name":"ConfigFile","value":{"type":"text","value":"/tmp/date-manip-no-such-config"}}],"read_names":["configfile"]} | "/tmp/date-manip-no-such-config" |
      | CFG-DM6-ENCODING-INVALID | current-object | {"settings":[{"name":"Encoding","value":{"type":"text","value":"not-an-encoding"}}],"read_names":["encoding"]} | "invalid: Encoding: not-an-encoding" |
      | CFG-DM6-WEEK1-INVALID | current-object | {"settings":[{"name":"Week1ofYear","value":{"type":"text","value":"dow9"}}],"read_names":["week1ofyear"]} | "invalid: Week1ofYear: dow9" |
      | CFG-DM6-YYTOYYYY | current-object | {"settings":[{"name":"YYtoYYYY","value":{"type":"text","value":"C##"}}],"read_names":["yytoyyyy"]} | "invalid: YYtoYYYY: c##" |
      | CFG-DM6-WORKDAY-INVALID | current-object | {"settings":[{"name":"WorkDayBeg","value":{"type":"text","value":"18:00"}},{"name":"WorkDayEnd","value":{"type":"text","value":"17:00"}}],"read_names":["workdaybeg","workdayend"]} | "WorkDayBeg not before WorkDayEnd" |
      | CFG-DM6-TZ-INVALID | current-object | {"settings":[{"name":"TZ","value":{"type":"text","value":"No/Such_Zone"}}],"read_names":["tz"]} | "invalid zone in SetDate" |

  Scenario: Preserve the native wording of a rejected date
    When the native object parses "not a valid date phrase"
    Then the native error text is "[parse] Invalid date string"

  @perl-binding @excluded-from-portable-handoff
  Scenario: Tracing in the older backend prints the routines it enters
    Given the older backend starts from the fixed reference time 2040-02-28 10:20:30 UTC
    Then the older backend answers:
      | query | answer |
      | ["trace","2040-03-04","Date_Init","Date_WeekOfYear"] | ["2040030400:00:00", "Date_Init", "Date_WeekOfYear"] |
