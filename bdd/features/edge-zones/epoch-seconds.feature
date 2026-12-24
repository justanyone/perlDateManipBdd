@edge-zones
Feature: Seconds since 1970 in many zones
  The count starts at 1970-01-01 00:00:00 universal time and has no leap seconds.

  Scenario Outline: The epoch second of a local clock [<case>]
    Given the date "<date> <zone>"
    Then the epoch second of the date is "<seconds>"

    Examples:
      | case        | date                | zone             | seconds      |
      | ZON-EPO-001 | 1970-01-01 00:00:00 | Etc/UTC          | 0            |
      | ZON-EPO-002 | 1969-12-31 23:59:59 | Etc/UTC          | -1           |
      | ZON-EPO-003 | 1970-01-01 00:00:00 | Europe/London    | -3600        |
      | ZON-EPO-004 | 1970-01-01 05:30:00 | Asia/Kolkata     | 0            |
      | ZON-EPO-005 | 1969-12-31 19:00:00 | America/New_York | 0            |
      | ZON-EPO-006 | 1901-12-13 20:45:52 | Etc/UTC          | -2147483648  |
      | ZON-EPO-007 | 1901-12-13 20:45:51 | Etc/UTC          | -2147483649  |
      | ZON-EPO-008 | 2038-01-19 03:14:07 | Etc/UTC          | 2147483647   |
      | ZON-EPO-009 | 2038-01-19 03:14:08 | Etc/UTC          | 2147483648   |
      | ZON-EPO-010 | 2106-02-07 06:28:15 | Etc/UTC          | 4294967295   |
      | ZON-EPO-011 | 2106-02-07 06:28:16 | Etc/UTC          | 4294967296   |
      | ZON-EPO-012 | 2016-12-31 23:59:59 | Etc/UTC          | 1483228799   |
      | ZON-EPO-013 | 2017-01-01 00:00:00 | Etc/UTC          | 1483228800   |
      | ZON-EPO-014 | 2000-02-29 12:00:00 | Pacific/Auckland | 951778800    |
      | ZON-EPO-015 | 2040-03-11 01:59:59 | America/New_York | 2215061999   |
      | ZON-EPO-016 | 2040-03-11 03:00:00 | America/New_York | 2215062000   |
      | ZON-EPO-017 | 2040-11-04 01:30:00 | America/New_York | 2235623400   |
      | ZON-EPO-018 | 2040-11-04 02:00:00 | America/New_York | 2235625200   |
      | ZON-EPO-019 | 1883-11-18 12:04:00 | America/New_York | -2717650560  |
      | ZON-EPO-020 | 1900-01-01 00:00:00 | Asia/Kolkata     | -2209008070  |
      | ZON-EPO-021 | 0001-01-02 00:00:00 | Etc/UTC          | -62135510400 |
      | ZON-EPO-022 | 9999-12-31 00:00:00 | Etc/UTC          | 253402214400 |
      | ZON-EPO-023 | 2011-12-31 00:00:00 | Pacific/Apia     | 1325239200   |
      | ZON-EPO-024 | 1582-10-10 00:00:00 | Etc/UTC          | -12219724800 |

  Scenario Outline: The local clock at an epoch second [<case>]
    Given the clock is "2040-02-28 10:20:30 <zone>"
    When the date is made from <seconds> epoch seconds
    Then the date is "<date>"
    And the epoch second of the date is "<again>"

    Examples:
      | case        | seconds      | zone              | date                | again        |
      | ZON-EPO-025 | 0            | Etc/UTC           | 1970-01-01 00:00:00 | 0            |
      | ZON-EPO-026 | -1           | Etc/UTC           | 1969-12-31 23:59:59 | -1           |
      | ZON-EPO-027 | 2147483647   | Etc/UTC           | 2038-01-19 03:14:07 | 2147483647   |
      | ZON-EPO-028 | 2147483648   | Etc/UTC           | 2038-01-19 03:14:08 | 2147483648   |
      | ZON-EPO-029 | -2147483649  | Etc/UTC           | 1901-12-13 20:45:51 | -2147483649  |
      | ZON-EPO-030 | 4294967296   | Etc/UTC           | 2106-02-07 06:28:16 | 4294967296   |
      | ZON-EPO-031 | 0            | America/New_York  | 1969-12-31 19:00:00 | 0            |
      | ZON-EPO-032 | -1           | America/New_York  | 1969-12-31 18:59:59 | -1           |
      | ZON-EPO-033 | 2147483647   | America/New_York  | 2038-01-18 22:14:07 | 2147483647   |
      | ZON-EPO-034 | 2147483648   | America/New_York  | 2038-01-18 22:14:08 | 2147483648   |
      | ZON-EPO-035 | -2147483649  | America/New_York  | 1901-12-13 15:45:51 | -2147483649  |
      | ZON-EPO-036 | 4294967296   | America/New_York  | 2106-02-07 01:28:16 | 4294967296   |
      | ZON-EPO-037 | 0            | Asia/Kolkata      | 1970-01-01 05:30:00 | 0            |
      | ZON-EPO-038 | -1           | Asia/Kolkata      | 1970-01-01 05:29:59 | -1           |
      | ZON-EPO-039 | 2147483647   | Asia/Kolkata      | 2038-01-19 08:44:07 | 2147483647   |
      | ZON-EPO-040 | 2147483648   | Asia/Kolkata      | 2038-01-19 08:44:08 | 2147483648   |
      | ZON-EPO-041 | -2147483649  | Asia/Kolkata      | 1901-12-14 02:07:01 | -2147483649  |
      | ZON-EPO-042 | 4294967296   | Asia/Kolkata      | 2106-02-07 11:58:16 | 4294967296   |
      | ZON-EPO-043 | 0            | Pacific/Apia      | 1969-12-31 13:00:00 | 0            |
      | ZON-EPO-044 | -1           | Pacific/Apia      | 1969-12-31 12:59:59 | -1           |
      | ZON-EPO-045 | 2147483647   | Pacific/Apia      | 2038-01-19 16:14:07 | 2147483647   |
      | ZON-EPO-046 | 2147483648   | Pacific/Apia      | 2038-01-19 16:14:08 | 2147483648   |
      | ZON-EPO-047 | -2147483649  | Pacific/Apia      | 1901-12-13 09:18:55 | -2147483649  |
      | ZON-EPO-048 | 4294967296   | Pacific/Apia      | 2106-02-07 19:28:16 | 4294967296   |
      | ZON-EPO-049 | 2235621600   | America/New_York  | 2040-11-04 01:00:00 | 2235621600   |
      | ZON-EPO-050 | 2235623400   | America/New_York  | 2040-11-04 01:30:00 | 2235623400   |
      | ZON-EPO-051 | 2215061999   | America/New_York  | 2040-03-11 01:59:59 | 2215061999   |
      | ZON-EPO-052 | 2215062000   | America/New_York  | 2040-03-11 03:00:00 | 2215062000   |
      | ZON-EPO-053 | 1325239199   | Pacific/Apia      | 2011-12-29 23:59:59 | 1325239199   |
      | ZON-EPO-054 | 1325239200   | Pacific/Apia      | 2011-12-31 00:00:00 | 1325239200   |
      | ZON-EPO-055 | 253402214400 | Etc/UTC           | 9999-12-31 00:00:00 | 253402214400 |
      | ZON-EPO-056 | -62135510400 | Etc/UTC           | 0001-01-02 00:00:00 | -62135510400 |
      | ZON-EPO-057 | 1518919200   | America/Sao_Paulo | 2018-02-17 23:00:00 | 1518919200   |
      | ZON-EPO-058 | 1541300399   | America/Sao_Paulo | 2018-11-03 23:59:59 | 1541300399   |
      | ZON-EPO-059 | 1541300400   | America/Sao_Paulo | 2018-11-04 01:00:00 | 1541300400   |
      | ZON-EPO-060 | 2216249999   | Antarctica/Troll  | 2040-03-25 00:59:59 | 2216249999   |
      | ZON-EPO-061 | 2216250000   | Antarctica/Troll  | 2040-03-25 03:00:00 | 2216250000   |
      | ZON-EPO-062 | 2234998800   | Antarctica/Troll  | 2040-10-28 01:00:00 | 2234998800   |
      | ZON-EPO-063 | 1439564399   | Asia/Pyongyang    | 2015-08-14 23:59:59 | 1439564399   |
      | ZON-EPO-064 | 1525445999   | Asia/Pyongyang    | 2018-05-04 23:29:59 | 1525445999   |
      | ZON-EPO-065 | 1525446000   | Asia/Pyongyang    | 2018-05-05 00:00:00 | 1525446000   |

  @suspected-bug
  Scenario Outline: The local clock at an epoch second: differs from the independent answer [<case>]
    Given the clock is "2040-02-28 10:20:30 <zone>"
    When the date is made from <seconds> epoch seconds
    Then the date is "<date>"
    And the epoch second of the date is "<again>"

    Examples:
      | case        | seconds    | zone              | date                | again      | independent again |
      | ZON-EPO-066 | 2235619800 | America/New_York  | 2040-11-04 01:30:00 | 2235623400 | 2235619800        |
      | ZON-EPO-067 | 2235621599 | America/New_York  | 2040-11-04 01:59:59 | 2235625199 | 2235621599        |
      | ZON-EPO-068 | 1518919199 | America/Sao_Paulo | 2018-02-17 23:59:59 | 1518922799 | 1518919199        |
      | ZON-EPO-069 | 2234998799 | Antarctica/Troll  | 2040-10-28 02:59:59 | 2235005999 | 2234998799        |
      | ZON-EPO-070 | 1439564400 | Asia/Pyongyang    | 2015-08-14 23:30:00 | 1439562600 | 1439564400        |
