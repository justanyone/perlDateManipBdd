@edge-zones
Feature: Local clocks that a change skips or repeats
  A skipped clock names no instant and is refused. A repeated clock names two; the
  daylight or standard side is asked for.

  Scenario Outline: The first and last second that a change skips: refused [<case>]
    When I read the date "<clock> <zone>"
    Then the request is refused

    Examples:
      | case         | zone                       | clock               |
      | ZON-WALL-001 | America/Anchorage          | 1983-04-24 02:00:00 |
      | ZON-WALL-002 | America/Anchorage          | 1983-04-24 02:59:59 |
      | ZON-WALL-003 | America/Caracas            | 2016-05-01 02:30:00 |
      | ZON-WALL-004 | America/Caracas            | 2016-05-01 02:59:59 |
      | ZON-WALL-005 | America/Sao_Paulo          | 2018-11-04 00:00:00 |
      | ZON-WALL-006 | America/Sao_Paulo          | 2018-11-04 00:59:59 |
      | ZON-WALL-007 | America/Santiago           | 2023-09-03 00:00:00 |
      | ZON-WALL-008 | America/Santiago           | 2023-09-03 00:59:59 |
      | ZON-WALL-009 | America/Asuncion           | 2024-10-06 00:00:00 |
      | ZON-WALL-010 | America/Asuncion           | 2024-10-06 00:59:59 |
      | ZON-WALL-011 | America/Punta_Arenas       | 2016-08-14 00:00:00 |
      | ZON-WALL-012 | America/Punta_Arenas       | 2016-08-14 00:59:59 |
      | ZON-WALL-013 | America/Mexico_City        | 2022-04-03 02:00:00 |
      | ZON-WALL-014 | America/Mexico_City        | 2022-04-03 02:59:59 |
      | ZON-WALL-015 | America/Nuuk               | 2023-03-25 22:00:00 |
      | ZON-WALL-016 | America/Nuuk               | 2023-03-25 22:59:59 |
      | ZON-WALL-017 | America/Miquelon           | 1987-04-05 02:00:00 |
      | ZON-WALL-018 | America/Miquelon           | 1987-04-05 02:59:59 |
      | ZON-WALL-019 | America/Adak               | 1983-04-24 02:00:00 |
      | ZON-WALL-020 | America/Adak               | 1983-04-24 02:59:59 |
      | ZON-WALL-021 | America/New_York           | 1942-02-09 02:00:00 |
      | ZON-WALL-022 | America/New_York           | 1942-02-09 02:59:59 |
      | ZON-WALL-023 | America/Los_Angeles        | 1974-01-06 02:00:00 |
      | ZON-WALL-024 | America/Los_Angeles        | 1974-01-06 02:59:59 |
      | ZON-WALL-025 | America/Phoenix            | 1944-04-01 00:01:00 |
      | ZON-WALL-026 | America/Phoenix            | 1944-04-01 01:00:59 |
      | ZON-WALL-027 | America/Iqaluit            | 1999-04-04 02:00:00 |
      | ZON-WALL-028 | America/Iqaluit            | 1999-04-04 02:59:59 |
      | ZON-WALL-029 | America/Vancouver          | 2026-03-08 02:00:00 |
      | ZON-WALL-030 | America/Vancouver          | 2026-03-08 02:59:59 |
      | ZON-WALL-031 | Antarctica/Troll           | 2040-03-25 01:00:00 |
      | ZON-WALL-032 | Antarctica/Troll           | 2040-03-25 02:59:59 |
      | ZON-WALL-033 | Antarctica/Casey           | 2018-10-07 04:00:00 |
      | ZON-WALL-034 | Antarctica/Casey           | 2018-10-07 06:59:59 |
      | ZON-WALL-035 | Asia/Pyongyang             | 2018-05-04 23:30:00 |
      | ZON-WALL-036 | Asia/Pyongyang             | 2018-05-04 23:59:59 |
      | ZON-WALL-037 | Asia/Tehran                | 2022-03-22 00:00:00 |
      | ZON-WALL-038 | Asia/Tehran                | 2022-03-22 00:59:59 |
      | ZON-WALL-039 | Asia/Amman                 | 2022-02-25 00:00:00 |
      | ZON-WALL-040 | Asia/Amman                 | 2022-02-25 00:59:59 |
      | ZON-WALL-041 | Asia/Damascus              | 2022-03-25 00:00:00 |
      | ZON-WALL-042 | Asia/Damascus              | 2022-03-25 00:59:59 |
      | ZON-WALL-043 | Asia/Beirut                | 2023-03-26 00:00:00 |
      | ZON-WALL-044 | Asia/Beirut                | 2023-03-26 00:59:59 |
      | ZON-WALL-045 | Asia/Gaza                  | 2023-04-29 02:00:00 |
      | ZON-WALL-046 | Asia/Gaza                  | 2023-04-29 02:59:59 |
      | ZON-WALL-047 | Asia/Jerusalem             | 2040-03-23 02:00:00 |
      | ZON-WALL-048 | Asia/Jerusalem             | 2040-03-23 02:59:59 |
      | ZON-WALL-049 | Asia/Dhaka                 | 2009-06-19 23:00:00 |
      | ZON-WALL-050 | Asia/Dhaka                 | 2009-06-19 23:59:59 |
      | ZON-WALL-051 | Asia/Hong_Kong             | 1941-06-15 03:00:00 |
      | ZON-WALL-052 | Asia/Hong_Kong             | 1941-06-15 03:59:59 |
      | ZON-WALL-053 | Asia/Hong_Kong             | 1941-12-25 00:00:00 |
      | ZON-WALL-054 | Asia/Hong_Kong             | 1941-12-25 00:29:59 |
      | ZON-WALL-055 | Asia/Singapore             | 1981-12-31 23:30:00 |
      | ZON-WALL-056 | Asia/Singapore             | 1981-12-31 23:59:59 |
      | ZON-WALL-057 | Africa/Cairo               | 2010-04-30 00:00:00 |
      | ZON-WALL-058 | Africa/Cairo               | 2010-04-30 00:59:59 |
      | ZON-WALL-059 | Africa/Cairo               | 2010-09-10 00:00:00 |
      | ZON-WALL-060 | Africa/Cairo               | 2010-09-10 00:59:59 |
      | ZON-WALL-061 | Africa/Cairo               | 2023-04-28 00:00:00 |
      | ZON-WALL-062 | Africa/Cairo               | 2023-04-28 00:59:59 |
      | ZON-WALL-063 | Africa/Casablanca          | 2026-03-22 02:00:00 |
      | ZON-WALL-064 | Africa/Casablanca          | 2026-03-22 02:59:59 |
      | ZON-WALL-065 | Africa/El_Aaiun            | 2024-04-14 02:00:00 |
      | ZON-WALL-066 | Africa/El_Aaiun            | 2024-04-14 02:59:59 |
      | ZON-WALL-067 | Africa/Sao_Tome            | 2018-01-01 01:00:00 |
      | ZON-WALL-068 | Africa/Sao_Tome            | 2018-01-01 01:59:59 |
      | ZON-WALL-069 | Africa/Windhoek            | 1994-09-04 02:00:00 |
      | ZON-WALL-070 | Africa/Windhoek            | 1994-09-04 02:59:59 |
      | ZON-WALL-071 | Africa/Windhoek            | 2017-09-03 02:00:00 |
      | ZON-WALL-072 | Africa/Windhoek            | 2017-09-03 02:59:59 |
      | ZON-WALL-073 | Africa/Monrovia            | 1972-01-07 00:00:00 |
      | ZON-WALL-074 | Africa/Monrovia            | 1972-01-07 00:44:29 |
      | ZON-WALL-075 | Africa/Johannesburg        | 1943-09-19 02:00:00 |
      | ZON-WALL-076 | Africa/Johannesburg        | 1943-09-19 02:59:59 |
      | ZON-WALL-077 | Atlantic/Azores            | 1983-03-27 00:00:00 |
      | ZON-WALL-078 | Atlantic/Azores            | 1983-03-27 00:59:59 |
      | ZON-WALL-079 | Atlantic/Stanley           | 2010-09-05 02:00:00 |
      | ZON-WALL-080 | Atlantic/Stanley           | 2010-09-05 02:59:59 |
      | ZON-WALL-081 | Australia/Adelaide         | 2008-10-05 02:00:00 |
      | ZON-WALL-082 | Australia/Adelaide         | 2008-10-05 02:59:59 |
      | ZON-WALL-083 | Australia/Lord_Howe        | 1985-10-27 02:00:00 |
      | ZON-WALL-084 | Australia/Lord_Howe        | 1985-10-27 02:29:59 |
      | ZON-WALL-085 | Australia/Perth            | 2006-12-03 02:00:00 |
      | ZON-WALL-086 | Australia/Perth            | 2006-12-03 02:59:59 |
      | ZON-WALL-087 | Europe/London              | 1941-05-04 02:00:00 |
      | ZON-WALL-088 | Europe/London              | 1941-05-04 02:59:59 |
      | ZON-WALL-089 | Europe/London              | 1947-03-16 02:00:00 |
      | ZON-WALL-090 | Europe/London              | 1947-03-16 02:59:59 |
      | ZON-WALL-091 | Europe/London              | 1947-04-13 02:00:00 |
      | ZON-WALL-092 | Europe/London              | 1947-04-13 02:59:59 |
      | ZON-WALL-093 | Europe/London              | 1968-02-18 02:00:00 |
      | ZON-WALL-094 | Europe/London              | 1968-02-18 02:59:59 |
      | ZON-WALL-095 | Europe/Berlin              | 1945-04-02 02:00:00 |
      | ZON-WALL-096 | Europe/Berlin              | 1945-04-02 02:59:59 |
      | ZON-WALL-097 | Europe/Berlin              | 1945-05-24 02:00:00 |
      | ZON-WALL-098 | Europe/Berlin              | 1945-05-24 02:59:59 |
      | ZON-WALL-099 | Europe/Berlin              | 1947-04-06 03:00:00 |
      | ZON-WALL-100 | Europe/Berlin              | 1947-04-06 03:59:59 |
      | ZON-WALL-101 | Europe/Berlin              | 1947-05-11 03:00:00 |
      | ZON-WALL-102 | Europe/Berlin              | 1947-05-11 03:59:59 |
      | ZON-WALL-103 | Europe/Dublin              | 1916-05-21 02:00:00 |
      | ZON-WALL-104 | Europe/Dublin              | 1916-05-21 02:59:59 |
      | ZON-WALL-105 | Europe/Lisbon              | 1992-03-29 01:00:00 |
      | ZON-WALL-106 | Europe/Lisbon              | 1992-03-29 01:59:59 |
      | ZON-WALL-107 | Europe/Moscow              | 1919-05-31 23:00:00 |
      | ZON-WALL-108 | Europe/Moscow              | 1919-05-31 23:59:59 |
      | ZON-WALL-109 | Europe/Moscow              | 2011-03-27 02:00:00 |
      | ZON-WALL-110 | Europe/Moscow              | 2011-03-27 02:59:59 |
      | ZON-WALL-111 | Europe/Istanbul            | 2016-03-27 03:00:00 |
      | ZON-WALL-112 | Europe/Istanbul            | 2016-03-27 03:59:59 |
      | ZON-WALL-113 | Europe/Paris               | 1940-02-25 02:00:00 |
      | ZON-WALL-114 | Europe/Paris               | 1940-02-25 02:59:59 |
      | ZON-WALL-115 | Europe/Paris               | 1940-06-14 23:00:00 |
      | ZON-WALL-116 | Europe/Paris               | 1940-06-14 23:59:59 |
      | ZON-WALL-117 | Europe/Warsaw              | 1944-04-03 02:00:00 |
      | ZON-WALL-118 | Europe/Warsaw              | 1944-04-03 02:59:59 |
      | ZON-WALL-119 | Europe/Chisinau            | 2022-03-27 03:00:00 |
      | ZON-WALL-120 | Europe/Chisinau            | 2022-03-27 03:59:59 |
      | ZON-WALL-121 | Pacific/Kwajalein          | 1993-08-21 00:00:00 |
      | ZON-WALL-122 | Pacific/Kwajalein          | 1993-08-21 23:59:59 |
      | ZON-WALL-123 | Pacific/Kiritimati         | 1994-12-31 00:00:00 |
      | ZON-WALL-124 | Pacific/Kiritimati         | 1994-12-31 23:59:59 |
      | ZON-WALL-125 | Pacific/Kanton             | 1994-12-31 00:00:00 |
      | ZON-WALL-126 | Pacific/Kanton             | 1994-12-31 23:59:59 |
      | ZON-WALL-127 | Pacific/Norfolk            | 2040-10-07 02:00:00 |
      | ZON-WALL-128 | Pacific/Norfolk            | 2040-10-07 02:59:59 |
      | ZON-WALL-129 | Pacific/Bougainville       | 2014-12-28 02:00:00 |
      | ZON-WALL-130 | Pacific/Bougainville       | 2014-12-28 02:59:59 |
      | ZON-WALL-131 | Pacific/Tongatapu          | 2016-11-06 02:00:00 |
      | ZON-WALL-132 | Pacific/Tongatapu          | 2016-11-06 02:59:59 |
      | ZON-WALL-133 | Pacific/Chatham            | 2040-09-30 02:45:00 |
      | ZON-WALL-134 | Pacific/Chatham            | 2040-09-30 03:44:59 |
      | ZON-WALL-135 | Pacific/Easter             | 2040-09-01 22:00:00 |
      | ZON-WALL-136 | Pacific/Easter             | 2040-09-01 22:59:59 |
      | ZON-WALL-137 | Pacific/Pitcairn           | 1998-04-27 00:00:00 |
      | ZON-WALL-138 | Pacific/Pitcairn           | 1998-04-27 00:29:59 |
      | ZON-WALL-139 | Pacific/Honolulu           | 1947-06-08 02:00:00 |
      | ZON-WALL-140 | Pacific/Honolulu           | 1947-06-08 02:29:59 |
      | ZON-WALL-141 | Asia/Manila                | 1844-12-31 00:00:00 |
      | ZON-WALL-142 | Asia/Manila                | 1844-12-31 23:59:59 |
      | ZON-WALL-143 | Asia/Tokyo                 | 1948-05-02 00:00:00 |
      | ZON-WALL-144 | Asia/Tokyo                 | 1948-05-02 00:59:59 |
      | ZON-WALL-145 | Asia/Shanghai              | 1988-04-17 02:00:00 |
      | ZON-WALL-146 | Asia/Shanghai              | 1988-04-17 02:59:59 |
      | ZON-WALL-147 | America/St_Johns           | 1988-04-03 00:01:00 |
      | ZON-WALL-148 | America/St_Johns           | 1988-04-03 02:00:59 |
      | ZON-WALL-149 | America/St_Johns           | 2011-03-13 00:01:00 |
      | ZON-WALL-150 | America/St_Johns           | 2011-03-13 01:00:59 |
      | ZON-WALL-151 | America/Havana             | 2012-04-01 00:00:00 |
      | ZON-WALL-152 | America/Havana             | 2012-04-01 00:59:59 |
      | ZON-WALL-153 | America/Argentina/San_Luis | 2008-10-12 00:00:00 |
      | ZON-WALL-154 | America/Argentina/San_Luis | 2008-10-12 00:59:59 |

  @suspected-bug
  Scenario Outline: The first and last second that a change skips: differs from the independent answer [<case>]
    When I read the date "<clock> <zone>"
    Then the request is "<result>"

    Examples:
      | case         | zone               | clock               | result              | independent result |
      | ZON-WALL-155 | Atlantic/Reykjavik | 1968-04-07 01:00:00 | 1968-04-07 01:00:00 | refused            |
      | ZON-WALL-156 | Atlantic/Reykjavik | 1968-04-07 01:59:59 | 1968-04-07 01:59:59 | refused            |

  Scenario Outline: The two readings of a clock that daylight saving repeats [<case>]
    Then the rule in "<zone>" at wall time "<clock>" counted as <side> time is "<rule>"

    Examples:
      | case         | zone                       | clock               | side     | rule                       |
      | ZON-WALL-157 | America/Sao_Paulo          | 2018-02-17 23:30:00 | daylight | -02 -02:00 daylight yes    |
      | ZON-WALL-158 | America/Sao_Paulo          | 2018-02-17 23:30:00 | standard | -03 -03:00 daylight no     |
      | ZON-WALL-159 | America/Santiago           | 2023-04-01 23:30:00 | daylight | -03 -03:00 daylight yes    |
      | ZON-WALL-160 | America/Santiago           | 2023-04-01 23:30:00 | standard | -04 -04:00 daylight no     |
      | ZON-WALL-161 | America/Asuncion           | 2024-03-23 23:30:00 | daylight | -03 -03:00 daylight yes    |
      | ZON-WALL-162 | America/Asuncion           | 2024-03-23 23:30:00 | standard | -04 -04:00 daylight no     |
      | ZON-WALL-163 | America/Punta_Arenas       | 2016-05-14 23:30:00 | daylight | -03 -03:00 daylight yes    |
      | ZON-WALL-164 | America/Punta_Arenas       | 2016-05-14 23:30:00 | standard | -04 -04:00 daylight no     |
      | ZON-WALL-165 | America/Mexico_City        | 2022-10-30 01:30:00 | daylight | CDT -05:00 daylight yes    |
      | ZON-WALL-166 | America/Mexico_City        | 2022-10-30 01:30:00 | standard | CST -06:00 daylight no     |
      | ZON-WALL-167 | America/Scoresbysund       | 2024-10-26 23:30:00 | daylight | -01 -01:00 daylight yes    |
      | ZON-WALL-168 | America/Scoresbysund       | 2024-10-26 23:30:00 | standard | -02 -02:00 daylight no     |
      | ZON-WALL-169 | America/Miquelon           | 1987-10-25 01:30:00 | daylight | -02 -02:00 daylight yes    |
      | ZON-WALL-170 | America/Miquelon           | 1987-10-25 01:30:00 | standard | -03 -03:00 daylight no     |
      | ZON-WALL-171 | America/New_York           | 1945-09-30 01:30:00 | daylight | EPT -04:00 daylight yes    |
      | ZON-WALL-172 | America/New_York           | 1945-09-30 01:30:00 | standard | EST -05:00 daylight no     |
      | ZON-WALL-173 | America/Los_Angeles        | 1974-10-27 01:30:00 | daylight | PDT -07:00 daylight yes    |
      | ZON-WALL-174 | America/Los_Angeles        | 1974-10-27 01:30:00 | standard | PST -08:00 daylight no     |
      | ZON-WALL-175 | America/Phoenix            | 1943-12-31 23:31:00 | daylight | MWT -06:00 daylight yes    |
      | ZON-WALL-176 | America/Phoenix            | 1944-09-30 23:31:00 | daylight | MWT -06:00 daylight yes    |
      | ZON-WALL-177 | America/Phoenix            | 1944-09-30 23:31:00 | standard | MST -07:00 daylight no     |
      | ZON-WALL-178 | America/Indiana/Knox       | 2006-10-29 01:30:00 | daylight | CDT -05:00 daylight yes    |
      | ZON-WALL-179 | America/Indiana/Knox       | 2006-10-29 01:30:00 | standard | CST -06:00 daylight no     |
      | ZON-WALL-180 | America/Iqaluit            | 1999-10-31 01:00:00 | daylight | EDT -04:00 daylight yes    |
      | ZON-WALL-181 | America/Iqaluit            | 1999-10-31 01:00:00 | standard | CST -06:00 daylight no     |
      | ZON-WALL-182 | Antarctica/Troll           | 2040-10-28 02:00:00 | daylight | +02 +02:00 daylight yes    |
      | ZON-WALL-183 | Antarctica/Troll           | 2040-10-28 02:00:00 | standard | +00 +00:00 daylight no     |
      | ZON-WALL-184 | Asia/Tehran                | 2022-09-21 23:30:00 | daylight | +0430 +04:30 daylight yes  |
      | ZON-WALL-185 | Asia/Tehran                | 2022-09-21 23:30:00 | standard | +0330 +03:30 daylight no   |
      | ZON-WALL-186 | Asia/Beirut                | 2023-10-28 23:30:00 | daylight | EEST +03:00 daylight yes   |
      | ZON-WALL-187 | Asia/Beirut                | 2023-10-28 23:30:00 | standard | EET +02:00 daylight no     |
      | ZON-WALL-188 | Asia/Gaza                  | 2023-10-28 01:30:00 | daylight | EEST +03:00 daylight yes   |
      | ZON-WALL-189 | Asia/Gaza                  | 2023-10-28 01:30:00 | standard | EET +02:00 daylight no     |
      | ZON-WALL-190 | Asia/Jerusalem             | 2040-10-28 01:30:00 | daylight | IDT +03:00 daylight yes    |
      | ZON-WALL-191 | Asia/Jerusalem             | 2040-10-28 01:30:00 | standard | IST +02:00 daylight no     |
      | ZON-WALL-192 | Asia/Dhaka                 | 2009-12-31 23:30:00 | daylight | +07 +07:00 daylight yes    |
      | ZON-WALL-193 | Asia/Dhaka                 | 2009-12-31 23:30:00 | standard | +06 +06:00 daylight no     |
      | ZON-WALL-194 | Asia/Kolkata               | 1945-10-14 23:30:00 | daylight | +0630 +06:30 daylight yes  |
      | ZON-WALL-195 | Asia/Kolkata               | 1945-10-14 23:30:00 | standard | IST +05:30 daylight no     |
      | ZON-WALL-196 | Africa/Cairo               | 2010-08-10 23:30:00 | daylight | EEST +03:00 daylight yes   |
      | ZON-WALL-197 | Africa/Cairo               | 2010-08-10 23:30:00 | standard | EET +02:00 daylight no     |
      | ZON-WALL-198 | Africa/Cairo               | 2010-09-30 23:30:00 | daylight | EEST +03:00 daylight yes   |
      | ZON-WALL-199 | Africa/Cairo               | 2010-09-30 23:30:00 | standard | EET +02:00 daylight no     |
      | ZON-WALL-200 | Africa/Cairo               | 2023-10-26 23:30:00 | daylight | EEST +03:00 daylight yes   |
      | ZON-WALL-201 | Africa/Cairo               | 2023-10-26 23:30:00 | standard | EET +02:00 daylight no     |
      | ZON-WALL-202 | Africa/Casablanca          | 2026-02-15 02:30:00 | daylight | +00 +00:00 daylight yes    |
      | ZON-WALL-203 | Africa/Casablanca          | 2026-02-15 02:30:00 | standard | +01 +01:00 daylight no     |
      | ZON-WALL-204 | Africa/El_Aaiun            | 2024-03-10 02:30:00 | daylight | +00 +00:00 daylight yes    |
      | ZON-WALL-205 | Africa/El_Aaiun            | 2024-03-10 02:30:00 | standard | +01 +01:00 daylight no     |
      | ZON-WALL-206 | Africa/Windhoek            | 1994-03-20 23:30:00 | daylight | WAT +01:00 daylight yes    |
      | ZON-WALL-207 | Africa/Windhoek            | 1994-03-20 23:30:00 | standard | CAT +02:00 daylight no     |
      | ZON-WALL-208 | Africa/Windhoek            | 2017-04-02 01:30:00 | daylight | WAT +01:00 daylight yes    |
      | ZON-WALL-209 | Africa/Windhoek            | 2017-04-02 01:30:00 | standard | CAT +02:00 daylight no     |
      | ZON-WALL-210 | Africa/Johannesburg        | 1943-03-21 01:30:00 | daylight | SAST +03:00 daylight yes   |
      | ZON-WALL-211 | Africa/Johannesburg        | 1943-03-21 01:30:00 | standard | SAST +02:00 daylight no    |
      | ZON-WALL-212 | Atlantic/Azores            | 1983-09-25 00:30:00 | daylight | +00 +00:00 daylight yes    |
      | ZON-WALL-213 | Atlantic/Azores            | 1983-09-25 00:30:00 | standard | -01 -01:00 daylight no     |
      | ZON-WALL-214 | Atlantic/Stanley           | 2010-04-18 01:30:00 | daylight | -03 -03:00 daylight yes    |
      | ZON-WALL-215 | Atlantic/Stanley           | 2010-04-18 01:30:00 | standard | -04 -04:00 daylight no     |
      | ZON-WALL-216 | Australia/Adelaide         | 2008-04-06 02:30:00 | daylight | ACDT +10:30 daylight yes   |
      | ZON-WALL-217 | Australia/Adelaide         | 2008-04-06 02:30:00 | standard | ACST +09:30 daylight no    |
      | ZON-WALL-218 | Australia/Eucla            | 2009-03-29 02:30:00 | daylight | +0945 +09:45 daylight yes  |
      | ZON-WALL-219 | Australia/Eucla            | 2009-03-29 02:30:00 | standard | +0845 +08:45 daylight no   |
      | ZON-WALL-220 | Australia/Lord_Howe        | 1985-03-03 01:30:00 | daylight | +1130 +11:30 daylight yes  |
      | ZON-WALL-221 | Australia/Lord_Howe        | 1985-03-03 01:30:00 | standard | +1030 +10:30 daylight no   |
      | ZON-WALL-222 | Europe/London              | 1947-11-02 02:30:00 | daylight | BST +01:00 daylight yes    |
      | ZON-WALL-223 | Europe/London              | 1947-11-02 02:30:00 | standard | GMT +00:00 daylight no     |
      | ZON-WALL-224 | Europe/Berlin              | 1945-11-18 02:30:00 | daylight | CEST +02:00 daylight yes   |
      | ZON-WALL-225 | Europe/Berlin              | 1945-11-18 02:30:00 | standard | CET +01:00 daylight no     |
      | ZON-WALL-226 | Europe/Berlin              | 1947-10-05 02:30:00 | daylight | CEST +02:00 daylight yes   |
      | ZON-WALL-227 | Europe/Berlin              | 1947-10-05 02:30:00 | standard | CET +01:00 daylight no     |
      | ZON-WALL-228 | Europe/Dublin              | 1916-10-01 02:25:21 | daylight | IST +00:34:39 daylight yes |
      | ZON-WALL-229 | Europe/Dublin              | 1916-10-01 02:25:21 | standard | GMT +00:00 daylight no     |
      | ZON-WALL-230 | Europe/Lisbon              | 1996-10-27 01:30:00 | daylight | WEST +01:00 daylight yes   |
      | ZON-WALL-231 | Europe/Lisbon              | 1996-10-27 01:30:00 | standard | WET +00:00 daylight no     |
      | ZON-WALL-232 | Europe/Moscow              | 1919-08-15 23:30:00 | daylight | MSD +04:00 daylight yes    |
      | ZON-WALL-233 | Europe/Moscow              | 1919-08-15 23:30:00 | standard | MSK +03:00 daylight no     |
      | ZON-WALL-234 | Europe/Warsaw              | 1944-10-04 01:30:00 | daylight | CEST +02:00 daylight yes   |
      | ZON-WALL-235 | Europe/Warsaw              | 1944-10-04 01:30:00 | standard | CET +01:00 daylight no     |
      | ZON-WALL-236 | Europe/Samara              | 2010-10-31 02:30:00 | daylight | +04 +04:00 daylight yes    |
      | ZON-WALL-237 | Europe/Samara              | 2010-10-31 02:30:00 | standard | +03 +03:00 daylight no     |
      | ZON-WALL-238 | Europe/Chisinau            | 2022-10-30 03:30:00 | daylight | EEST +03:00 daylight yes   |
      | ZON-WALL-239 | Europe/Chisinau            | 2022-10-30 03:30:00 | standard | EET +02:00 daylight no     |
      | ZON-WALL-240 | Pacific/Norfolk            | 2040-04-01 02:30:00 | daylight | +12 +12:00 daylight yes    |
      | ZON-WALL-241 | Pacific/Norfolk            | 2040-04-01 02:30:00 | standard | +11 +11:00 daylight no     |
      | ZON-WALL-242 | Pacific/Fiji               | 2021-01-17 02:30:00 | daylight | +13 +13:00 daylight yes    |
      | ZON-WALL-243 | Pacific/Fiji               | 2021-01-17 02:30:00 | standard | +12 +12:00 daylight no     |
      | ZON-WALL-244 | Pacific/Apia               | 2021-04-04 03:30:00 | daylight | +14 +14:00 daylight yes    |
      | ZON-WALL-245 | Pacific/Apia               | 2021-04-04 03:30:00 | standard | +13 +13:00 daylight no     |
      | ZON-WALL-246 | Pacific/Chatham            | 2040-04-01 03:15:00 | daylight | +1345 +13:45 daylight yes  |
      | ZON-WALL-247 | Pacific/Chatham            | 2040-04-01 03:15:00 | standard | +1245 +12:45 daylight no   |
      | ZON-WALL-248 | Pacific/Easter             | 2040-04-07 21:30:00 | daylight | -05 -05:00 daylight yes    |
      | ZON-WALL-249 | Pacific/Easter             | 2040-04-07 21:30:00 | standard | -06 -06:00 daylight no     |
      | ZON-WALL-250 | Pacific/Noumea             | 1997-03-02 02:30:00 | daylight | +12 +12:00 daylight yes    |
      | ZON-WALL-251 | Pacific/Noumea             | 1997-03-02 02:30:00 | standard | +11 +11:00 daylight no     |
      | ZON-WALL-252 | Asia/Tokyo                 | 1948-09-12 00:30:00 | daylight | JDT +10:00 daylight yes    |
      | ZON-WALL-253 | Asia/Tokyo                 | 1948-09-12 00:30:00 | standard | JST +09:00 daylight no     |
      | ZON-WALL-254 | Asia/Shanghai              | 1988-09-11 01:30:00 | daylight | CDT +09:00 daylight yes    |
      | ZON-WALL-255 | Asia/Shanghai              | 1988-09-11 01:30:00 | standard | CST +08:00 daylight no     |
      | ZON-WALL-256 | America/St_Johns           | 1988-10-29 23:01:00 | daylight | NDDT -01:30 daylight yes   |
      | ZON-WALL-257 | America/St_Johns           | 1988-10-29 23:01:00 | standard | NST -03:30 daylight no     |
      | ZON-WALL-258 | America/St_Johns           | 2011-11-06 01:30:00 | daylight | NDT -02:30 daylight yes    |
      | ZON-WALL-259 | America/St_Johns           | 2011-11-06 01:30:00 | standard | NST -03:30 daylight no     |
      | ZON-WALL-260 | America/Havana             | 2012-11-04 00:30:00 | daylight | CDT -04:00 daylight yes    |
      | ZON-WALL-261 | America/Havana             | 2012-11-04 00:30:00 | standard | CST -05:00 daylight no     |
      | ZON-WALL-262 | America/Argentina/San_Luis | 2008-03-08 23:30:00 | daylight | -03 -03:00 daylight yes    |
      | ZON-WALL-263 | America/Argentina/San_Luis | 2008-03-08 23:30:00 | standard | -04 -04:00 daylight no     |

  @suspected-bug
  Scenario Outline: The two readings of a clock that daylight saving repeats: differs from the independent answer [<case>]
    The independent answer marks each side by its daylight flag in the zone data of the test host.
    Then the rule in "<zone>" at wall time "<clock>" counted as <side> time is "<rule>"

    Examples:
      | case         | zone            | clock               | side     | rule                    | independent rule       |
      | ZON-WALL-264 | America/Phoenix | 1943-12-31 23:31:00 | standard | MWT -06:00 daylight yes | MST -07:00 daylight no |

  Scenario Outline: A clock repeated by a change that is not daylight saving [<case>]
    Both periods have the same daylight flag. The standard side gives the earlier period and the daylight side the later one, as observed.
    Then the rule in "<zone>" at wall time "<clock>" counted as <side> time is "<rule>"

    Examples:
      | case         | zone                       | clock               | side     | rule                        |
      | ZON-WALL-265 | America/Caracas            | 2007-12-09 02:45:00 | daylight | -0430 -04:30 daylight no    |
      | ZON-WALL-266 | America/Caracas            | 2007-12-09 02:45:00 | standard | -04 -04:00 daylight no      |
      | ZON-WALL-267 | Antarctica/Casey           | 2018-03-11 02:30:00 | daylight | +08 +08:00 daylight no      |
      | ZON-WALL-268 | Antarctica/Casey           | 2018-03-11 02:30:00 | standard | +11 +11:00 daylight no      |
      | ZON-WALL-269 | Asia/Pyongyang             | 2015-08-14 23:45:00 | daylight | KST +08:30 daylight no      |
      | ZON-WALL-270 | Asia/Pyongyang             | 2015-08-14 23:45:00 | standard | KST +09:00 daylight no      |
      | ZON-WALL-271 | Asia/Colombo               | 2006-04-15 00:15:00 | daylight | +0530 +05:30 daylight no    |
      | ZON-WALL-272 | Asia/Colombo               | 2006-04-15 00:15:00 | standard | +06 +06:00 daylight no      |
      | ZON-WALL-273 | Asia/Chita                 | 2014-10-26 01:00:00 | daylight | +08 +08:00 daylight no      |
      | ZON-WALL-274 | Asia/Chita                 | 2014-10-26 01:00:00 | standard | +10 +10:00 daylight no      |
      | ZON-WALL-275 | Asia/Hong_Kong             | 1941-10-01 03:45:00 | daylight | HKST +09:00 daylight yes    |
      | ZON-WALL-276 | Asia/Hong_Kong             | 1941-10-01 03:45:00 | standard | HKWT +08:30 daylight yes    |
      | ZON-WALL-277 | Asia/Almaty                | 2024-02-29 23:30:00 | daylight | +05 +05:00 daylight no      |
      | ZON-WALL-278 | Asia/Almaty                | 2024-02-29 23:30:00 | standard | +06 +06:00 daylight no      |
      | ZON-WALL-279 | Africa/Casablanca          | 2026-09-20 01:30:00 | daylight | +00 +00:00 daylight no      |
      | ZON-WALL-280 | Africa/Casablanca          | 2026-09-20 01:30:00 | standard | +01 +01:00 daylight no      |
      | ZON-WALL-281 | Africa/Juba                | 2021-01-31 23:30:00 | daylight | CAT +02:00 daylight no      |
      | ZON-WALL-282 | Africa/Juba                | 2021-01-31 23:30:00 | standard | EAT +03:00 daylight no      |
      | ZON-WALL-283 | Africa/Khartoum            | 2017-10-31 23:30:00 | daylight | CAT +02:00 daylight no      |
      | ZON-WALL-284 | Africa/Khartoum            | 2017-10-31 23:30:00 | standard | EAT +03:00 daylight no      |
      | ZON-WALL-285 | Africa/Sao_Tome            | 2019-01-01 01:30:00 | daylight | GMT +00:00 daylight no      |
      | ZON-WALL-286 | Africa/Sao_Tome            | 2019-01-01 01:30:00 | standard | WAT +01:00 daylight no      |
      | ZON-WALL-287 | Europe/London              | 1941-08-10 02:30:00 | daylight | BDST +02:00 daylight yes    |
      | ZON-WALL-288 | Europe/London              | 1941-08-10 02:30:00 | standard | BST +01:00 daylight yes     |
      | ZON-WALL-289 | Europe/London              | 1947-08-10 02:30:00 | daylight | BDST +02:00 daylight yes    |
      | ZON-WALL-290 | Europe/London              | 1947-08-10 02:30:00 | standard | BST +01:00 daylight yes     |
      | ZON-WALL-291 | Europe/London              | 1971-10-31 02:30:00 | daylight | GMT +00:00 daylight no      |
      | ZON-WALL-292 | Europe/London              | 1971-10-31 02:30:00 | standard | BST +01:00 daylight no      |
      | ZON-WALL-293 | Europe/Berlin              | 1945-09-24 02:30:00 | daylight | CEMT +03:00 daylight yes    |
      | ZON-WALL-294 | Europe/Berlin              | 1945-09-24 02:30:00 | standard | CEST +02:00 daylight yes    |
      | ZON-WALL-295 | Europe/Berlin              | 1947-06-29 02:30:00 | daylight | CEMT +03:00 daylight yes    |
      | ZON-WALL-296 | Europe/Berlin              | 1947-06-29 02:30:00 | standard | CEST +02:00 daylight yes    |
      | ZON-WALL-297 | Europe/Moscow              | 1919-07-01 04:00:00 | daylight | MDST +04:31:19 daylight yes |
      | ZON-WALL-298 | Europe/Moscow              | 1919-07-01 04:00:00 | standard | MSD +04:00 daylight yes     |
      | ZON-WALL-299 | Europe/Moscow              | 2014-10-26 01:30:00 | daylight | MSK +03:00 daylight no      |
      | ZON-WALL-300 | Europe/Moscow              | 2014-10-26 01:30:00 | standard | MSK +04:00 daylight no      |
      | ZON-WALL-301 | Europe/Volgograd           | 2020-12-27 01:30:00 | daylight | MSK +03:00 daylight no      |
      | ZON-WALL-302 | Europe/Volgograd           | 2020-12-27 01:30:00 | standard | +04 +04:00 daylight no      |
      | ZON-WALL-303 | Europe/Paris               | 1911-03-10 23:50:39 | daylight | WET +00:00 daylight no      |
      | ZON-WALL-304 | Europe/Paris               | 1911-03-10 23:50:39 | standard | PMT +00:09:21 daylight no   |
      | ZON-WALL-305 | Pacific/Norfolk            | 2015-10-04 01:45:00 | daylight | +11 +11:00 daylight no      |
      | ZON-WALL-306 | Pacific/Norfolk            | 2015-10-04 01:45:00 | standard | +1130 +11:30 daylight no    |
      | ZON-WALL-307 | Pacific/Marquesas          | 1912-09-30 23:54:00 | daylight | -0930 -09:30 daylight no    |
      | ZON-WALL-308 | Pacific/Marquesas          | 1912-09-30 23:54:00 | standard | LMT -09:18 daylight no      |
      | ZON-WALL-309 | America/Juneau             | 1867-10-19 03:33:32 | daylight | LMT -08:57:41 daylight no   |
      | ZON-WALL-310 | America/Juneau             | 1867-10-19 03:33:32 | standard | LMT +15:02:19 daylight no   |
      | ZON-WALL-311 | America/Metlakatla         | 2015-11-01 01:30:00 | daylight | AKST -09:00 daylight no     |
      | ZON-WALL-312 | America/Metlakatla         | 2015-11-01 01:30:00 | standard | PST -08:00 daylight no      |
      | ZON-WALL-313 | Asia/Riyadh                | 1947-03-13 23:56:34 | daylight | +03 +03:00 daylight no      |
      | ZON-WALL-314 | Asia/Riyadh                | 1947-03-13 23:56:34 | standard | LMT +03:06:52 daylight no   |
      | ZON-WALL-315 | America/Argentina/San_Luis | 2008-01-20 23:30:00 | daylight | -02 -02:00 daylight yes     |
      | ZON-WALL-316 | America/Argentina/San_Luis | 2008-01-20 23:30:00 | standard | -03 -03:00 daylight yes     |
