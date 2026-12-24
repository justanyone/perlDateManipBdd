@edge-zones
Feature: Zone names, offsets and yearly change lists
  Offsets east of Greenwich are positive; names of the form Etc/GMT+5 count the other way.

  Scenario Outline: Find a zone from a name, an abbreviation or an offset [<case>]
    Then the zone named by "<hints>" is "<zone>"

    Examples:
      | case        | hints             | zone                |
      | ZON-NAM-001 | America/New_York  | America/New_York    |
      | ZON-NAM-002 | america/new_york  | America/New_York    |
      | ZON-NAM-003 | US/Eastern        | America/New_York    |
      | ZON-NAM-004 | GB                | Europe/London       |
      | ZON-NAM-005 | Zulu              | Etc/UTC             |
      | ZON-NAM-006 | Z                 | Z                   |
      | ZON-NAM-007 | UTC               | Etc/UTC             |
      | ZON-NAM-008 | GMT               | Etc/GMT             |
      | ZON-NAM-009 | GMT+5             | Etc/GMT+5           |
      | ZON-NAM-010 | Etc/GMT+5         | Etc/GMT+5           |
      | ZON-NAM-011 | Etc/GMT-14        | Etc/GMT-14          |
      | ZON-NAM-012 | EST               | America/Panama      |
      | ZON-NAM-013 | EDT               | America/New_York    |
      | ZON-NAM-014 | EST5EDT           | America/New_York    |
      | ZON-NAM-015 | CST               | America/Chicago     |
      | ZON-NAM-016 | CDT               | America/Chicago     |
      | ZON-NAM-017 | IST               | Asia/Kolkata        |
      | ZON-NAM-018 | BST               | Europe/London       |
      | ZON-NAM-019 | MSK               | Europe/Moscow       |
      | ZON-NAM-020 | AEST              | Australia/Melbourne |
      | ZON-NAM-021 | AEDT              | Australia/Melbourne |
      | ZON-NAM-022 | ACST              | Australia/Adelaide  |
      | ZON-NAM-023 | NZST              | Pacific/Auckland    |
      | ZON-NAM-024 | NZDT              | Pacific/Auckland    |
      | ZON-NAM-025 | HST               | Pacific/Honolulu    |
      | ZON-NAM-026 | AKST              | America/Anchorage   |
      | ZON-NAM-027 | +0530             | Asia/Colombo        |
      | ZON-NAM-028 | +05:45            | Asia/Kathmandu      |
      | ZON-NAM-029 | -0330             | America/St_Johns    |
      | ZON-NAM-030 | +1400             | Pacific/Kiritimati  |
      | ZON-NAM-031 | -1200             | Etc/GMT-12          |
      | ZON-NAM-032 | +1245             | Pacific/Chatham     |
      | ZON-NAM-033 | -09:30            | Pacific/Marquesas   |
      | ZON-NAM-034 | +0845             | Australia/Eucla     |
      | ZON-NAM-035 | +1030             | Australia/Lord_Howe |
      | ZON-NAM-036 | +0000             | Europe/Lisbon       |
      | ZON-NAM-037 | -0000             | Europe/Lisbon       |
      | ZON-NAM-038 | +05:30:00         | Asia/Colombo        |
      | ZON-NAM-039 | Asia/Calcutta     | Asia/Kolkata        |
      | ZON-NAM-040 | Asia/Katmandu     | Asia/Kathmandu      |
      | ZON-NAM-041 | Asia/Saigon       | Asia/Ho_Chi_Minh    |
      | ZON-NAM-042 | Europe/Kiev       | Europe/Kyiv         |
      | ZON-NAM-043 | Europe/Kyiv       | Europe/Kyiv         |
      | ZON-NAM-044 | Turkey            | Europe/Istanbul     |
      | ZON-NAM-045 | Eire              | Europe/Dublin       |
      | ZON-NAM-046 | PRC               | Asia/Shanghai       |
      | ZON-NAM-047 | Navajo            | America/Denver      |
      | ZON-NAM-048 | America/Godthab   | America/Nuuk        |
      | ZON-NAM-049 | Pacific/Enderbury | Pacific/Kanton      |

  Scenario Outline: A hint about daylight time or the date changes the zone found [<case>]
    Then the zone named by "<hints>" is "<zone>"

    Examples:
      | case        | hints          | zone                |
      | ZON-NAM-050 | EST, stdonly   | America/Panama      |
      | ZON-NAM-051 | EST, dstonly   | America/Panama      |
      | ZON-NAM-052 | EDT, dstonly   | America/New_York    |
      | ZON-NAM-053 | -0400, stdonly | America/Puerto_Rico |
      | ZON-NAM-054 | -0400, dstonly | America/New_York    |
      | ZON-NAM-055 | -0400, std     | America/Puerto_Rico |
      | ZON-NAM-056 | -0400, dst     | America/New_York    |
      | ZON-NAM-057 | +0100, stdonly | Europe/Brussels     |
      | ZON-NAM-058 | +0100, dstonly | Europe/Lisbon       |
      | ZON-NAM-059 | +0200, dstonly | Europe/Brussels     |
      | ZON-NAM-060 | +1000, dstonly | Asia/Chita          |
      | ZON-NAM-061 | +1100, dstonly | Australia/Melbourne |
      | ZON-NAM-062 | -0500, dstonly | America/Chicago     |
      | ZON-NAM-063 | IST, dstonly   | Europe/Dublin       |
      | ZON-NAM-064 | IST, stdonly   | Asia/Kolkata        |
      | ZON-NAM-065 | BST, stdonly   | Europe/London       |
      | ZON-NAM-066 | BST, dstonly   | Europe/London       |

  Scenario Outline: A hint about daylight time or the date changes the zone found: refused [<case>]
    Then the zone named by "<hints>" is refused

    Examples:
      | case        | hints        |
      | ZON-NAM-067 | EDT, stdonly |

  Scenario Outline: The zone found for a label on a date [<case>]
    Then the zone named by "<hints>" is "<zone>"

    Examples:
      | case        | hints                      | zone                  |
      | ZON-NAM-068 | EST, 2040-01-15 12:00:00   | America/Panama        |
      | ZON-NAM-069 | EST, 2040-07-15 12:00:00   | America/Panama        |
      | ZON-NAM-070 | EST, 1974-01-15 12:00:00   | America/Panama        |
      | ZON-NAM-071 | EDT, 2040-07-15 12:00:00   | America/New_York      |
      | ZON-NAM-072 | EDT, 1974-01-15 12:00:00   | America/New_York      |
      | ZON-NAM-073 | BST, 2040-07-15 12:00:00   | Europe/London         |
      | ZON-NAM-074 | BST, 1970-01-15 12:00:00   | Europe/London         |
      | ZON-NAM-075 | GMT, 2040-01-15 12:00:00   | Etc/GMT               |
      | ZON-NAM-076 | GMT, 2040-07-15 12:00:00   | Etc/GMT               |
      | ZON-NAM-077 | MSK, 2012-01-15 12:00:00   | Europe/Moscow         |
      | ZON-NAM-078 | MSK, 2020-01-15 12:00:00   | Europe/Moscow         |
      | ZON-NAM-079 | WET, 2040-01-15 12:00:00   | Europe/Lisbon         |
      | ZON-NAM-080 | CET, 1994-01-15 12:00:00   | Europe/Brussels       |
      | ZON-NAM-081 | CET, 2040-01-15 12:00:00   | Europe/Brussels       |
      | ZON-NAM-082 | IST, 2040-01-15 12:00:00   | Asia/Kolkata          |
      | ZON-NAM-083 | IST, 2040-07-15 12:00:00   | Asia/Kolkata          |
      | ZON-NAM-084 | IST, 1944-01-15 12:00:00   | Europe/Dublin         |
      | ZON-NAM-085 | -0400, 2040-07-15 12:00:00 | America/New_York      |
      | ZON-NAM-086 | -0400, 2040-01-15 12:00:00 | America/Santo_Domingo |
      | ZON-NAM-087 | +0530, 2040-01-15 12:00:00 | Asia/Colombo          |
      | ZON-NAM-088 | +0530, 1990-01-15 12:00:00 | Asia/Colombo          |
      | ZON-NAM-089 | +0545, 2040-01-15 12:00:00 | Asia/Kathmandu        |
      | ZON-NAM-090 | +1245, 2040-06-15 12:00:00 | Pacific/Chatham       |
      | ZON-NAM-091 | +1345, 2040-01-15 12:00:00 | Pacific/Chatham       |
      | ZON-NAM-092 | HKT, 2040-01-15 12:00:00   | Asia/Hong_Kong        |
      | ZON-NAM-093 | KST, 2040-01-15 12:00:00   | Asia/Seoul            |
      | ZON-NAM-094 | +0830, 2016-01-15 12:00:00 | Asia/Pyongyang        |
      | ZON-NAM-095 | -0430, 2010-01-15 12:00:00 | America/Caracas       |

  Scenario Outline: The zone found for a label on a date: refused [<case>]
    Then the zone named by "<hints>" is refused

    Examples:
      | case        | hints                      |
      | ZON-NAM-096 | EDT, 2040-01-15 12:00:00   |
      | ZON-NAM-097 | BST, 2040-01-15 12:00:00   |
      | ZON-NAM-098 | +0545, 1985-01-15 12:00:00 |
      | ZON-NAM-099 | +1245, 2040-01-15 12:00:00 |
      | ZON-NAM-100 | +1345, 2040-06-15 12:00:00 |
      | ZON-NAM-101 | +0830, 2040-01-15 12:00:00 |
      | ZON-NAM-102 | -0430, 2040-01-15 12:00:00 |

  Scenario Outline: A hint that no zone fits: refused [<case>]
    Then the zone named by "<hints>" is refused

    Examples:
      | case        | hints            |
      | ZON-NAM-103 | XST              |
      | ZON-NAM-104 | America/Atlantis |
      | ZON-NAM-105 | +2500            |
      | ZON-NAM-106 | +0560            |
      | ZON-NAM-107 | +1430            |
      | ZON-NAM-108 | +0010            |
      | ZON-NAM-109 | +                |

  Scenario Outline: A hint that no zone fits [<case>]
    Then the zone named by "<hints>" is "<zone>"

    Examples:
      | case        | hints | zone        |
      | ZON-NAM-110 | -1300 | Etc/GMT-13  |
      | ZON-NAM-111 | 5     | Asia/Almaty |

  Scenario Outline: The sign of a zone name in the Etc area [<case>]
    Then the rule in "<zone>" at universal time "2040-01-01 00:00:00" is "<rule>"

    Examples:
      | case        | zone     | rule                   |
      | ZON-NAM-112 | Etc/GMT  | GMT +00:00 daylight no |
      | ZON-NAM-113 | Etc/GMT0 | GMT +00:00 daylight no |

  @suspected-bug
  Scenario Outline: The sign of a zone name in the Etc area: differs from the independent answer [<case>]
    In the tz database the names count hours west of Greenwich.
    Then the rule in "<zone>" at universal time "2040-01-01 00:00:00" is "<rule>"

    Examples:
      | case        | zone       | rule                      | independent rule          |
      | ZON-NAM-114 | Etc/GMT+1  | GMT+1 +01:00 daylight no  | GMT+1 -01:00 daylight no  |
      | ZON-NAM-115 | Etc/GMT-1  | GMT-1 -01:00 daylight no  | GMT-1 +01:00 daylight no  |
      | ZON-NAM-116 | Etc/GMT+12 | GMT+12 +12:00 daylight no | GMT+12 -12:00 daylight no |
      | ZON-NAM-117 | Etc/GMT-14 | GMT-14 -14:00 daylight no | GMT-14 +14:00 daylight no |

  Scenario Outline: Every change of a zone during one year [<case>]
    Then the list of changes in "<zone>" during <year> is "<changes>"

    Examples:
      | case        | zone                       | year | changes                                                                                                                           |
      | ZON-NAM-118 | Africa/Casablanca          | 2030 | none                                                                                                                              |
      | ZON-NAM-119 | Africa/Cairo               | 2010 | 2010-04-29 22:00:00 EEST +03:00; 2010-08-10 21:00:00 EET +02:00; 2010-09-09 22:00:00 EEST +03:00; 2010-09-30 21:00:00 EET +02:00  |
      | ZON-NAM-120 | Africa/Cairo               | 2014 | 2014-05-15 22:00:00 EEST +03:00; 2014-06-26 21:00:00 EET +02:00; 2014-07-31 22:00:00 EEST +03:00; 2014-09-25 21:00:00 EET +02:00  |
      | ZON-NAM-121 | Africa/Cairo               | 2024 | 2024-04-25 22:00:00 EEST +03:00; 2024-10-31 21:00:00 EET +02:00                                                                   |
      | ZON-NAM-122 | Asia/Gaza                  | 2011 | 2011-03-31 22:01:00 EEST +03:00; 2011-07-31 21:00:00 EET +02:00                                                                   |
      | ZON-NAM-123 | Asia/Tokyo                 | 2040 | none                                                                                                                              |
      | ZON-NAM-124 | Asia/Hong_Kong             | 1941 | 1941-06-14 19:00:00 HKST +09:00; 1941-09-30 19:00:00 HKWT +08:30; 1941-12-24 15:30:00 JST +09:00                                  |
      | ZON-NAM-125 | Europe/London              | 1947 | 1947-03-16 02:00:00 BST +01:00; 1947-04-13 01:00:00 BDST +02:00; 1947-08-10 01:00:00 BST +01:00; 1947-11-02 02:00:00 GMT +00:00   |
      | ZON-NAM-126 | Europe/London              | 1969 | none                                                                                                                              |
      | ZON-NAM-127 | Europe/Berlin              | 1945 | 1945-04-02 01:00:00 CEST +02:00; 1945-05-24 00:00:00 CEMT +03:00; 1945-09-24 00:00:00 CEST +02:00; 1945-11-18 01:00:00 CET +01:00 |
      | ZON-NAM-128 | Europe/Moscow              | 1919 | 1919-05-31 19:28:41 MDST +04:31:19; 1919-07-01 00:00:00 MSD +04:00; 1919-08-15 20:00:00 MSK +03:00                                |
      | ZON-NAM-129 | Europe/Moscow              | 1981 | 1981-03-31 21:00:00 MSD +04:00; 1981-09-30 20:00:00 MSK +03:00                                                                    |
      | ZON-NAM-130 | Antarctica/Troll           | 2039 | 2039-03-27 01:00:00 +02 +02:00; 2039-10-30 01:00:00 +00 +00:00                                                                    |
      | ZON-NAM-131 | Antarctica/Troll           | 2005 | 2005-02-12 00:00:00 +00 +00:00; 2005-03-27 01:00:00 +02 +02:00; 2005-10-30 01:00:00 +00 +00:00                                    |
      | ZON-NAM-132 | America/Argentina/San_Luis | 2008 | 2008-01-21 02:00:00 -03 -03:00; 2008-03-09 03:00:00 -04 -04:00; 2008-10-12 04:00:00 -03 -03:00                                    |
      | ZON-NAM-133 | America/Sao_Paulo          | 2020 | none                                                                                                                              |
      | ZON-NAM-134 | Pacific/Fiji               | 2014 | 2014-01-18 13:00:00 +12 +12:00; 2014-11-01 14:00:00 +13 +13:00                                                                    |
      | ZON-NAM-135 | Pacific/Kwajalein          | 1993 | 1993-08-21 12:00:00 +12 +12:00                                                                                                    |
      | ZON-NAM-136 | Etc/GMT-14                 | 2040 | none                                                                                                                              |
      | ZON-NAM-137 | Asia/Tehran                | 2021 | 2021-03-21 20:30:00 +0430 +04:30; 2021-09-21 19:30:00 +0330 +03:30                                                                |
      | ZON-NAM-138 | Asia/Tehran                | 2023 | none                                                                                                                              |
      | ZON-NAM-139 | America/Vancouver          | 2026 | 2026-03-08 10:00:00 PDT -07:00; 2026-11-01 09:00:00 MST -07:00                                                                    |
      | ZON-NAM-140 | America/Vancouver          | 2027 | none                                                                                                                              |
      | ZON-NAM-141 | Europe/Lisbon              | 1943 | 1943-03-13 23:00:00 WEST +01:00; 1943-04-17 22:00:00 WEMT +02:00; 1943-08-28 22:00:00 WEST +01:00; 1943-10-30 23:00:00 WET +00:00 |
      | ZON-NAM-142 | America/New_York           | 2037 | 2037-03-08 07:00:00 EDT -04:00; 2037-11-01 06:00:00 EST -05:00                                                                    |
      | ZON-NAM-143 | America/New_York           | 2038 | 2038-03-14 07:00:00 EDT -04:00; 2038-11-07 06:00:00 EST -05:00                                                                    |
      | ZON-NAM-144 | America/New_York           | 2100 | 2100-03-14 07:00:00 EDT -04:00; 2100-11-07 06:00:00 EST -05:00                                                                    |
      | ZON-NAM-145 | Australia/Sydney           | 2100 | 2100-04-03 16:00:00 AEST +10:00; 2100-10-02 16:00:00 AEDT +11:00                                                                  |
      | ZON-NAM-146 | Asia/Jerusalem             | 2100 | 2100-03-26 00:00:00 IDT +03:00; 2100-10-30 23:00:00 IST +02:00                                                                    |
      | ZON-NAM-147 | Asia/Jerusalem             | 2039 | 2039-03-25 00:00:00 IDT +03:00; 2039-10-29 23:00:00 IST +02:00                                                                    |
