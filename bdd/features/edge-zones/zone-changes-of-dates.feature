@edge-zones
Feature: Carry a date value from one zone to another
  The instant stays the same; only the local reading changes.

  Scenario Outline: The local reading in another zone [<case>]
    Given the date "<date> <from>"
    When I convert the date to "<to>"
    Then the date with its zone is "<reading>"

    Examples:
      | case        | date                | from                | to                  | reading                         |
      | ZON-CNV-001 | 2040-01-01 00:00:00 | Pacific/Kiritimati  | Pacific/Pago_Pago   | 2039-12-30 23:00:00 SST -1100   |
      | ZON-CNV-002 | 2039-12-31 23:59:59 | Pacific/Pago_Pago   | Pacific/Kiritimati  | 2040-01-02 00:59:59 +14 +1400   |
      | ZON-CNV-003 | 2040-02-29 00:15:00 | Asia/Kathmandu      | America/St_Johns    | 2040-02-28 15:00:00 NST -0330   |
      | ZON-CNV-004 | 2040-03-01 00:00:00 | Asia/Tokyo          | America/Los_Angeles | 2040-02-29 07:00:00 PST -0800   |
      | ZON-CNV-005 | 2039-03-01 00:00:00 | Asia/Tokyo          | America/Los_Angeles | 2039-02-28 07:00:00 PST -0800   |
      | ZON-CNV-006 | 2100-03-01 05:00:00 | Asia/Tokyo          | America/New_York    | 2100-02-28 15:00:00 EST -0500   |
      | ZON-CNV-007 | 2040-03-11 01:59:59 | America/New_York    | Europe/London       | 2040-03-11 06:59:59 GMT +0000   |
      | ZON-CNV-008 | 2040-03-11 03:00:00 | America/New_York    | Europe/London       | 2040-03-11 07:00:00 GMT +0000   |
      | ZON-CNV-009 | 2040-03-25 00:59:59 | Europe/London       | America/New_York    | 2040-03-24 20:59:59 EDT -0400   |
      | ZON-CNV-010 | 2040-03-25 02:00:00 | Europe/London       | America/New_York    | 2040-03-24 21:00:00 EDT -0400   |
      | ZON-CNV-011 | 2040-10-28 02:00:00 | Europe/London       | America/New_York    | 2040-10-27 22:00:00 EDT -0400   |
      | ZON-CNV-012 | 2040-11-04 00:59:59 | America/New_York    | Europe/Paris        | 2040-11-04 05:59:59 CET +0100   |
      | ZON-CNV-013 | 2040-11-04 02:00:00 | America/New_York    | Europe/Paris        | 2040-11-04 08:00:00 CET +0100   |
      | ZON-CNV-014 | 2040-06-15 12:00:00 | Australia/Eucla     | Pacific/Chatham     | 2040-06-15 16:00:00 +1245 +1245 |
      | ZON-CNV-015 | 2040-06-15 12:00:00 | Pacific/Marquesas   | Australia/Lord_Howe | 2040-06-16 08:00:00 +1030 +1030 |
      | ZON-CNV-016 | 2011-12-31 00:00:00 | Pacific/Apia        | Pacific/Pago_Pago   | 2011-12-29 23:00:00 SST -1100   |
      | ZON-CNV-017 | 2011-12-29 23:59:59 | Pacific/Apia        | Pacific/Auckland    | 2011-12-30 22:59:59 NZDT +1300  |
      | ZON-CNV-018 | 1970-01-01 00:00:00 | Europe/London       | Etc/UTC             | 1969-12-31 23:00:00 UTC +0000   |
      | ZON-CNV-019 | 1969-12-31 19:00:00 | America/New_York    | Europe/London       | 1970-01-01 01:00:00 BST +0100   |
      | ZON-CNV-020 | 1883-11-18 12:00:00 | America/New_York    | Europe/London       | 1883-11-18 16:56:02 GMT +0000   |
      | ZON-CNV-021 | 1900-01-01 00:00:00 | Asia/Kolkata        | Etc/UTC             | 1899-12-31 18:38:50 UTC +0000   |
      | ZON-CNV-022 | 1972-01-06 23:59:59 | Africa/Monrovia     | Etc/UTC             | 1972-01-07 00:44:29 UTC +0000   |
      | ZON-CNV-023 | 0001-01-03 00:00:00 | Asia/Tokyo          | America/New_York    | 0001-01-02 09:44:59 LMT -045602 |
      | ZON-CNV-024 | 9998-07-01 06:00:00 | America/Los_Angeles | Asia/Tokyo          | 9998-07-01 22:00:00 JST +0900   |
      | ZON-CNV-025 | 2040-07-15 12:00:00 | Europe/Dublin       | Etc/UTC             | 2040-07-15 11:00:00 UTC +0000   |
      | ZON-CNV-026 | 2040-01-15 12:00:00 | Europe/Dublin       | Etc/UTC             | 2040-01-15 12:00:00 UTC +0000   |
      | ZON-CNV-027 | 2040-03-25 00:30:00 | Antarctica/Troll    | Etc/UTC             | 2040-03-25 00:30:00 UTC +0000   |
      | ZON-CNV-028 | 2040-03-25 03:00:00 | Antarctica/Troll    | Etc/UTC             | 2040-03-25 01:00:00 UTC +0000   |
      | ZON-CNV-029 | 2040-06-01 12:00:00 | Asia/Pyongyang      | Asia/Seoul          | 2040-06-01 12:00:00 KST +0900   |
      | ZON-CNV-030 | 2016-06-01 12:00:00 | Asia/Pyongyang      | Asia/Seoul          | 2016-06-01 12:30:00 KST +0900   |
      | ZON-CNV-031 | 1941-07-01 12:00:00 | Europe/London       | Etc/UTC             | 1941-07-01 10:00:00 UTC +0000   |
      | ZON-CNV-032 | 1970-07-01 12:00:00 | Europe/London       | Etc/UTC             | 1970-07-01 11:00:00 UTC +0000   |
      | ZON-CNV-033 | 2038-01-19 03:14:07 | Etc/UTC             | Asia/Kolkata        | 2038-01-19 08:44:07 IST +0530   |
      | ZON-CNV-034 | 2038-01-19 03:14:08 | Etc/UTC             | America/St_Johns    | 2038-01-18 23:44:08 NST -0330   |
      | ZON-CNV-035 | 2037-12-31 23:59:59 | America/New_York    | Australia/Sydney    | 2038-01-01 15:59:59 AEDT +1100  |
      | ZON-CNV-036 | 2500-07-01 00:00:00 | Australia/Sydney    | America/New_York    | 2500-06-30 10:00:00 EDT -0400   |
      | ZON-CNV-037 | 2500-01-01 00:00:00 | Australia/Sydney    | America/New_York    | 2499-12-31 08:00:00 EST -0500   |

  @suspected-bug
  Scenario Outline: The local reading in another zone: differs from the independent answer [<case>]
    Given the date "<date> <from>"
    When I convert the date to "<to>"
    Then the date with its zone is "<reading>"

    Examples:
      | case        | date                | from       | to         | reading                          | independent reading           |
      | ZON-CNV-038 | 2040-07-01 00:00:00 | Etc/GMT+12 | Etc/GMT-14 | 2040-06-29 22:00:00 GMT-14 -1400 | 2040-07-02 02:00:00 +14 +1400 |
      | ZON-CNV-039 | 2040-07-01 00:00:00 | Etc/GMT-14 | Etc/GMT+12 | 2040-07-02 02:00:00 GMT+12 +1200 | 2040-06-29 22:00:00 -12 -1200 |

  Scenario Outline: There and back again [<case>]
    A repeated clock is read as standard time.
    Given the date "<date> <from>"
    When I convert the date to "<to>"
    And I convert the date to "<from>"
    Then the date with its zone is "<reading>"

    Examples:
      | case        | date                | from                | to                  | reading                         |
      | ZON-CNV-040 | 2040-01-01 00:00:00 | Pacific/Kiritimati  | Pacific/Pago_Pago   | 2040-01-01 00:00:00 +14 +1400   |
      | ZON-CNV-041 | 2040-02-29 00:15:00 | Asia/Kathmandu      | America/St_Johns    | 2040-02-29 00:15:00 +0545 +0545 |
      | ZON-CNV-042 | 2039-03-01 00:00:00 | Asia/Tokyo          | America/Los_Angeles | 2039-03-01 00:00:00 JST +0900   |
      | ZON-CNV-043 | 2040-03-11 01:59:59 | America/New_York    | Europe/London       | 2040-03-11 01:59:59 EST -0500   |
      | ZON-CNV-044 | 2040-03-25 00:59:59 | Europe/London       | America/New_York    | 2040-03-25 00:59:59 GMT +0000   |
      | ZON-CNV-045 | 2040-10-28 02:00:00 | Europe/London       | America/New_York    | 2040-10-28 02:00:00 GMT +0000   |
      | ZON-CNV-046 | 2040-11-04 02:00:00 | America/New_York    | Europe/Paris        | 2040-11-04 02:00:00 EST -0500   |
      | ZON-CNV-047 | 2040-06-15 12:00:00 | Pacific/Marquesas   | Australia/Lord_Howe | 2040-06-15 12:00:00 -0930 -0930 |
      | ZON-CNV-048 | 2011-12-29 23:59:59 | Pacific/Apia        | Pacific/Auckland    | 2011-12-29 23:59:59 -10 -1000   |
      | ZON-CNV-049 | 1969-12-31 19:00:00 | America/New_York    | Europe/London       | 1969-12-31 19:00:00 EST -0500   |
      | ZON-CNV-050 | 1900-01-01 00:00:00 | Asia/Kolkata        | Etc/UTC             | 1900-01-01 00:00:00 MMT +052110 |
      | ZON-CNV-051 | 0001-01-03 00:00:00 | Asia/Tokyo          | America/New_York    | 0001-01-03 00:00:00 LMT +091859 |
      | ZON-CNV-052 | 2040-07-15 12:00:00 | Europe/Dublin       | Etc/UTC             | 2040-07-15 12:00:00 IST +0100   |
      | ZON-CNV-053 | 2040-03-25 00:30:00 | Antarctica/Troll    | Etc/UTC             | 2040-03-25 00:30:00 +00 +0000   |
      | ZON-CNV-054 | 2040-06-01 12:00:00 | Asia/Pyongyang      | Asia/Seoul          | 2040-06-01 12:00:00 KST +0900   |
      | ZON-CNV-055 | 2040-11-04 01:30:00 | America/New_York    | Etc/UTC             | 2040-11-04 01:30:00 EST -0500   |
      | ZON-CNV-056 | 2040-10-28 01:30:00 | Europe/London       | Asia/Tokyo          | 2040-10-28 01:30:00 GMT +0000   |
      | ZON-CNV-057 | 2040-04-01 01:45:00 | Australia/Lord_Howe | Etc/UTC             | 2040-04-01 01:45:00 +1030 +1030 |

  @suspected-bug
  Scenario Outline: There and back again: differs from the independent answer [<case>]
    A repeated clock is read as standard time.
    Given the date "<date> <from>"
    When I convert the date to "<to>"
    And I convert the date to "<from>"
    Then the date with its zone is "<reading>"

    Examples:
      | case        | date                | from       | to         | reading                          | independent reading           |
      | ZON-CNV-058 | 2040-07-01 00:00:00 | Etc/GMT+12 | Etc/GMT-14 | 2040-07-01 00:00:00 GMT+12 +1200 | 2040-07-01 00:00:00 -12 -1200 |

  Scenario Outline: Universal time through a repeated hour and back [<case>]
    Given the date "<date> Etc/UTC"
    When I convert the date to "<zone>"
    Then the date with its zone is "<reading>"
    And the date in universal time is "<universal>"

    Examples:
      | case        | date                | zone                | reading                         | universal           |
      | ZON-CNV-059 | 2040-11-04 05:30:00 | America/New_York    | 2040-11-04 01:30:00 EDT -0400   | 2040-11-04 05:30:00 |
      | ZON-CNV-060 | 2040-11-04 06:30:00 | America/New_York    | 2040-11-04 01:30:00 EST -0500   | 2040-11-04 06:30:00 |
      | ZON-CNV-061 | 2040-10-28 00:30:00 | Europe/London       | 2040-10-28 01:30:00 BST +0100   | 2040-10-28 00:30:00 |
      | ZON-CNV-062 | 2040-10-28 01:30:00 | Europe/London       | 2040-10-28 01:30:00 GMT +0000   | 2040-10-28 01:30:00 |
      | ZON-CNV-063 | 2040-03-31 14:45:00 | Australia/Lord_Howe | 2040-04-01 01:45:00 +11 +1100   | 2040-03-31 14:45:00 |
      | ZON-CNV-064 | 2040-03-31 15:15:00 | Australia/Lord_Howe | 2040-04-01 01:45:00 +1030 +1030 | 2040-03-31 15:15:00 |
      | ZON-CNV-065 | 2011-12-30 09:59:59 | Pacific/Apia        | 2011-12-29 23:59:59 -10 -1000   | 2011-12-30 09:59:59 |
      | ZON-CNV-066 | 2011-12-30 10:00:00 | Pacific/Apia        | 2011-12-31 00:00:00 +14 +1400   | 2011-12-30 10:00:00 |
      | ZON-CNV-067 | 2014-10-25 21:30:00 | Europe/Moscow       | 2014-10-26 01:30:00 MSK +0400   | 2014-10-25 21:30:00 |

  @suspected-bug
  Scenario Outline: Universal time through a repeated hour and back: differs from the independent answer [<case>]
    Given the date "<date> Etc/UTC"
    When I convert the date to "<zone>"
    Then the date with its zone is "<reading>"
    And the date in universal time is "<universal>"

    Examples:
      | case        | date                | zone          | reading                       | universal           | independent universal |
      | ZON-CNV-068 | 2014-10-25 22:30:00 | Europe/Moscow | 2014-10-26 01:30:00 MSK +0300 | 2014-10-25 21:30:00 | 2014-10-25 22:30:00   |

  Scenario Outline: A local clock within a day of the supported range: refused [<case>]
    Every zone is certain to work from 0001-01-02 through 9999-12-30; outside that the answer depends on the offset.
    When I read the date "<date> <zone>"
    Then the request is refused

    Examples:
      | case        | date                | zone                |
      | ZON-CNV-069 | 0001-01-01 00:00:00 | Etc/UTC             |
      | ZON-CNV-070 | 0001-01-01 00:00:00 | Asia/Tokyo          |
      | ZON-CNV-071 | 0001-01-01 00:00:00 | America/Los_Angeles |
      | ZON-CNV-072 | 0001-01-01 23:59:59 | Etc/UTC             |
      | ZON-CNV-073 | 0001-01-01 23:59:59 | Asia/Tokyo          |
      | ZON-CNV-074 | 0001-01-02 00:00:00 | Asia/Tokyo          |
      | ZON-CNV-075 | 9999-12-30 23:59:59 | America/Los_Angeles |
      | ZON-CNV-076 | 9999-12-31 00:00:00 | America/Los_Angeles |
      | ZON-CNV-077 | 9999-12-31 00:00:01 | Etc/UTC             |
      | ZON-CNV-078 | 9999-12-31 00:00:01 | America/Los_Angeles |
      | ZON-CNV-079 | 9999-12-31 23:59:59 | Etc/UTC             |
      | ZON-CNV-080 | 9999-12-31 23:59:59 | Asia/Tokyo          |
      | ZON-CNV-081 | 9999-12-31 23:59:59 | America/Los_Angeles |

  Scenario Outline: A local clock within a day of the supported range [<case>]
    Every zone is certain to work from 0001-01-02 through 9999-12-30; outside that the answer depends on the offset.
    When I read the date "<date> <zone>"
    Then the request is "<result>"

    Examples:
      | case        | date                | zone                | result              |
      | ZON-CNV-082 | 0001-01-01 23:59:59 | America/Los_Angeles | 0001-01-01 23:59:59 |
      | ZON-CNV-083 | 0001-01-02 00:00:00 | Etc/UTC             | 0001-01-02 00:00:00 |
      | ZON-CNV-084 | 0001-01-02 00:00:00 | America/Los_Angeles | 0001-01-02 00:00:00 |
      | ZON-CNV-085 | 0001-01-02 12:00:00 | Etc/UTC             | 0001-01-02 12:00:00 |
      | ZON-CNV-086 | 0001-01-02 12:00:00 | Asia/Tokyo          | 0001-01-02 12:00:00 |
      | ZON-CNV-087 | 0001-01-02 12:00:00 | America/Los_Angeles | 0001-01-02 12:00:00 |
      | ZON-CNV-088 | 9999-12-30 23:59:59 | Etc/UTC             | 9999-12-30 23:59:59 |
      | ZON-CNV-089 | 9999-12-30 23:59:59 | Asia/Tokyo          | 9999-12-30 23:59:59 |
      | ZON-CNV-090 | 9999-12-31 00:00:00 | Etc/UTC             | 9999-12-31 00:00:00 |
      | ZON-CNV-091 | 9999-12-31 00:00:00 | Asia/Tokyo          | 9999-12-31 00:00:00 |
      | ZON-CNV-092 | 9999-12-31 00:00:01 | Asia/Tokyo          | 9999-12-31 00:00:01 |

  Scenario Outline: A zone abbreviation or offset fixes the instant [<case>]
    When I read the date "<text>"
    Then the request is "<clock>"
    And the date in universal time is "<instant>"

    Examples:
      | case        | text                                 | clock               | instant             |
      | ZON-CNV-093 | 2040-07-01 12:00:00 EDT              | 2040-07-01 12:00:00 | 2040-07-01 16:00:00 |
      | ZON-CNV-094 | 2040-01-01 12:00:00 EST              | 2040-01-01 12:00:00 | 2040-01-01 17:00:00 |
      | ZON-CNV-095 | 2040-07-01 12:00:00 EST              | 2040-07-01 12:00:00 | 2040-07-01 17:00:00 |
      | ZON-CNV-096 | 2040-11-04 01:30:00 EDT              | 2040-11-04 01:30:00 | 2040-11-04 05:30:00 |
      | ZON-CNV-097 | 2040-11-04 01:30:00 EST              | 2040-11-04 01:30:00 | 2040-11-04 06:30:00 |
      | ZON-CNV-098 | 2040-03-11 02:30:00 EST              | 2040-03-11 02:30:00 | 2040-03-11 07:30:00 |
      | ZON-CNV-099 | 2040-07-01 12:00:00 BST              | 2040-07-01 12:00:00 | 2040-07-01 11:00:00 |
      | ZON-CNV-100 | 2040-07-01 12:00:00 CEST             | 2040-07-01 12:00:00 | 2040-07-01 10:00:00 |
      | ZON-CNV-101 | 2040-01-01 12:00:00 CET              | 2040-01-01 12:00:00 | 2040-01-01 11:00:00 |
      | ZON-CNV-102 | 2040-01-01 12:00:00 Z                | 2040-01-01 12:00:00 | 2040-01-01 12:00:00 |
      | ZON-CNV-103 | 2040-01-01 12:00:00 GMT              | 2040-01-01 12:00:00 | 2040-01-01 12:00:00 |
      | ZON-CNV-104 | 2040-01-01 12:00:00 +0530            | 2040-01-01 12:00:00 | 2040-01-01 06:30:00 |
      | ZON-CNV-105 | 2040-01-01 12:00:00 +05:45           | 2040-01-01 12:00:00 | 2040-01-01 06:15:00 |
      | ZON-CNV-106 | 2040-01-01 12:00:00 -0330            | 2040-01-01 12:00:00 | 2040-01-01 15:30:00 |
      | ZON-CNV-107 | 2040-01-01 12:00:00 +14:00           | 2040-01-01 12:00:00 | 2039-12-31 22:00:00 |
      | ZON-CNV-108 | 2040-12-31 12:00:00 -12:00           | 2040-12-31 12:00:00 | 2041-01-01 00:00:00 |
      | ZON-CNV-109 | 2040-02-29 23:00:00 -0100            | 2040-02-29 23:00:00 | 2040-03-01 00:00:00 |
      | ZON-CNV-110 | 2040-01-01 12:00:00 +0000            | 2040-01-01 12:00:00 | 2040-01-01 12:00:00 |
      | ZON-CNV-111 | 2040-01-01 12:00:00 -0000            | 2040-01-01 12:00:00 | 2040-01-01 12:00:00 |
      | ZON-CNV-112 | 2040-01-01 12:00:00 UTC              | 2040-01-01 12:00:00 | 2040-01-01 12:00:00 |
      | ZON-CNV-113 | 2040-01-01 12:00:00 NST              | 2040-01-01 12:00:00 | 2040-01-01 15:30:00 |
      | ZON-CNV-114 | 2040-01-01 12:00:00 JST              | 2040-01-01 12:00:00 | 2040-01-01 03:00:00 |
      | ZON-CNV-115 | 2040-01-01 12:00:00 IST              | 2040-01-01 12:00:00 | 2040-01-01 06:30:00 |
      | ZON-CNV-116 | 2040-07-01 12:00:00 IST              | 2040-07-01 12:00:00 | 2040-07-01 06:30:00 |
      | ZON-CNV-117 | 2040-01-01 12:00:00 CST              | 2040-01-01 12:00:00 | 2040-01-01 18:00:00 |
      | ZON-CNV-118 | 2040-01-01 12:00:00 america/new_york | 2040-01-01 12:00:00 | 2040-01-01 17:00:00 |
      | ZON-CNV-119 | 2040-01-01 12:00:00 -0500 EST        | 2040-01-01 12:00:00 | 2040-01-01 17:00:00 |
      | ZON-CNV-120 | 2040-01-01 12:00:00 -0500 (EST)      | 2040-01-01 12:00:00 | 2040-01-01 17:00:00 |
      | ZON-CNV-121 | 2040-07-01 12:00:00 -0500 EST        | 2040-07-01 12:00:00 | 2040-07-01 17:00:00 |
      | ZON-CNV-122 | 2040-06-15 12:00:00 +10:30           | 2040-06-15 12:00:00 | 2040-06-15 01:30:00 |
      | ZON-CNV-123 | 2040-06-15 12:00:00 +12:45           | 2040-06-15 12:00:00 | 2040-06-14 23:15:00 |
      | ZON-CNV-124 | 2040-06-15 12:00:00 -09:30           | 2040-06-15 12:00:00 | 2040-06-15 21:30:00 |

  Scenario Outline: A zone abbreviation or offset fixes the instant: refused [<case>]
    When I read the date "<text>"
    Then the request is refused
    And the date in universal time is refused

    Examples:
      | case        | text                       |
      | ZON-CNV-125 | 2040-01-01 12:00:00 EDT    |
      | ZON-CNV-126 | 2040-03-11 02:30:00 EDT    |
      | ZON-CNV-127 | 2040-01-01 12:00:00 BST    |
      | ZON-CNV-128 | 2040-01-01 12:00:00 -00:30 |
      | ZON-CNV-129 | 2040-01-01 12:00:00 +15:00 |

  @suspected-bug
  Scenario Outline: A zone abbreviation or offset fixes the instant: differs from the independent answer [<case>]
    In the tz database Etc/GMT+5 lies five hours west of Greenwich.
    When I read the date "<text>"
    Then the request is "<clock>"
    And the date in universal time is "<instant>"

    Examples:
      | case        | text                          | clock               | instant             | independent instant |
      | ZON-CNV-130 | 2040-01-01 12:00:00 Etc/GMT+5 | 2040-01-01 12:00:00 | 2040-01-01 07:00:00 | 2040-01-01 17:00:00 |
      | ZON-CNV-131 | 2040-01-01 12:00:00 Etc/GMT-5 | 2040-01-01 12:00:00 | 2040-01-01 17:00:00 | 2040-01-01 07:00:00 |

  Scenario Outline: A zone ending that names no zone at that date: refused [<case>]
    When I read the date "<text>"
    Then the request is refused

    Examples:
      | case        | text                                |
      | ZON-CNV-132 | 2040-01-01 12:00:00 +24:00          |
      | ZON-CNV-133 | 2040-01-01 12:00:00 +05:60          |
      | ZON-CNV-134 | 2040-01-01 12:00:00 XYZ             |
      | ZON-CNV-135 | 2040-01-01 12:00:00 America/Nowhere |
      | ZON-CNV-136 | 2040-01-01 12:00:00 -0600 EST       |

  Scenario Outline: The last supported year in zones with and without daylight time [<case>]
    The manual promises every date up to December 30, 9999.
    When I read the date "<date> <zone>"
    Then the request is "<result>"

    Examples:
      | case        | date                | zone             | result              |
      | ZON-CNV-137 | 9998-07-01 06:00:00 | America/New_York | 9998-07-01 06:00:00 |
      | ZON-CNV-138 | 9998-12-31 12:00:00 | America/New_York | 9998-12-31 12:00:00 |
      | ZON-CNV-139 | 9998-07-01 06:00:00 | Europe/London    | 9998-07-01 06:00:00 |
      | ZON-CNV-140 | 9998-12-31 12:00:00 | Europe/London    | 9998-12-31 12:00:00 |
      | ZON-CNV-141 | 9998-07-01 06:00:00 | Australia/Sydney | 9998-07-01 06:00:00 |
      | ZON-CNV-142 | 9998-12-31 12:00:00 | Australia/Sydney | 9998-12-31 12:00:00 |
      | ZON-CNV-143 | 9998-07-01 06:00:00 | Asia/Tokyo       | 9998-07-01 06:00:00 |
      | ZON-CNV-144 | 9998-12-31 12:00:00 | Asia/Tokyo       | 9998-12-31 12:00:00 |
      | ZON-CNV-145 | 9999-01-15 06:00:00 | Asia/Tokyo       | 9999-01-15 06:00:00 |
      | ZON-CNV-146 | 9999-07-01 06:00:00 | Asia/Tokyo       | 9999-07-01 06:00:00 |
      | ZON-CNV-147 | 9999-12-29 06:00:00 | Asia/Tokyo       | 9999-12-29 06:00:00 |
      | ZON-CNV-148 | 9998-07-01 06:00:00 | America/Phoenix  | 9998-07-01 06:00:00 |
      | ZON-CNV-149 | 9998-12-31 12:00:00 | America/Phoenix  | 9998-12-31 12:00:00 |
      | ZON-CNV-150 | 9999-01-15 06:00:00 | America/Phoenix  | 9999-01-15 06:00:00 |
      | ZON-CNV-151 | 9999-07-01 06:00:00 | America/Phoenix  | 9999-07-01 06:00:00 |
      | ZON-CNV-152 | 9999-12-29 06:00:00 | America/Phoenix  | 9999-12-29 06:00:00 |

  @suspected-bug
  Scenario Outline: The last supported year in zones with and without daylight time: refused differs from the independent answer [<case>]
    The manual promises every date up to December 30, 9999.
    The reference refuses the whole year in a zone that keeps changing its clock.
    When I read the date "<date> <zone>"
    Then the request is refused

    Examples:
      | case        | date                | zone             | independent result  |
      | ZON-CNV-153 | 9999-01-15 06:00:00 | America/New_York | 9999-01-15 06:00:00 |
      | ZON-CNV-154 | 9999-07-01 06:00:00 | America/New_York | 9999-07-01 06:00:00 |
      | ZON-CNV-155 | 9999-12-29 06:00:00 | America/New_York | 9999-12-29 06:00:00 |
      | ZON-CNV-156 | 9999-01-15 06:00:00 | Europe/London    | 9999-01-15 06:00:00 |
      | ZON-CNV-157 | 9999-07-01 06:00:00 | Europe/London    | 9999-07-01 06:00:00 |
      | ZON-CNV-158 | 9999-12-29 06:00:00 | Europe/London    | 9999-12-29 06:00:00 |
      | ZON-CNV-159 | 9999-01-15 06:00:00 | Australia/Sydney | 9999-01-15 06:00:00 |
      | ZON-CNV-160 | 9999-07-01 06:00:00 | Australia/Sydney | 9999-07-01 06:00:00 |
      | ZON-CNV-161 | 9999-12-29 06:00:00 | Australia/Sydney | 9999-12-29 06:00:00 |

  Scenario: Setting a zone keeps the clock and converting keeps the instant
    Given the date "2040-07-01 12:00:00 America/New_York"
    When I set the zone to "Europe/London"
    Then the date with its zone is "2040-07-01 12:00:00 BST +0100"
    And the date in universal time is "2040-07-01 11:00:00"
    When I convert the date to "America/New_York"
    Then the date with its zone is "2040-07-01 07:00:00 EDT -0400"
    And the date in universal time is "2040-07-01 11:00:00"

  Scenario: Setting a zone on a clock which that zone skips
    Given the date "2040-03-11 02:30:00 Etc/UTC"
    When I set the zone to "America/New_York"
    Then the request is refused
    And the date is refused

  Scenario: Setting a zone on a clock which that zone repeats
    Given the date "2040-11-04 01:30:00 Etc/UTC"
    When I set the zone to "America/New_York" in daylight time
    Then the date with its zone is "2040-11-04 01:30:00 EDT -0400"
    And the date in universal time is "2040-11-04 05:30:00"
    When I set the zone to "America/Chicago" in standard time
    Then the date with its zone is "2040-11-04 01:30:00 CST -0600"
    And the date in universal time is "2040-11-04 07:30:00"

  Scenario: A conversion to an unknown zone blocks the date until it is read again
    Given the date "2040-07-01 12:00:00 America/New_York"
    When I convert the date to "Mars/Base"
    Then the request is refused
    And the date is refused
    When I convert the date to "Asia/Tokyo"
    Then the request is refused
    When I read the date "2040-07-01 12:00:00 America/New_York"
    And I convert the date to "Asia/Tokyo"
    Then the date is "2040-07-02 01:00:00"

  Scenario: Two clocks that show the same reading in different zones
    Given the date "2040-07-01 12:00:00 America/New_York"
    And the second date "2040-07-01 12:00:00 Europe/London"
    Then the date compared with the second date is "later"
    And the exact difference from the date to the second date is "0:0:0:0:-5:0:0"

  Scenario: Equal instants compare as equal over the date line
    Given the date "2040-01-01 01:00:00 Pacific/Kiritimati"
    And the second date "2039-12-31 00:00:00 Pacific/Pago_Pago"
    Then the date compared with the second date is "equal"
    And the exact difference from the date to the second date is "0:0:0:0:0:0:0"

  @suspected-bug
  Scenario: The two readings of a repeated clock are an hour apart
    The comparison looks only at the clock reading when both dates have one zone.
    Given the date "2040-11-04 01:30:00 EDT"
    And the second date "2040-11-04 01:30:00 EST"
    Then the date compared with the second date is "equal"
    And the exact difference from the date to the second date is "0:0:0:0:1:0:0"
    And the semi difference from the date to the second date is "0:0:0:0:0:0:0"
