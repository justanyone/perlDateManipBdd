@observed-compatibility @disputed @week-year-start
Feature: Week-year-start outcomes outside the supported year domain
  These rows preserve selected public outcomes without treating the input or
  returned fields as a valid civil date. Omitted, absent, and empty remain distinct.

  Background:
    Given the fixed calendar-service profile is
      | property | value |
      | calendar | proleptic Gregorian |
      | first weekday | Monday, numbered 1 where Monday=1 through Sunday=7 |
      | week-one rule | jan4, meaning week one contains January 4 |
      | language | English |
      | timezone | Etc/UTC |
      | reference clock | no clock input is used by this operation |

  Scenario Outline: Retain a selected unsupported input outcome
    When I request calendar.week-year-start with typed arguments <typed arguments>
    Then the observed ordered fields are <observed fields>
    And the generic diagnostic class is <diagnostic class>
    And the request uses profile <profile>
    But the request remains outside the portable supported-year domain

    Examples:
      | case | profile | typed arguments | observed fields | diagnostic class |
      | WYS-OMITTED | fixed-calendar-service | [] | {"year":{"kind":"absent"},"month":1,"day":2} | diagnostic emitted |
      | WYS-ABSENT | fixed-calendar-service | [{"kind":"absent"}] | {"year":{"kind":"absent"},"month":1,"day":2} | diagnostic emitted |
      | WYS-EMPTY | fixed-calendar-service | [{"kind":"text","value":""}] | {"year":{"kind":"text","value":""},"month":1,"day":2} | diagnostic emitted |
      | WYS-TEXT | fixed-calendar-service | [{"kind":"text","value":"year"}] | {"year":{"kind":"text","value":"year"},"month":1,"day":2} | diagnostic emitted |
      | WYS-FRACTION | fixed-calendar-service | [{"kind":"decimal","value":2000.5}] | {"year":2000.5,"month":1,"day":3} | none |
      | WYS-ZERO | fixed-calendar-service | [{"kind":"integer","value":0}] | {"year":0,"month":1,"day":2} | none |
      | WYS-NEGATIVE | fixed-calendar-service | [{"kind":"integer","value":-1}] | {"year":-1,"month":1,"day":3} | none |
      | WYS-YEAR10000 | fixed-calendar-service | [{"kind":"integer","value":10000}] | {"year":10000,"month":1,"day":3} | none |
