@edge-business
Feature: Add and subtract working time over closures
  Working time runs only from opening to closing. The closing instant of one day and the
  opening instant of the next working day are one point; the later form is given.
  Work week Monday to Friday, 09:00 to 17:00; the closures are those of the workday steps.

  Scenario Outline: Add working time [<case>]
    Given the holidays are "2039-12-23, 2039-12-26, 2039-12-27, 2040-01-02"
    And the date "<date>"
    When I add "<interval>"
    Then the date is "<result>"

    Examples:
      | case        | date                | interval                     | result              |
      | BUS-SUM-001 | 2039-12-22 09:00:00 | 1 business hour              | 2039-12-22 10:00:00 |
      | BUS-SUM-002 | 2039-12-22 09:00:00 | 8 business hours             | 2039-12-28 09:00:00 |
      | BUS-SUM-003 | 2039-12-22 09:00:00 | 9 business hours             | 2039-12-28 10:00:00 |
      | BUS-SUM-004 | 2039-12-22 09:00:00 | 16 business hours            | 2039-12-29 09:00:00 |
      | BUS-SUM-005 | 2039-12-22 09:00:00 | 1 business day               | 2039-12-28 09:00:00 |
      | BUS-SUM-006 | 2039-12-22 09:00:00 | 1 business day 1 hour        | 2039-12-28 10:00:00 |
      | BUS-SUM-007 | 2039-12-22 09:00:00 | 5 business days              | 2040-01-04 09:00:00 |
      | BUS-SUM-008 | 2039-12-22 09:00:00 | 1 business week              | 2039-12-29 09:00:00 |
      | BUS-SUM-009 | 2039-12-22 09:00:00 | 1 business month             | 2040-01-23 09:00:00 |
      | BUS-SUM-010 | 2039-12-22 09:00:00 | 0 business days              | 2039-12-22 09:00:00 |
      | BUS-SUM-011 | 2039-12-22 09:00:00 | 1 business second            | 2039-12-22 09:00:01 |
      | BUS-SUM-012 | 2039-12-22 09:00:00 | -1 business hour             | 2039-12-21 16:00:00 |
      | BUS-SUM-013 | 2039-12-22 09:00:00 | -8 business hours            | 2039-12-21 09:00:00 |
      | BUS-SUM-014 | 2039-12-22 09:00:00 | -1 business day              | 2039-12-21 09:00:00 |
      | BUS-SUM-015 | 2039-12-22 09:00:00 | -1 business week             | 2039-12-15 09:00:00 |
      | BUS-SUM-016 | 2039-12-22 09:00:00 | -5 business days 1 hour      | 2039-12-14 16:00:00 |
      | BUS-SUM-017 | 2039-12-22 09:00:00 | 30 business hours 90 minutes | 2039-12-30 16:30:00 |
      | BUS-SUM-018 | 2039-12-22 16:30:00 | 1 business hour              | 2039-12-28 09:30:00 |
      | BUS-SUM-019 | 2039-12-22 16:30:00 | 8 business hours             | 2039-12-28 16:30:00 |
      | BUS-SUM-020 | 2039-12-22 16:30:00 | 9 business hours             | 2039-12-29 09:30:00 |
      | BUS-SUM-021 | 2039-12-22 16:30:00 | 16 business hours            | 2039-12-29 16:30:00 |
      | BUS-SUM-022 | 2039-12-22 16:30:00 | 1 business day               | 2039-12-28 16:30:00 |
      | BUS-SUM-023 | 2039-12-22 16:30:00 | 1 business day 1 hour        | 2039-12-29 09:30:00 |
      | BUS-SUM-024 | 2039-12-22 16:30:00 | 5 business days              | 2040-01-04 16:30:00 |
      | BUS-SUM-025 | 2039-12-22 16:30:00 | 1 business week              | 2039-12-29 16:30:00 |
      | BUS-SUM-026 | 2039-12-22 16:30:00 | 1 business month             | 2040-01-23 09:00:00 |
      | BUS-SUM-027 | 2039-12-22 16:30:00 | 0 business days              | 2039-12-22 16:30:00 |
      | BUS-SUM-028 | 2039-12-22 16:30:00 | 1 business second            | 2039-12-22 16:30:01 |
      | BUS-SUM-029 | 2039-12-22 16:30:00 | -1 business hour             | 2039-12-22 15:30:00 |
      | BUS-SUM-030 | 2039-12-22 16:30:00 | -8 business hours            | 2039-12-21 16:30:00 |
      | BUS-SUM-031 | 2039-12-22 16:30:00 | -1 business day              | 2039-12-21 16:30:00 |
      | BUS-SUM-032 | 2039-12-22 16:30:00 | -1 business week             | 2039-12-15 16:30:00 |
      | BUS-SUM-033 | 2039-12-22 16:30:00 | -5 business days 1 hour      | 2039-12-15 15:30:00 |
      | BUS-SUM-034 | 2039-12-22 16:30:00 | 30 business hours 90 minutes | 2040-01-03 16:00:00 |
      | BUS-SUM-035 | 2039-12-22 17:00:00 | 1 business hour              | 2039-12-28 10:00:00 |
      | BUS-SUM-036 | 2039-12-22 17:00:00 | 8 business hours             | 2039-12-29 09:00:00 |
      | BUS-SUM-037 | 2039-12-22 17:00:00 | 9 business hours             | 2039-12-29 10:00:00 |
      | BUS-SUM-038 | 2039-12-22 17:00:00 | 16 business hours            | 2039-12-30 09:00:00 |
      | BUS-SUM-039 | 2039-12-22 17:00:00 | 1 business day               | 2039-12-29 09:00:00 |
      | BUS-SUM-040 | 2039-12-22 17:00:00 | 1 business day 1 hour        | 2039-12-29 10:00:00 |
      | BUS-SUM-041 | 2039-12-22 17:00:00 | 5 business days              | 2040-01-05 09:00:00 |
      | BUS-SUM-042 | 2039-12-22 17:00:00 | 1 business week              | 2039-12-29 17:00:00 |
      | BUS-SUM-043 | 2039-12-22 17:00:00 | 1 business month             | 2040-01-23 09:00:00 |
      | BUS-SUM-044 | 2039-12-22 17:00:00 | 0 business days              | 2039-12-22 17:00:00 |
      | BUS-SUM-045 | 2039-12-22 17:00:00 | 1 business second            | 2039-12-28 09:00:01 |
      | BUS-SUM-046 | 2039-12-22 17:00:00 | -1 business hour             | 2039-12-22 16:00:00 |
      | BUS-SUM-047 | 2039-12-22 17:00:00 | -8 business hours            | 2039-12-22 09:00:00 |
      | BUS-SUM-048 | 2039-12-22 17:00:00 | -1 business day              | 2039-12-22 09:00:00 |
      | BUS-SUM-049 | 2039-12-22 17:00:00 | -1 business week             | 2039-12-15 17:00:00 |
      | BUS-SUM-050 | 2039-12-22 17:00:00 | -5 business days 1 hour      | 2039-12-15 16:00:00 |
      | BUS-SUM-051 | 2039-12-22 17:00:00 | 30 business hours 90 minutes | 2040-01-03 16:30:00 |
      | BUS-SUM-052 | 2039-12-24 12:00:00 | 1 business hour              | 2039-12-28 10:00:00 |
      | BUS-SUM-053 | 2039-12-24 12:00:00 | 8 business hours             | 2039-12-29 09:00:00 |
      | BUS-SUM-054 | 2039-12-24 12:00:00 | 9 business hours             | 2039-12-29 10:00:00 |
      | BUS-SUM-055 | 2039-12-24 12:00:00 | 16 business hours            | 2039-12-30 09:00:00 |
      | BUS-SUM-056 | 2039-12-24 12:00:00 | 1 business day               | 2039-12-29 09:00:00 |
      | BUS-SUM-057 | 2039-12-24 12:00:00 | 1 business day 1 hour        | 2039-12-29 10:00:00 |
      | BUS-SUM-058 | 2039-12-24 12:00:00 | 5 business days              | 2040-01-05 09:00:00 |
      | BUS-SUM-059 | 2039-12-24 12:00:00 | 1 business week              | 2040-01-03 09:00:00 |
      | BUS-SUM-060 | 2039-12-24 12:00:00 | 1 business month             | 2040-01-24 12:00:00 |
      | BUS-SUM-061 | 2039-12-24 12:00:00 | 0 business days              | 2039-12-28 09:00:00 |
      | BUS-SUM-062 | 2039-12-24 12:00:00 | 1 business second            | 2039-12-28 09:00:01 |
      | BUS-SUM-063 | 2039-12-24 12:00:00 | -1 business hour             | 2039-12-22 16:00:00 |
      | BUS-SUM-064 | 2039-12-24 12:00:00 | -8 business hours            | 2039-12-22 09:00:00 |
      | BUS-SUM-065 | 2039-12-24 12:00:00 | -1 business day              | 2039-12-22 09:00:00 |
      | BUS-SUM-066 | 2039-12-24 12:00:00 | -1 business week             | 2039-12-19 09:00:00 |
      | BUS-SUM-067 | 2039-12-24 12:00:00 | -5 business days 1 hour      | 2039-12-15 16:00:00 |
      | BUS-SUM-068 | 2039-12-24 12:00:00 | 30 business hours 90 minutes | 2040-01-03 16:30:00 |
      | BUS-SUM-069 | 2039-12-28 09:00:00 | 1 business hour              | 2039-12-28 10:00:00 |
      | BUS-SUM-070 | 2039-12-28 09:00:00 | 8 business hours             | 2039-12-29 09:00:00 |
      | BUS-SUM-071 | 2039-12-28 09:00:00 | 9 business hours             | 2039-12-29 10:00:00 |
      | BUS-SUM-072 | 2039-12-28 09:00:00 | 16 business hours            | 2039-12-30 09:00:00 |
      | BUS-SUM-073 | 2039-12-28 09:00:00 | 1 business day               | 2039-12-29 09:00:00 |
      | BUS-SUM-074 | 2039-12-28 09:00:00 | 1 business day 1 hour        | 2039-12-29 10:00:00 |
      | BUS-SUM-075 | 2039-12-28 09:00:00 | 5 business days              | 2040-01-05 09:00:00 |
      | BUS-SUM-076 | 2039-12-28 09:00:00 | 1 business week              | 2040-01-04 09:00:00 |
      | BUS-SUM-077 | 2039-12-28 09:00:00 | 1 business month             | 2040-01-30 09:00:00 |
      | BUS-SUM-078 | 2039-12-28 09:00:00 | 0 business days              | 2039-12-28 09:00:00 |
      | BUS-SUM-079 | 2039-12-28 09:00:00 | 1 business second            | 2039-12-28 09:00:01 |
      | BUS-SUM-080 | 2039-12-28 09:00:00 | -1 business hour             | 2039-12-22 16:00:00 |
      | BUS-SUM-081 | 2039-12-28 09:00:00 | -8 business hours            | 2039-12-22 09:00:00 |
      | BUS-SUM-082 | 2039-12-28 09:00:00 | -1 business day              | 2039-12-22 09:00:00 |
      | BUS-SUM-083 | 2039-12-28 09:00:00 | -1 business week             | 2039-12-21 09:00:00 |
      | BUS-SUM-084 | 2039-12-28 09:00:00 | -5 business days 1 hour      | 2039-12-15 16:00:00 |
      | BUS-SUM-085 | 2039-12-28 09:00:00 | 30 business hours 90 minutes | 2040-01-03 16:30:00 |
      | BUS-SUM-086 | 2039-12-28 07:00:00 | 1 business hour              | 2039-12-28 10:00:00 |
      | BUS-SUM-087 | 2039-12-28 07:00:00 | 8 business hours             | 2039-12-29 09:00:00 |
      | BUS-SUM-088 | 2039-12-28 07:00:00 | 9 business hours             | 2039-12-29 10:00:00 |
      | BUS-SUM-089 | 2039-12-28 07:00:00 | 16 business hours            | 2039-12-30 09:00:00 |
      | BUS-SUM-090 | 2039-12-28 07:00:00 | 1 business day               | 2039-12-29 09:00:00 |
      | BUS-SUM-091 | 2039-12-28 07:00:00 | 1 business day 1 hour        | 2039-12-29 10:00:00 |
      | BUS-SUM-092 | 2039-12-28 07:00:00 | 5 business days              | 2040-01-05 09:00:00 |
      | BUS-SUM-093 | 2039-12-28 07:00:00 | 1 business week              | 2040-01-04 09:00:00 |
      | BUS-SUM-094 | 2039-12-28 07:00:00 | 1 business month             | 2040-01-30 09:00:00 |
      | BUS-SUM-095 | 2039-12-28 07:00:00 | 0 business days              | 2039-12-28 09:00:00 |
      | BUS-SUM-096 | 2039-12-28 07:00:00 | 1 business second            | 2039-12-28 09:00:01 |
      | BUS-SUM-097 | 2039-12-28 07:00:00 | -1 business hour             | 2039-12-22 16:00:00 |
      | BUS-SUM-098 | 2039-12-28 07:00:00 | -8 business hours            | 2039-12-22 09:00:00 |
      | BUS-SUM-099 | 2039-12-28 07:00:00 | -1 business day              | 2039-12-22 09:00:00 |
      | BUS-SUM-100 | 2039-12-28 07:00:00 | -1 business week             | 2039-12-21 09:00:00 |
      | BUS-SUM-101 | 2039-12-28 07:00:00 | -5 business days 1 hour      | 2039-12-15 16:00:00 |
      | BUS-SUM-102 | 2039-12-28 07:00:00 | 30 business hours 90 minutes | 2040-01-03 16:30:00 |

  Scenario Outline: Subtract working time [<case>]
    Given the holidays are "2039-12-23, 2039-12-26, 2039-12-27, 2040-01-02"
    And the date "<date>"
    When I subtract "<interval>"
    Then the date is "<result>"

    Examples:
      | case        | date                | interval                | result              |
      | BUS-SUM-103 | 2040-01-03 09:00:00 | 1 business hour         | 2039-12-30 16:00:00 |
      | BUS-SUM-104 | 2040-01-03 09:00:00 | 8 business hours        | 2039-12-30 09:00:00 |
      | BUS-SUM-105 | 2040-01-03 09:00:00 | 1 business day          | 2039-12-30 09:00:00 |
      | BUS-SUM-106 | 2040-01-03 09:00:00 | 1 business week         | 2039-12-28 09:00:00 |
      | BUS-SUM-107 | 2040-01-03 09:00:00 | 1 business month        | 2039-12-05 09:00:00 |
      | BUS-SUM-108 | 2040-01-03 09:00:00 | -1 business hour        | 2040-01-03 10:00:00 |
      | BUS-SUM-109 | 2040-01-03 09:00:00 | 3 business days 7 hours | 2039-12-22 10:00:00 |
      | BUS-SUM-110 | 2040-01-03 09:00:00 | 1 business second       | 2039-12-30 16:59:59 |
      | BUS-SUM-111 | 2040-01-03 09:00:00 | 1 business year         | 2039-01-03 09:00:00 |
      | BUS-SUM-112 | 2040-01-03 09:30:00 | 1 business hour         | 2039-12-30 16:30:00 |
      | BUS-SUM-113 | 2040-01-03 09:30:00 | 8 business hours        | 2039-12-30 09:30:00 |
      | BUS-SUM-114 | 2040-01-03 09:30:00 | 1 business day          | 2039-12-30 09:30:00 |
      | BUS-SUM-115 | 2040-01-03 09:30:00 | 1 business week         | 2039-12-28 09:00:00 |
      | BUS-SUM-116 | 2040-01-03 09:30:00 | 1 business month        | 2039-12-05 09:00:00 |
      | BUS-SUM-117 | 2040-01-03 09:30:00 | -1 business hour        | 2040-01-03 10:30:00 |
      | BUS-SUM-118 | 2040-01-03 09:30:00 | 3 business days 7 hours | 2039-12-22 10:30:00 |
      | BUS-SUM-119 | 2040-01-03 09:30:00 | 1 business second       | 2040-01-03 09:29:59 |
      | BUS-SUM-120 | 2040-01-03 09:30:00 | 1 business year         | 2039-01-03 09:30:00 |
      | BUS-SUM-121 | 2040-01-01 12:00:00 | 1 business hour         | 2039-12-30 16:00:00 |
      | BUS-SUM-122 | 2040-01-01 12:00:00 | 8 business hours        | 2039-12-30 09:00:00 |
      | BUS-SUM-123 | 2040-01-01 12:00:00 | 1 business day          | 2039-12-30 09:00:00 |
      | BUS-SUM-124 | 2040-01-01 12:00:00 | 1 business week         | 2039-12-28 09:00:00 |
      | BUS-SUM-125 | 2040-01-01 12:00:00 | 1 business month        | 2039-12-01 12:00:00 |
      | BUS-SUM-126 | 2040-01-01 12:00:00 | -1 business hour        | 2040-01-03 10:00:00 |
      | BUS-SUM-127 | 2040-01-01 12:00:00 | 3 business days 7 hours | 2039-12-22 10:00:00 |
      | BUS-SUM-128 | 2040-01-01 12:00:00 | 1 business second       | 2039-12-30 16:59:59 |
      | BUS-SUM-129 | 2040-01-01 12:00:00 | 1 business year         | 2039-01-03 09:00:00 |
      | BUS-SUM-130 | 2039-12-28 10:00:00 | 1 business hour         | 2039-12-28 09:00:00 |
      | BUS-SUM-131 | 2039-12-28 10:00:00 | 8 business hours        | 2039-12-22 10:00:00 |
      | BUS-SUM-132 | 2039-12-28 10:00:00 | 1 business day          | 2039-12-22 10:00:00 |
      | BUS-SUM-133 | 2039-12-28 10:00:00 | 1 business week         | 2039-12-21 10:00:00 |
      | BUS-SUM-134 | 2039-12-28 10:00:00 | 1 business month        | 2039-11-28 10:00:00 |
      | BUS-SUM-135 | 2039-12-28 10:00:00 | -1 business hour        | 2039-12-28 11:00:00 |
      | BUS-SUM-136 | 2039-12-28 10:00:00 | 3 business days 7 hours | 2039-12-19 11:00:00 |
      | BUS-SUM-137 | 2039-12-28 10:00:00 | 1 business second       | 2039-12-28 09:59:59 |
      | BUS-SUM-138 | 2039-12-28 10:00:00 | 1 business year         | 2038-12-28 10:00:00 |

  Scenario Outline: Other weeks and other hours [<case>]
    Given the work week is "<week>"
    And the work hours is "<hours>"
    And the date "<date>"
    When I add "<interval>"
    Then the date is "<result>"

    Examples:
      | case        | week               | hours             | date                | interval           | result              |
      | BUS-SUM-139 | Monday-Saturday    | 09:00-17:00       | 2040-06-08 16:00:00 | 1 business hour    | 2040-06-09 09:00:00 |
      | BUS-SUM-140 | Monday-Saturday    | 09:00-17:00       | 2040-06-08 16:00:00 | 1 business day     | 2040-06-09 16:00:00 |
      | BUS-SUM-141 | Monday-Saturday    | 09:00-17:00       | 2040-06-08 16:00:00 | 2 business days    | 2040-06-11 16:00:00 |
      | BUS-SUM-142 | Monday-Saturday    | 09:00-17:00       | 2040-06-08 16:00:00 | 1 business week    | 2040-06-15 16:00:00 |
      | BUS-SUM-143 | Monday-Saturday    | 09:00-17:00       | 2040-06-08 16:00:00 | -1 business hour   | 2040-06-08 15:00:00 |
      | BUS-SUM-144 | Monday-Saturday    | 09:00-17:00       | 2040-06-08 16:00:00 | -1 business day    | 2040-06-07 16:00:00 |
      | BUS-SUM-145 | Monday-Saturday    | 09:00-17:00       | 2040-06-08 16:00:00 | 9 business hours   | 2040-06-11 09:00:00 |
      | BUS-SUM-146 | Monday-Saturday    | 09:00-17:00       | 2040-06-08 16:00:00 | 5 business seconds | 2040-06-08 16:00:05 |
      | BUS-SUM-147 | Monday-Sunday      | 09:00-17:00       | 2040-06-08 16:00:00 | 1 business hour    | 2040-06-09 09:00:00 |
      | BUS-SUM-148 | Monday-Sunday      | 09:00-17:00       | 2040-06-08 16:00:00 | 1 business day     | 2040-06-09 16:00:00 |
      | BUS-SUM-149 | Monday-Sunday      | 09:00-17:00       | 2040-06-08 16:00:00 | 2 business days    | 2040-06-10 16:00:00 |
      | BUS-SUM-150 | Monday-Sunday      | 09:00-17:00       | 2040-06-08 16:00:00 | 1 business week    | 2040-06-15 16:00:00 |
      | BUS-SUM-151 | Monday-Sunday      | 09:00-17:00       | 2040-06-08 16:00:00 | -1 business hour   | 2040-06-08 15:00:00 |
      | BUS-SUM-152 | Monday-Sunday      | 09:00-17:00       | 2040-06-08 16:00:00 | -1 business day    | 2040-06-07 16:00:00 |
      | BUS-SUM-153 | Monday-Sunday      | 09:00-17:00       | 2040-06-08 16:00:00 | 9 business hours   | 2040-06-10 09:00:00 |
      | BUS-SUM-154 | Monday-Sunday      | 09:00-17:00       | 2040-06-08 16:00:00 | 5 business seconds | 2040-06-08 16:00:05 |
      | BUS-SUM-155 | Tuesday-Saturday   | 09:00-17:00       | 2040-06-09 16:00:00 | 1 business hour    | 2040-06-12 09:00:00 |
      | BUS-SUM-156 | Tuesday-Saturday   | 09:00-17:00       | 2040-06-09 16:00:00 | 1 business day     | 2040-06-12 16:00:00 |
      | BUS-SUM-157 | Tuesday-Saturday   | 09:00-17:00       | 2040-06-09 16:00:00 | 2 business days    | 2040-06-13 16:00:00 |
      | BUS-SUM-158 | Tuesday-Saturday   | 09:00-17:00       | 2040-06-09 16:00:00 | 1 business week    | 2040-06-16 16:00:00 |
      | BUS-SUM-159 | Tuesday-Saturday   | 09:00-17:00       | 2040-06-09 16:00:00 | -1 business hour   | 2040-06-09 15:00:00 |
      | BUS-SUM-160 | Tuesday-Saturday   | 09:00-17:00       | 2040-06-09 16:00:00 | -1 business day    | 2040-06-08 16:00:00 |
      | BUS-SUM-161 | Tuesday-Saturday   | 09:00-17:00       | 2040-06-09 16:00:00 | 9 business hours   | 2040-06-13 09:00:00 |
      | BUS-SUM-162 | Tuesday-Saturday   | 09:00-17:00       | 2040-06-09 16:00:00 | 5 business seconds | 2040-06-09 16:00:05 |
      | BUS-SUM-163 | Wednesday-Thursday | 09:00-17:00       | 2040-06-07 16:00:00 | 1 business hour    | 2040-06-13 09:00:00 |
      | BUS-SUM-164 | Wednesday-Thursday | 09:00-17:00       | 2040-06-07 16:00:00 | 1 business day     | 2040-06-13 16:00:00 |
      | BUS-SUM-165 | Wednesday-Thursday | 09:00-17:00       | 2040-06-07 16:00:00 | 2 business days    | 2040-06-14 16:00:00 |
      | BUS-SUM-166 | Wednesday-Thursday | 09:00-17:00       | 2040-06-07 16:00:00 | 1 business week    | 2040-06-14 16:00:00 |
      | BUS-SUM-167 | Wednesday-Thursday | 09:00-17:00       | 2040-06-07 16:00:00 | -1 business hour   | 2040-06-07 15:00:00 |
      | BUS-SUM-168 | Wednesday-Thursday | 09:00-17:00       | 2040-06-07 16:00:00 | -1 business day    | 2040-06-06 16:00:00 |
      | BUS-SUM-169 | Wednesday-Thursday | 09:00-17:00       | 2040-06-07 16:00:00 | 9 business hours   | 2040-06-14 09:00:00 |
      | BUS-SUM-170 | Wednesday-Thursday | 09:00-17:00       | 2040-06-07 16:00:00 | 5 business seconds | 2040-06-07 16:00:05 |
      | BUS-SUM-171 | Monday-Friday      | 08:30-12:45       | 2040-06-08 12:00:00 | 1 business hour    | 2040-06-11 08:45:00 |
      | BUS-SUM-172 | Monday-Friday      | 08:30-12:45       | 2040-06-08 12:00:00 | 1 business day     | 2040-06-11 12:00:00 |
      | BUS-SUM-173 | Monday-Friday      | 08:30-12:45       | 2040-06-08 12:00:00 | 2 business days    | 2040-06-12 12:00:00 |
      | BUS-SUM-174 | Monday-Friday      | 08:30-12:45       | 2040-06-08 12:00:00 | 1 business week    | 2040-06-15 12:00:00 |
      | BUS-SUM-175 | Monday-Friday      | 08:30-12:45       | 2040-06-08 12:00:00 | -1 business hour   | 2040-06-08 11:00:00 |
      | BUS-SUM-176 | Monday-Friday      | 08:30-12:45       | 2040-06-08 12:00:00 | -1 business day    | 2040-06-07 12:00:00 |
      | BUS-SUM-177 | Monday-Friday      | 08:30-12:45       | 2040-06-08 12:00:00 | 9 business hours   | 2040-06-12 12:30:00 |
      | BUS-SUM-178 | Monday-Friday      | 08:30-12:45       | 2040-06-08 12:00:00 | 5 business seconds | 2040-06-08 12:00:05 |
      | BUS-SUM-179 | Monday-Friday      | 09:00:30-09:00:40 | 2040-06-08 09:00:35 | 1 business hour    | 2041-10-25 09:00:35 |
      | BUS-SUM-180 | Monday-Friday      | 09:00:30-09:00:40 | 2040-06-08 09:00:35 | 1 business day     | 2040-06-11 09:00:35 |
      | BUS-SUM-181 | Monday-Friday      | 09:00:30-09:00:40 | 2040-06-08 09:00:35 | 2 business days    | 2040-06-12 09:00:35 |
      | BUS-SUM-182 | Monday-Friday      | 09:00:30-09:00:40 | 2040-06-08 09:00:35 | 1 business week    | 2040-06-15 09:00:35 |
      | BUS-SUM-183 | Monday-Friday      | 09:00:30-09:00:40 | 2040-06-08 09:00:35 | -1 business hour   | 2039-01-21 09:00:35 |
      | BUS-SUM-184 | Monday-Friday      | 09:00:30-09:00:40 | 2040-06-08 09:00:35 | -1 business day    | 2040-06-07 09:00:35 |
      | BUS-SUM-185 | Monday-Friday      | 09:00:30-09:00:40 | 2040-06-08 09:00:35 | 9 business hours   | 2052-11-08 09:00:35 |
      | BUS-SUM-186 | Monday-Friday      | 09:00:30-09:00:40 | 2040-06-08 09:00:35 | 5 business seconds | 2040-06-11 09:00:30 |
      | BUS-SUM-187 | Monday-Friday      | 00:00-12:00       | 2040-06-08 11:00:00 | 1 business hour    | 2040-06-11 00:00:00 |
      | BUS-SUM-188 | Monday-Friday      | 00:00-12:00       | 2040-06-08 11:00:00 | 1 business day     | 2040-06-11 11:00:00 |
      | BUS-SUM-189 | Monday-Friday      | 00:00-12:00       | 2040-06-08 11:00:00 | 2 business days    | 2040-06-12 11:00:00 |
      | BUS-SUM-190 | Monday-Friday      | 00:00-12:00       | 2040-06-08 11:00:00 | 1 business week    | 2040-06-15 11:00:00 |
      | BUS-SUM-191 | Monday-Friday      | 00:00-12:00       | 2040-06-08 11:00:00 | -1 business hour   | 2040-06-08 10:00:00 |
      | BUS-SUM-192 | Monday-Friday      | 00:00-12:00       | 2040-06-08 11:00:00 | -1 business day    | 2040-06-07 11:00:00 |
      | BUS-SUM-193 | Monday-Friday      | 00:00-12:00       | 2040-06-08 11:00:00 | 9 business hours   | 2040-06-11 08:00:00 |
      | BUS-SUM-194 | Monday-Friday      | 00:00-12:00       | 2040-06-08 11:00:00 | 5 business seconds | 2040-06-08 11:00:05 |
      | BUS-SUM-195 | Monday-Friday      | 12:00-23:59       | 2040-06-08 23:00:00 | 1 business hour    | 2040-06-11 12:01:00 |
      | BUS-SUM-196 | Monday-Friday      | 12:00-23:59       | 2040-06-08 23:00:00 | 1 business day     | 2040-06-11 23:00:00 |
      | BUS-SUM-197 | Monday-Friday      | 12:00-23:59       | 2040-06-08 23:00:00 | 2 business days    | 2040-06-12 23:00:00 |
      | BUS-SUM-198 | Monday-Friday      | 12:00-23:59       | 2040-06-08 23:00:00 | 1 business week    | 2040-06-15 23:00:00 |
      | BUS-SUM-199 | Monday-Friday      | 12:00-23:59       | 2040-06-08 23:00:00 | -1 business hour   | 2040-06-08 22:00:00 |
      | BUS-SUM-200 | Monday-Friday      | 12:00-23:59       | 2040-06-08 23:00:00 | -1 business day    | 2040-06-07 23:00:00 |
      | BUS-SUM-201 | Monday-Friday      | 12:00-23:59       | 2040-06-08 23:00:00 | 9 business hours   | 2040-06-11 20:01:00 |
      | BUS-SUM-202 | Monday-Friday      | 12:00-23:59       | 2040-06-08 23:00:00 | 5 business seconds | 2040-06-08 23:00:05 |

  Scenario Outline: Work around the clock [<case>]
    Given the all-day work is "yes"
    And the date "<date>"
    When I add "<interval>"
    Then the date is "<result>"

    Examples:
      | case        | date                | interval           | result              |
      | BUS-SUM-203 | 2040-06-08 23:30:00 | 1 business hour    | 2040-06-11 00:30:00 |
      | BUS-SUM-204 | 2040-06-08 23:30:00 | 24 business hours  | 2040-06-11 23:30:00 |
      | BUS-SUM-205 | 2040-06-08 23:30:00 | 1 business day     | 2040-06-11 23:30:00 |
      | BUS-SUM-206 | 2040-06-08 23:30:00 | -1 business hour   | 2040-06-08 22:30:00 |
      | BUS-SUM-207 | 2040-06-08 23:30:00 | -24 business hours | 2040-06-07 23:30:00 |
      | BUS-SUM-208 | 2040-06-08 23:30:00 | -1 business second | 2040-06-08 23:29:59 |
      | BUS-SUM-209 | 2040-06-08 23:30:00 | 0 business hours   | 2040-06-08 23:30:00 |
      | BUS-SUM-210 | 2040-06-08 23:30:00 | 1 business week    | 2040-06-15 23:30:00 |
      | BUS-SUM-211 | 2040-06-09 12:00:00 | 1 business hour    | 2040-06-11 01:00:00 |
      | BUS-SUM-212 | 2040-06-09 12:00:00 | 24 business hours  | 2040-06-12 00:00:00 |
      | BUS-SUM-213 | 2040-06-09 12:00:00 | 1 business day     | 2040-06-12 00:00:00 |
      | BUS-SUM-214 | 2040-06-09 12:00:00 | -1 business hour   | 2040-06-08 23:00:00 |
      | BUS-SUM-215 | 2040-06-09 12:00:00 | -24 business hours | 2040-06-08 00:00:00 |
      | BUS-SUM-216 | 2040-06-09 12:00:00 | -1 business second | 2040-06-08 23:59:59 |
      | BUS-SUM-217 | 2040-06-09 12:00:00 | 0 business hours   | 2040-06-11 00:00:00 |
      | BUS-SUM-218 | 2040-06-09 12:00:00 | 1 business week    | 2040-06-18 00:00:00 |
      | BUS-SUM-219 | 2040-06-11 00:00:00 | 1 business hour    | 2040-06-11 01:00:00 |
      | BUS-SUM-220 | 2040-06-11 00:00:00 | 24 business hours  | 2040-06-12 00:00:00 |
      | BUS-SUM-221 | 2040-06-11 00:00:00 | 1 business day     | 2040-06-12 00:00:00 |
      | BUS-SUM-222 | 2040-06-11 00:00:00 | -1 business hour   | 2040-06-08 23:00:00 |
      | BUS-SUM-223 | 2040-06-11 00:00:00 | -24 business hours | 2040-06-08 00:00:00 |
      | BUS-SUM-224 | 2040-06-11 00:00:00 | -1 business second | 2040-06-08 23:59:59 |
      | BUS-SUM-225 | 2040-06-11 00:00:00 | 0 business hours   | 2040-06-11 00:00:00 |
      | BUS-SUM-226 | 2040-06-11 00:00:00 | 1 business week    | 2040-06-18 00:00:00 |

  Scenario Outline: Work around the clock and on Sundays over a clock change [<case>]
    Working time leaves clock changes out of account.
    Given the all-day work is "yes"
    And the work week is "Monday-Sunday"
    And the date "<date> <zone>"
    When I add "<interval>"
    Then the date is "<result>"

    Examples:
      | case        | zone             | date                | interval         | result              |
      | BUS-SUM-227 | America/New_York | 2040-03-10 23:00:00 | 1 business hour  | 2040-03-11 00:00:00 |
      | BUS-SUM-228 | America/New_York | 2040-03-10 23:00:00 | 2 business hours | 2040-03-11 01:00:00 |
      | BUS-SUM-229 | America/New_York | 2040-03-10 23:00:00 | 1 business day   | 2040-03-11 23:00:00 |
      | BUS-SUM-230 | America/New_York | 2040-03-10 23:00:00 | -1 business hour | 2040-03-10 22:00:00 |
      | BUS-SUM-231 | America/New_York | 2040-03-10 23:00:00 | 3 business hours | 2040-03-11 03:00:00 |
      | BUS-SUM-232 | America/New_York | 2040-03-11 01:30:00 | 1 business hour  | 2040-03-11 03:30:00 |
      | BUS-SUM-233 | America/New_York | 2040-03-11 01:30:00 | 2 business hours | 2040-03-11 03:30:00 |
      | BUS-SUM-234 | America/New_York | 2040-03-11 01:30:00 | 1 business day   | 2040-03-12 01:30:00 |
      | BUS-SUM-235 | America/New_York | 2040-03-11 01:30:00 | -1 business hour | 2040-03-11 00:30:00 |
      | BUS-SUM-236 | America/New_York | 2040-03-11 01:30:00 | 3 business hours | 2040-03-11 04:30:00 |
      | BUS-SUM-237 | America/New_York | 2040-11-04 00:30:00 | 1 business hour  | 2040-11-04 01:30:00 |
      | BUS-SUM-238 | America/New_York | 2040-11-04 00:30:00 | 2 business hours | 2040-11-04 02:30:00 |
      | BUS-SUM-239 | America/New_York | 2040-11-04 00:30:00 | 1 business day   | 2040-11-05 00:30:00 |
      | BUS-SUM-240 | America/New_York | 2040-11-04 00:30:00 | -1 business hour | 2040-11-03 23:30:00 |
      | BUS-SUM-241 | America/New_York | 2040-11-04 00:30:00 | 3 business hours | 2040-11-04 03:30:00 |
      | BUS-SUM-242 | America/New_York | 2040-11-04 02:30:00 | 1 business hour  | 2040-11-04 03:30:00 |
      | BUS-SUM-243 | America/New_York | 2040-11-04 02:30:00 | 2 business hours | 2040-11-04 04:30:00 |
      | BUS-SUM-244 | America/New_York | 2040-11-04 02:30:00 | 1 business day   | 2040-11-05 02:30:00 |
      | BUS-SUM-245 | America/New_York | 2040-11-04 02:30:00 | -1 business hour | 2040-11-04 01:30:00 |
      | BUS-SUM-246 | America/New_York | 2040-11-04 02:30:00 | 3 business hours | 2040-11-04 05:30:00 |

  Scenario Outline: Find the working moment from which an interval leads to the given one [<case>]
    Refused means that the search found no start.
    Given the holidays are "2039-12-23, 2039-12-26, 2039-12-27, 2040-01-02"
    And the date "<date>"
    When I find the date that reaches it by adding "<interval>"
    Then the request is "<start>"

    Examples:
      | case        | date                | interval               | start               |
      | BUS-SUM-247 | 2039-12-28 09:00:00 | 1 business hour        | 2039-12-22 16:00:00 |
      | BUS-SUM-248 | 2039-12-28 09:00:00 | 1 business day         | 2039-12-22 09:00:00 |
      | BUS-SUM-249 | 2039-12-28 09:00:00 | 1 business week        | 2039-12-21 09:00:00 |
      | BUS-SUM-250 | 2039-12-28 09:00:00 | 1 business month       | 2039-11-28 09:00:00 |
      | BUS-SUM-251 | 2039-12-28 09:00:00 | -1 business day        | 2039-12-29 09:00:00 |
      | BUS-SUM-252 | 2039-12-28 09:00:00 | 1 business week 1 hour | 2039-12-15 16:00:00 |
      | BUS-SUM-253 | 2039-12-28 10:00:00 | 1 business hour        | 2039-12-28 09:00:00 |
      | BUS-SUM-254 | 2039-12-28 10:00:00 | 1 business day         | 2039-12-22 10:00:00 |
      | BUS-SUM-255 | 2039-12-28 10:00:00 | 1 business week        | 2039-12-21 10:00:00 |
      | BUS-SUM-256 | 2039-12-28 10:00:00 | 1 business month       | 2039-11-28 10:00:00 |
      | BUS-SUM-257 | 2039-12-28 10:00:00 | -1 business day        | 2039-12-29 10:00:00 |
      | BUS-SUM-258 | 2039-12-28 10:00:00 | 1 business week 1 hour | 2039-12-21 09:00:00 |
      | BUS-SUM-259 | 2039-12-22 17:00:00 | 1 business hour        | 2039-12-22 16:00:00 |
      | BUS-SUM-260 | 2039-12-22 17:00:00 | 1 business day         | 2039-12-22 09:00:00 |
      | BUS-SUM-261 | 2039-12-22 17:00:00 | 1 business week        | 2039-12-21 09:00:00 |
      | BUS-SUM-262 | 2039-12-22 17:00:00 | 1 business month       | 2039-11-28 09:00:00 |
      | BUS-SUM-263 | 2039-12-22 17:00:00 | -1 business day        | 2039-12-29 09:00:00 |
      | BUS-SUM-264 | 2039-12-22 17:00:00 | 1 business week 1 hour | 2039-12-15 16:00:00 |
      | BUS-SUM-265 | 2040-01-03 09:00:00 | 1 business hour        | 2039-12-30 16:00:00 |
      | BUS-SUM-266 | 2040-01-03 09:00:00 | 1 business day         | 2039-12-30 09:00:00 |
      | BUS-SUM-267 | 2040-01-03 09:00:00 | 1 business month       | 2039-12-02 09:00:00 |
      | BUS-SUM-268 | 2040-01-03 09:00:00 | -1 business day        | 2040-01-04 09:00:00 |

  Scenario Outline: Find the working moment from which an interval leads to the given one: refused [<case>]
    Refused means that the search found no start.
    Given the holidays are "2039-12-23, 2039-12-26, 2039-12-27, 2040-01-02"
    And the date "<date>"
    When I find the date that reaches it by adding "<interval>"
    Then the request is refused

    Examples:
      | case        | date                | interval               |
      | BUS-SUM-269 | 2040-01-02 12:00:00 | 1 business hour        |
      | BUS-SUM-270 | 2040-01-02 12:00:00 | 1 business day         |
      | BUS-SUM-271 | 2040-01-02 12:00:00 | 1 business week        |
      | BUS-SUM-272 | 2040-01-02 12:00:00 | 1 business month       |
      | BUS-SUM-273 | 2040-01-02 12:00:00 | -1 business day        |
      | BUS-SUM-274 | 2040-01-02 12:00:00 | 1 business week 1 hour |
      | BUS-SUM-275 | 2040-01-03 09:00:00 | 1 business week        |
      | BUS-SUM-276 | 2040-01-03 09:00:00 | 1 business week 1 hour |
