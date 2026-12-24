@edge-arithmetic
Feature: Add intervals over changes of the clock
  Hours are elapsed time. A day or a week keeps the clock reading; when that reading is
  skipped the days count as 24 hours each. A repeated reading keeps its side where it can.

  Scenario Outline: Add an interval near a change [<case>]
    Given the date "<date> <zone>"
    When I add "<interval>"
    Then the date with its zone is "<result>"

    Examples:
      | case        | zone                | date                | interval             | result                          |
      | ARI-DST-001 | America/New_York    | 2040-03-10 02:30:00 | 1 day                | 2040-03-11 03:30:00 EDT -0400   |
      | ARI-DST-002 | America/New_York    | 2040-03-10 02:30:00 | 24 hours             | 2040-03-11 03:30:00 EDT -0400   |
      | ARI-DST-003 | America/New_York    | 2040-03-10 02:30:00 | 1 day 1 hour         | 2040-03-11 04:30:00 EDT -0400   |
      | ARI-DST-004 | America/New_York    | 2040-03-10 02:30:00 | 2 days               | 2040-03-12 02:30:00 EDT -0400   |
      | ARI-DST-005 | America/New_York    | 2040-03-10 02:30:00 | 1 week               | 2040-03-17 02:30:00 EDT -0400   |
      | ARI-DST-006 | America/New_York    | 2040-03-10 02:30:00 | 1 day -1 hour        | 2040-03-11 01:30:00 EST -0500   |
      | ARI-DST-007 | America/New_York    | 2040-03-10 02:30:00 | 1 month              | 2040-04-10 02:30:00 EDT -0400   |
      | ARI-DST-008 | America/New_York    | 2040-03-10 02:30:00 | 23 hours 59 minutes  | 2040-03-11 03:29:00 EDT -0400   |
      | ARI-DST-009 | America/New_York    | 2040-03-11 03:30:00 | -1 day               | 2040-03-10 03:30:00 EST -0500   |
      | ARI-DST-010 | America/New_York    | 2040-03-11 03:30:00 | -24 hours            | 2040-03-10 02:30:00 EST -0500   |
      | ARI-DST-011 | America/New_York    | 2040-03-11 03:30:00 | -1 hour              | 2040-03-11 01:30:00 EST -0500   |
      | ARI-DST-012 | America/New_York    | 2040-03-11 03:30:00 | -1 hour -1 second    | 2040-03-11 01:29:59 EST -0500   |
      | ARI-DST-013 | America/New_York    | 2040-03-11 03:30:00 | -30 minutes          | 2040-03-11 03:00:00 EDT -0400   |
      | ARI-DST-014 | America/New_York    | 2040-03-11 03:30:00 | -31 minutes          | 2040-03-11 01:59:00 EST -0500   |
      | ARI-DST-015 | America/New_York    | 2040-03-11 03:30:00 | -1 day 1 hour        | 2040-03-10 02:30:00 EST -0500   |
      | ARI-DST-016 | America/New_York    | 2040-03-12 02:30:00 | -1 day               | 2040-03-11 01:30:00 EST -0500   |
      | ARI-DST-017 | America/New_York    | 2040-03-12 02:30:00 | -24 hours            | 2040-03-11 01:30:00 EST -0500   |
      | ARI-DST-018 | America/New_York    | 2040-03-12 02:30:00 | -23 hours            | 2040-03-11 03:30:00 EDT -0400   |
      | ARI-DST-019 | America/New_York    | 2040-03-12 02:30:00 | -2 days              | 2040-03-10 02:30:00 EST -0500   |
      | ARI-DST-020 | America/New_York    | 2040-03-12 02:30:00 | -1 week              | 2040-03-05 02:30:00 EST -0500   |
      | ARI-DST-021 | America/New_York    | 2040-03-04 02:30:00 | 1 week               | 2040-03-11 03:30:00 EDT -0400   |
      | ARI-DST-022 | America/New_York    | 2040-03-04 02:30:00 | 168 hours            | 2040-03-11 03:30:00 EDT -0400   |
      | ARI-DST-023 | America/New_York    | 2040-03-04 02:30:00 | 1 week 1 day         | 2040-03-12 02:30:00 EDT -0400   |
      | ARI-DST-024 | America/New_York    | 2040-03-04 02:30:00 | 6 days 24 hours      | 2040-03-11 03:30:00 EDT -0400   |
      | ARI-DST-025 | America/New_York    | 2039-03-11 02:30:00 | 1 year               | 2040-03-11 03:30:00 EDT -0400   |
      | ARI-DST-026 | America/New_York    | 2039-03-11 02:30:00 | 1 year 1 day         | 2040-03-12 02:30:00 EDT -0400   |
      | ARI-DST-027 | America/New_York    | 2039-03-11 02:30:00 | 12 months            | 2040-03-11 03:30:00 EDT -0400   |
      | ARI-DST-028 | America/New_York    | 2039-03-11 02:30:00 | 1 year 0 days 1 hour | 2040-03-11 04:30:00 EDT -0400   |
      | ARI-DST-029 | America/New_York    | 2040-02-11 02:30:00 | 1 month              | 2040-03-11 03:30:00 EDT -0400   |
      | ARI-DST-030 | America/New_York    | 2040-02-11 02:30:00 | 1 month 1 hour       | 2040-03-11 04:30:00 EDT -0400   |
      | ARI-DST-031 | America/New_York    | 2040-02-11 02:30:00 | 1 month 1 day        | 2040-03-12 02:30:00 EDT -0400   |
      | ARI-DST-032 | America/New_York    | 2040-02-11 02:30:00 | 1 month -1 day       | 2040-03-10 02:30:00 EST -0500   |
      | ARI-DST-033 | America/New_York    | 2040-11-03 01:30:00 | 1 day                | 2040-11-04 01:30:00 EDT -0400   |
      | ARI-DST-034 | America/New_York    | 2040-11-03 01:30:00 | 24 hours             | 2040-11-04 01:30:00 EDT -0400   |
      | ARI-DST-035 | America/New_York    | 2040-11-03 01:30:00 | 25 hours             | 2040-11-04 01:30:00 EST -0500   |
      | ARI-DST-036 | America/New_York    | 2040-11-03 01:30:00 | 26 hours             | 2040-11-04 02:30:00 EST -0500   |
      | ARI-DST-037 | America/New_York    | 2040-11-03 01:30:00 | 1 day 1 hour         | 2040-11-04 01:30:00 EST -0500   |
      | ARI-DST-038 | America/New_York    | 2040-11-03 01:30:00 | 2 days               | 2040-11-05 01:30:00 EST -0500   |
      | ARI-DST-039 | America/New_York    | 2040-11-03 01:30:00 | 1 day -1 hour        | 2040-11-04 00:30:00 EDT -0400   |
      | ARI-DST-040 | America/New_York    | 2040-11-05 01:30:00 | -1 day               | 2040-11-04 01:30:00 EST -0500   |
      | ARI-DST-041 | America/New_York    | 2040-11-05 01:30:00 | -24 hours            | 2040-11-04 01:30:00 EST -0500   |
      | ARI-DST-042 | America/New_York    | 2040-11-05 01:30:00 | -25 hours            | 2040-11-04 01:30:00 EDT -0400   |
      | ARI-DST-043 | America/New_York    | 2040-11-05 01:30:00 | -1 day -1 hour       | 2040-11-04 01:30:00 EDT -0400   |
      | ARI-DST-044 | America/New_York    | 2040-11-05 01:30:00 | -23 hours            | 2040-11-04 02:30:00 EST -0500   |
      | ARI-DST-045 | America/New_York    | 2040-11-04 00:59:59 | 1 second             | 2040-11-04 01:00:00 EDT -0400   |
      | ARI-DST-046 | America/New_York    | 2040-11-04 00:59:59 | 1 hour 1 second      | 2040-11-04 01:00:00 EST -0500   |
      | ARI-DST-047 | America/New_York    | 2040-11-04 00:59:59 | 2 hours 1 second     | 2040-11-04 02:00:00 EST -0500   |
      | ARI-DST-048 | America/New_York    | 2040-11-04 02:00:00 | -1 second            | 2040-11-04 01:59:59 EST -0500   |
      | ARI-DST-049 | America/New_York    | 2040-11-04 02:00:00 | -1 hour -1 second    | 2040-11-04 01:59:59 EDT -0400   |
      | ARI-DST-050 | America/New_York    | 2040-11-04 02:00:00 | -2 hours -1 second   | 2040-11-04 00:59:59 EDT -0400   |
      | ARI-DST-051 | America/New_York    | 2040-10-28 01:30:00 | 1 week               | 2040-11-04 01:30:00 EDT -0400   |
      | ARI-DST-052 | America/New_York    | 2040-10-28 01:30:00 | 1 week 1 hour        | 2040-11-04 01:30:00 EST -0500   |
      | ARI-DST-053 | America/New_York    | 2040-10-28 01:30:00 | 168 hours            | 2040-11-04 01:30:00 EDT -0400   |
      | ARI-DST-054 | America/New_York    | 2040-10-28 01:30:00 | 169 hours            | 2040-11-04 01:30:00 EST -0500   |
      | ARI-DST-055 | America/New_York    | 2040-10-04 01:30:00 | 1 month              | 2040-11-04 01:30:00 EDT -0400   |
      | ARI-DST-056 | America/New_York    | 2040-10-04 01:30:00 | 1 month 1 hour       | 2040-11-04 01:30:00 EST -0500   |
      | ARI-DST-057 | America/New_York    | 2040-12-04 01:30:00 | -1 month             | 2040-11-04 01:30:00 EST -0500   |
      | ARI-DST-058 | America/New_York    | 2040-12-04 01:30:00 | -1 month -1 hour     | 2040-11-04 01:30:00 EDT -0400   |
      | ARI-DST-059 | Europe/London       | 2040-03-24 01:30:00 | 1 day                | 2040-03-25 02:30:00 BST +0100   |
      | ARI-DST-060 | Europe/London       | 2040-03-24 01:30:00 | 24 hours             | 2040-03-25 02:30:00 BST +0100   |
      | ARI-DST-061 | Europe/London       | 2040-03-24 01:30:00 | 1 day 30 minutes     | 2040-03-25 03:00:00 BST +0100   |
      | ARI-DST-062 | Europe/London       | 2040-10-27 01:30:00 | 1 day                | 2040-10-28 01:30:00 BST +0100   |
      | ARI-DST-063 | Europe/London       | 2040-10-27 01:30:00 | 24 hours             | 2040-10-28 01:30:00 BST +0100   |
      | ARI-DST-064 | Europe/London       | 2040-10-27 01:30:00 | 25 hours             | 2040-10-28 01:30:00 GMT +0000   |
      | ARI-DST-065 | Australia/Lord_Howe | 2040-10-06 02:15:00 | 1 day                | 2040-10-07 02:45:00 +11 +1100   |
      | ARI-DST-066 | Australia/Lord_Howe | 2040-10-06 02:15:00 | 24 hours             | 2040-10-07 02:45:00 +11 +1100   |
      | ARI-DST-067 | Australia/Lord_Howe | 2040-10-06 02:15:00 | 1 day 15 minutes     | 2040-10-07 03:00:00 +11 +1100   |
      | ARI-DST-068 | Australia/Lord_Howe | 2040-03-31 01:45:00 | 1 day                | 2040-04-01 01:45:00 +11 +1100   |
      | ARI-DST-069 | Australia/Lord_Howe | 2040-03-31 01:45:00 | 24 hours             | 2040-04-01 01:45:00 +11 +1100   |
      | ARI-DST-070 | Australia/Lord_Howe | 2040-03-31 01:45:00 | 24 hours 30 minutes  | 2040-04-01 01:45:00 +1030 +1030 |
      | ARI-DST-071 | Antarctica/Troll    | 2040-03-24 02:00:00 | 1 day                | 2040-03-25 04:00:00 +02 +0200   |
      | ARI-DST-072 | Antarctica/Troll    | 2040-03-24 02:00:00 | 24 hours             | 2040-03-25 04:00:00 +02 +0200   |
      | ARI-DST-073 | Antarctica/Troll    | 2040-03-24 02:00:00 | 1 week               | 2040-03-31 02:00:00 +02 +0200   |
      | ARI-DST-074 | Antarctica/Troll    | 2040-10-27 01:30:00 | 1 day                | 2040-10-28 01:30:00 +02 +0200   |
      | ARI-DST-075 | Antarctica/Troll    | 2040-10-27 01:30:00 | 24 hours             | 2040-10-28 01:30:00 +02 +0200   |
      | ARI-DST-076 | Antarctica/Troll    | 2040-10-27 01:30:00 | 26 hours             | 2040-10-28 01:30:00 +00 +0000   |
      | ARI-DST-077 | America/Sao_Paulo   | 2018-11-03 00:30:00 | 1 day                | 2018-11-04 01:30:00 -02 -0200   |
      | ARI-DST-078 | America/Sao_Paulo   | 2018-11-03 00:30:00 | 24 hours             | 2018-11-04 01:30:00 -02 -0200   |
      | ARI-DST-079 | America/Sao_Paulo   | 2018-11-03 00:30:00 | 1 week               | 2018-11-10 00:30:00 -02 -0200   |
      | ARI-DST-080 | America/Sao_Paulo   | 2018-02-16 23:30:00 | 1 day                | 2018-02-17 23:30:00 -02 -0200   |
      | ARI-DST-081 | America/Sao_Paulo   | 2018-02-16 23:30:00 | 2 days               | 2018-02-18 23:30:00 -03 -0300   |
      | ARI-DST-082 | America/Sao_Paulo   | 2018-02-16 23:30:00 | 24 hours             | 2018-02-17 23:30:00 -02 -0200   |
      | ARI-DST-083 | America/Sao_Paulo   | 2018-02-16 23:30:00 | 25 hours             | 2018-02-17 23:30:00 -03 -0300   |
      | ARI-DST-084 | America/Havana      | 2040-03-10 00:00:00 | 1 day                | 2040-03-11 01:00:00 CDT -0400   |
      | ARI-DST-085 | America/Havana      | 2040-03-10 00:00:00 | 24 hours             | 2040-03-11 01:00:00 CDT -0400   |
      | ARI-DST-086 | Pacific/Apia        | 2011-12-29 12:00:00 | 1 day                | 2011-12-31 12:00:00 +14 +1400   |
      | ARI-DST-087 | Pacific/Apia        | 2011-12-29 12:00:00 | 24 hours             | 2011-12-31 12:00:00 +14 +1400   |
      | ARI-DST-088 | Pacific/Apia        | 2011-12-29 12:00:00 | 2 days               | 2011-12-31 12:00:00 +14 +1400   |
      | ARI-DST-089 | Pacific/Apia        | 2011-12-29 12:00:00 | 1 week               | 2012-01-05 12:00:00 +14 +1400   |
      | ARI-DST-090 | Pacific/Apia        | 2011-12-31 12:00:00 | -1 day               | 2011-12-29 12:00:00 -10 -1000   |
      | ARI-DST-091 | Pacific/Apia        | 2011-12-31 12:00:00 | -24 hours            | 2011-12-29 12:00:00 -10 -1000   |
      | ARI-DST-092 | Pacific/Apia        | 2011-12-31 12:00:00 | -2 days              | 2011-12-29 12:00:00 -10 -1000   |
      | ARI-DST-093 | Pacific/Apia        | 2011-11-30 12:00:00 | 1 month              | 2011-12-31 12:00:00 +14 +1400   |
      | ARI-DST-094 | Pacific/Apia        | 2011-11-30 12:00:00 | 1 month 1 day        | 2011-12-31 12:00:00 +14 +1400   |
      | ARI-DST-095 | Pacific/Apia        | 2011-11-30 12:00:00 | 30 days              | 2011-12-31 12:00:00 +14 +1400   |
      | ARI-DST-096 | Pacific/Kiritimati  | 1994-12-30 23:00:00 | 1 day                | 1995-01-01 23:00:00 +14 +1400   |
      | ARI-DST-097 | Pacific/Kiritimati  | 1994-12-30 23:00:00 | 24 hours             | 1995-01-01 23:00:00 +14 +1400   |
      | ARI-DST-098 | Pacific/Kiritimati  | 1994-12-30 23:00:00 | 1 hour               | 1995-01-01 00:00:00 +14 +1400   |
      | ARI-DST-099 | Pacific/Kiritimati  | 1994-12-30 23:00:00 | 2 days               | 1995-01-01 23:00:00 +14 +1400   |
      | ARI-DST-100 | Pacific/Kwajalein   | 1993-08-20 08:00:00 | 1 day                | 1993-08-22 08:00:00 +12 +1200   |
      | ARI-DST-101 | Pacific/Kwajalein   | 1993-08-20 08:00:00 | 24 hours             | 1993-08-22 08:00:00 +12 +1200   |
      | ARI-DST-102 | Pacific/Kwajalein   | 1993-08-20 08:00:00 | 1 week               | 1993-08-27 08:00:00 +12 +1200   |
      | ARI-DST-103 | Asia/Kathmandu      | 1985-12-31 23:50:00 | 10 minutes           | 1986-01-01 00:15:00 +0545 +0545 |
      | ARI-DST-104 | Asia/Kathmandu      | 1985-12-31 23:50:00 | 9 minutes 59 seconds | 1985-12-31 23:59:59 +0530 +0530 |
      | ARI-DST-105 | Asia/Kathmandu      | 1985-12-31 23:50:00 | 1 day                | 1986-01-01 23:50:00 +0545 +0545 |
      | ARI-DST-106 | Asia/Kathmandu      | 1985-12-31 23:50:00 | 1 hour               | 1986-01-01 01:05:00 +0545 +0545 |
      | ARI-DST-107 | Asia/Kathmandu      | 1985-12-31 00:05:00 | 1 day                | 1986-01-01 00:20:00 +0545 +0545 |
      | ARI-DST-108 | Asia/Kathmandu      | 1985-12-31 00:05:00 | 24 hours             | 1986-01-01 00:20:00 +0545 +0545 |
      | ARI-DST-109 | Asia/Pyongyang      | 2015-08-14 23:45:00 | 15 minutes           | 2015-08-14 23:30:00 KST +0830   |
      | ARI-DST-110 | Asia/Pyongyang      | 2015-08-14 23:45:00 | 45 minutes           | 2015-08-15 00:00:00 KST +0830   |
      | ARI-DST-111 | Asia/Pyongyang      | 2015-08-14 23:45:00 | 1 day                | 2015-08-15 23:45:00 KST +0830   |
      | ARI-DST-112 | Asia/Pyongyang      | 2018-05-04 23:15:00 | 15 minutes           | 2018-05-05 00:00:00 KST +0900   |
      | ARI-DST-113 | Asia/Pyongyang      | 2018-05-04 23:15:00 | 1 day                | 2018-05-05 23:15:00 KST +0900   |
      | ARI-DST-114 | Asia/Pyongyang      | 2018-05-04 23:15:00 | 45 minutes           | 2018-05-05 00:30:00 KST +0900   |
      | ARI-DST-115 | Europe/Dublin       | 2040-03-24 01:30:00 | 1 day                | 2040-03-25 02:30:00 IST +0100   |
      | ARI-DST-116 | Europe/Dublin       | 2040-03-24 01:30:00 | 24 hours             | 2040-03-25 02:30:00 IST +0100   |
      | ARI-DST-117 | Europe/Dublin       | 2040-10-27 01:30:00 | 1 day                | 2040-10-28 01:30:00 IST +0100   |
      | ARI-DST-118 | Europe/Dublin       | 2040-10-27 01:30:00 | 24 hours             | 2040-10-28 01:30:00 IST +0100   |
      | ARI-DST-119 | Europe/London       | 1941-05-03 01:30:00 | 1 day                | 1941-05-04 01:30:00 BST +0100   |
      | ARI-DST-120 | Europe/London       | 1941-05-03 01:30:00 | 24 hours             | 1941-05-04 01:30:00 BST +0100   |
      | ARI-DST-121 | Africa/Monrovia     | 1972-01-06 23:59:59 | 1 second             | 1972-01-07 00:44:30 GMT +0000   |
      | ARI-DST-122 | Africa/Monrovia     | 1972-01-06 23:59:59 | 1 day                | 1972-01-07 23:59:59 GMT +0000   |
      | ARI-DST-123 | Africa/Monrovia     | 1972-01-06 00:30:00 | 1 day                | 1972-01-07 01:14:30 GMT +0000   |
      | ARI-DST-124 | Africa/Monrovia     | 1972-01-06 00:30:00 | 24 hours             | 1972-01-07 01:14:30 GMT +0000   |
      | ARI-DST-125 | America/New_York    | 2100-03-13 02:30:00 | 1 day                | 2100-03-14 03:30:00 EDT -0400   |
      | ARI-DST-126 | America/New_York    | 2100-03-13 02:30:00 | 24 hours             | 2100-03-14 03:30:00 EDT -0400   |
      | ARI-DST-127 | America/New_York    | 2100-11-06 01:30:00 | 1 day                | 2100-11-07 01:30:00 EDT -0400   |
      | ARI-DST-128 | America/New_York    | 2100-11-06 01:30:00 | 24 hours             | 2100-11-07 01:30:00 EDT -0400   |

  @suspected-bug
  Scenario Outline: Add an interval near a change: refused without a reported reason differs from the independent answer [<case>]
    The independent answer follows the rule above with the zone data of the test host.
    Given the date "<date> <zone>"
    When I add "<interval>"
    Then the date with its zone is refused

    Examples:
      | case        | zone             | date                | interval | independent result            |
      | ARI-DST-129 | America/New_York | 2040-03-11 03:30:00 | 0 days   | 2040-03-11 03:30:00 EDT -0400 |

  Scenario Outline: Subtract an interval near a change [<case>]
    Given the date "<date> <zone>"
    When I subtract "<interval>"
    Then the date with its zone is "<result>"

    Examples:
      | case        | zone             | date                | interval | result                        |
      | ARI-DST-130 | America/New_York | 2040-03-11 03:30:00 | 1 day    | 2040-03-10 03:30:00 EST -0500 |
      | ARI-DST-131 | America/New_York | 2040-03-11 03:30:00 | 1 hour   | 2040-03-11 01:30:00 EST -0500 |
      | ARI-DST-132 | America/New_York | 2040-03-11 03:30:00 | 24 hours | 2040-03-10 02:30:00 EST -0500 |
      | ARI-DST-133 | America/New_York | 2040-03-11 03:30:00 | 1 week   | 2040-03-04 03:30:00 EST -0500 |
      | ARI-DST-134 | America/New_York | 2040-03-11 03:30:00 | 1 month  | 2040-02-11 03:30:00 EST -0500 |
      | ARI-DST-135 | America/New_York | 2040-11-04 01:30:00 | 1 day    | 2040-11-03 01:30:00 EDT -0400 |
      | ARI-DST-136 | America/New_York | 2040-11-04 01:30:00 | 1 hour   | 2040-11-04 01:30:00 EDT -0400 |
      | ARI-DST-137 | America/New_York | 2040-11-04 01:30:00 | 1 second | 2040-11-04 01:29:59 EST -0500 |
      | ARI-DST-138 | America/New_York | 2040-11-04 01:30:00 | 1 week   | 2040-10-28 01:30:00 EDT -0400 |
      | ARI-DST-139 | America/New_York | 2040-11-04 01:30:00 | 1 month  | 2040-10-04 01:30:00 EDT -0400 |
      | ARI-DST-140 | America/New_York | 2040-11-04 01:30:00 | 1 year   | 2039-11-04 01:30:00 EDT -0400 |
      | ARI-DST-141 | America/New_York | 2040-03-12 02:30:00 | 1 day    | 2040-03-11 01:30:00 EST -0500 |
      | ARI-DST-142 | America/New_York | 2040-03-12 02:30:00 | 24 hours | 2040-03-11 01:30:00 EST -0500 |
      | ARI-DST-143 | Europe/London    | 2040-03-26 01:30:00 | 1 day    | 2040-03-25 00:30:00 GMT +0000 |
      | ARI-DST-144 | Pacific/Apia     | 2011-12-31 12:00:00 | 1 day    | 2011-12-29 12:00:00 -10 -1000 |
      | ARI-DST-145 | Antarctica/Troll | 2040-03-25 03:00:00 | 1 hour   | 2040-03-25 00:00:00 +00 +0000 |
      | ARI-DST-146 | Antarctica/Troll | 2040-03-26 01:30:00 | 1 day    | 2040-03-24 23:30:00 +00 +0000 |

  Scenario Outline: Start from a chosen side of a repeated hour [<case>]
    Given the date "<date>"
    When I add "<interval>"
    Then the date with its zone is "<result>"

    Examples:
      | case        | date                    | interval   | result                        |
      | ARI-DST-147 | 2040-11-04 01:30:00 EDT | 1 hour     | 2040-11-04 01:30:00 EST -0500 |
      | ARI-DST-148 | 2040-11-04 01:30:00 EDT | 1 day      | 2040-11-05 01:30:00 EST -0500 |
      | ARI-DST-149 | 2040-11-04 01:30:00 EDT | -1 day     | 2040-11-03 01:30:00 EDT -0400 |
      | ARI-DST-150 | 2040-11-04 01:30:00 EDT | 1 week     | 2040-11-11 01:30:00 EST -0500 |
      | ARI-DST-151 | 2040-11-04 01:30:00 EDT | 30 minutes | 2040-11-04 01:00:00 EST -0500 |
      | ARI-DST-152 | 2040-11-04 01:30:00 EDT | -1 hour    | 2040-11-04 00:30:00 EDT -0400 |
      | ARI-DST-153 | 2040-11-04 01:30:00 EDT | -24 hours  | 2040-11-03 01:30:00 EDT -0400 |
      | ARI-DST-154 | 2040-11-04 01:30:00 EST | 1 hour     | 2040-11-04 02:30:00 EST -0500 |
      | ARI-DST-155 | 2040-11-04 01:30:00 EST | 1 day      | 2040-11-05 01:30:00 EST -0500 |
      | ARI-DST-156 | 2040-11-04 01:30:00 EST | -1 day     | 2040-11-03 01:30:00 EDT -0400 |
      | ARI-DST-157 | 2040-11-04 01:30:00 EST | -1 hour    | 2040-11-04 01:30:00 EDT -0400 |
      | ARI-DST-158 | 2040-11-04 01:30:00 EST | -2 hours   | 2040-11-04 00:30:00 EDT -0400 |

  @suspected-bug
  Scenario Outline: Start from a chosen side of a repeated hour: refused without a reported reason differs from the independent answer [<case>]
    Given the date "<date>"
    When I add "<interval>"
    Then the date with its zone is refused

    Examples:
      | case        | date                    | interval | independent result            |
      | ARI-DST-159 | 2040-11-04 01:30:00 EDT | 0 hours  | 2040-11-04 01:30:00 EDT -0400 |
      | ARI-DST-160 | 2040-11-04 01:30:00 EST | 0 hours  | 2040-11-04 01:30:00 EST -0500 |

  Scenario Outline: The three differences over a change [<case>]
    Given the date "<from> <zone>"
    And the second date "<to> <zone>"
    Then the exact difference from the date to the second date is "<exact>"
    And the semi difference from the date to the second date is "<semi>"
    And the approx difference from the date to the second date is "<approx>"

    Examples:
      | case        | zone                | from                | to                  | exact             | semi            | approx            |
      | ARI-DST-161 | America/New_York    | 2040-03-10 12:00:00 | 2040-03-11 12:00:00 | 0:0:0:0:23:0:0    | 0:0:0:1:0:0:0   | 0:0:0:1:0:0:0     |
      | ARI-DST-162 | America/New_York    | 2040-03-11 01:59:59 | 2040-03-11 03:00:00 | 0:0:0:0:0:0:1     | 0:0:0:0:1:0:1   | 0:0:0:0:1:0:1     |
      | ARI-DST-163 | America/New_York    | 2040-03-11 00:00:00 | 2040-03-12 00:00:00 | 0:0:0:0:23:0:0    | 0:0:0:1:0:0:0   | 0:0:0:1:0:0:0     |
      | ARI-DST-164 | America/New_York    | 2040-11-04 00:00:00 | 2040-11-05 00:00:00 | 0:0:0:0:25:0:0    | 0:0:0:1:0:0:0   | 0:0:0:1:0:0:0     |
      | ARI-DST-165 | America/New_York    | 2040-11-04 00:59:59 | 2040-11-04 02:00:00 | 0:0:0:0:2:0:1     | 0:0:0:0:1:0:1   | 0:0:0:0:1:0:1     |
      | ARI-DST-166 | America/New_York    | 2040-11-03 01:30:00 | 2040-11-04 01:30:00 | 0:0:0:0:25:0:0    | 0:0:0:1:0:0:0   | 0:0:0:1:0:0:0     |
      | ARI-DST-167 | America/New_York    | 2040-01-01 00:00:00 | 2041-01-01 00:00:00 | 0:0:0:0:8784:0:0  | 0:0:52:2:0:0:0  | 1:0:0:0:0:0:0     |
      | ARI-DST-168 | America/New_York    | 2040-03-01 00:00:00 | 2040-12-01 00:00:00 | 0:0:0:0:6600:0:0  | 0:0:39:2:0:0:0  | 0:9:0:0:0:0:0     |
      | ARI-DST-169 | Pacific/Apia        | 2011-12-29 12:00:00 | 2011-12-31 12:00:00 | 0:0:0:0:24:0:0    | 0:0:0:2:0:0:0   | 0:0:0:2:0:0:0     |
      | ARI-DST-170 | Pacific/Apia        | 2011-12-01 00:00:00 | 2012-01-01 00:00:00 | 0:0:0:0:720:0:0   | 0:0:4:3:0:0:0   | 0:1:0:0:0:0:0     |
      | ARI-DST-171 | Pacific/Kiritimati  | 1994-12-30 23:59:59 | 1995-01-01 00:00:00 | 0:0:0:0:0:0:1     | 0:0:0:1:0:0:1   | 0:1:-4:1:23:59:59 |
      | ARI-DST-172 | Australia/Lord_Howe | 2040-04-01 00:00:00 | 2040-04-01 12:00:00 | 0:0:0:0:12:30:0   | 0:0:0:0:12:0:0  | 0:0:0:0:12:0:0    |
      | ARI-DST-173 | Australia/Lord_Howe | 2040-10-07 01:59:59 | 2040-10-07 02:30:00 | 0:0:0:0:0:0:1     | 0:0:0:0:0:30:1  | 0:0:0:0:0:30:1    |
      | ARI-DST-174 | Antarctica/Troll    | 2040-03-25 00:59:59 | 2040-03-25 03:00:00 | 0:0:0:0:0:0:1     | 0:0:0:0:2:0:1   | 0:0:0:0:2:0:1     |
      | ARI-DST-175 | Antarctica/Troll    | 2040-10-27 12:00:00 | 2040-10-28 12:00:00 | 0:0:0:0:26:0:0    | 0:0:0:1:0:0:0   | 0:0:0:1:0:0:0     |
      | ARI-DST-176 | Asia/Kathmandu      | 1985-12-31 23:59:59 | 1986-01-01 00:15:00 | 0:0:0:0:0:0:1     | 0:0:0:0:0:15:1  | 0:1:-4:2:23:44:59 |
      | ARI-DST-177 | Asia/Kolkata        | 2040-03-11 00:00:00 | 2040-03-12 00:00:00 | 0:0:0:0:24:0:0    | 0:0:0:1:0:0:0   | 0:0:0:1:0:0:0     |
      | ARI-DST-178 | Europe/London       | 1968-02-18 01:59:59 | 1968-02-18 03:00:00 | 0:0:0:0:0:0:1     | 0:0:0:0:1:0:1   | 0:0:0:0:1:0:1     |
      | ARI-DST-179 | Europe/London       | 1968-01-01 00:00:00 | 1972-01-01 00:00:00 | 0:0:0:0:35064:0:0 | 0:0:208:5:0:0:0 | 4:0:0:0:0:0:0     |

  @suspected-bug
  Scenario Outline: The three differences over a change: differs from the independent answer [<case>]
    Whole days of the calendar were expected; the reference treats a skipped reading as 24 hours after the day before.
    Given the date "<from> <zone>"
    And the second date "<to> <zone>"
    Then the exact difference from the date to the second date is "<exact>"
    And the semi difference from the date to the second date is "<semi>"
    And the approx difference from the date to the second date is "<approx>"

    Examples:
      | case        | zone             | from                | to                  | exact           | semi          | approx        | independent semi | independent approx |
      | ARI-DST-180 | America/New_York | 2040-02-11 02:30:00 | 2040-03-11 03:30:00 | 0:0:0:0:696:0:0 | 0:0:4:1:0:0:0 | 0:1:0:0:2:0:0 | 0:0:4:1:1:0:0    | 0:1:0:0:1:0:0      |

  Scenario Outline: The three differences between clocks in two zones [<case>]
    The independent answer first carries the second date to the zone of the first.
    Given the date "<from>"
    And the second date "<to>"
    Then the exact difference from the date to the second date is "<exact>"
    And the semi difference from the date to the second date is "<semi>"
    And the approx difference from the date to the second date is "<approx>"

    Examples:
      | case        | from                                   | to                                    | exact           | semi           | approx         |
      | ARI-DST-181 | 2040-03-11 01:59:59 America/New_York   | 2040-03-11 07:00:00 Etc/UTC           | 0:0:0:0:0:0:1   | 0:0:0:0:0:0:1  | 0:0:0:0:0:0:1  |
      | ARI-DST-182 | 2040-07-01 12:00:00 America/New_York   | 2040-07-01 12:00:00 Europe/London     | 0:0:0:0:-5:0:0  | 0:0:0:0:-5:0:0 | 0:0:0:0:-5:0:0 |
      | ARI-DST-183 | 2040-01-01 00:00:00 Pacific/Kiritimati | 2039-12-31 00:00:00 Pacific/Pago_Pago | 0:0:0:0:1:0:0   | 0:0:0:0:1:0:0  | 0:0:0:0:1:0:0  |
      | ARI-DST-184 | 2040-03-15 12:00:00 America/New_York   | 2040-03-15 12:00:00 Europe/London     | 0:0:0:0:-4:0:0  | 0:0:0:0:-4:0:0 | 0:0:0:0:-4:0:0 |
      | ARI-DST-185 | 2040-11-01 12:00:00 Europe/London      | 2040-11-10 12:00:00 America/New_York  | 0:0:0:0:221:0:0 | 0:0:1:2:5:0:0  | 0:0:1:2:5:0:0  |

  @suspected-bug
  Scenario Outline: The three differences between clocks in two zones: differs from the independent answer [<case>]
    The independent answer first carries the second date to the zone of the first.
    The reference counts calendar units in universal time instead.
    Given the date "<from>"
    And the second date "<to>"
    Then the exact difference from the date to the second date is "<exact>"
    And the semi difference from the date to the second date is "<semi>"
    And the approx difference from the date to the second date is "<approx>"

    Examples:
      | case        | from                                    | to                                 | exact           | semi            | approx          | independent approx |
      | ARI-DST-186 | 2040-01-01 00:00:00 Asia/Kolkata        | 2040-01-01 00:00:00 Asia/Kathmandu | 0:0:0:0:0:-15:0 | 0:0:0:0:0:-15:0 | 0:0:0:0:0:-15:0 | 0:-1:+4:2:23:45:0  |
      | ARI-DST-187 | 2040-02-28 23:00:00 America/Los_Angeles | 2040-03-01 07:00:00 Etc/UTC        | 0:0:0:0:24:0:0  | 0:0:0:1:0:0:0   | 0:1:-4:0:0:0:0  | 0:0:0:1:0:0:0      |
      | ARI-DST-188 | 2040-03-31 23:00:00 America/New_York    | 2040-04-30 23:00:00 Asia/Tokyo     | 0:0:0:0:707:0:0 | 0:0:4:1:11:0:0  | 0:0:4:1:11:0:0  | 0:1:0:0:-13:0:0    |
      | ARI-DST-189 | 2040-12-31 23:59:59 America/St_Johns    | 2041-01-01 03:30:00 Etc/UTC        | 0:0:0:0:0:0:1   | 0:0:0:0:0:0:1   | 0:0:0:0:0:0:1   | 0:1:-4:2:23:59:59  |
