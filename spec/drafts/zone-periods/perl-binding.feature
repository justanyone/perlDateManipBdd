@draft @timezone @periods @perl-binding @excluded-from-portable-suite @reference-observed
Feature: Date-Manip Perl binding details for timezone period queries
  These rows preserve native scalar/list carriers, warnings, and exceptions.
  A record-list hash is SHA-256 over compact canonical JSON in returned order.

  Background:
    Given a fresh Perl process and temporary working directory
    And only PATH, PERL5LIB, TZ, LANG, and LC_ALL are inherited as recorded
    And a new Date::Manip::Date 7.00 object is configured with the exact "oo" reference profile
    And its public timezone service reports "tzdata2026c" and "tzcode2026c"

  Scenario Outline: Preserve native contexts for <case>
    Given the public timezone method <callable>
    When it is called with the exact native argument specification <arguments> in scalar and list context
    Then the scalar result is <scalar>
    And the list result is <list>
    And the ordered native list hash is <list_hash>
    And each context captures exactly <warnings> warnings
    And the native exception outcome is <exception>
    And the timezone error is empty immediately before and after each call
    And no call writes to standard output

    Examples:
      | case | callable | arguments | scalar | list | list_hash | warnings | exception |
      | ZP-PERIODS-UTC-SINGLE | periods | [{"type":"text","value":"UTC"},{"type":"number","value":2040}] | number 0 | 0 records | 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945 | 0 | none |
      | ZP-PERIODS-FIXED-SINGLE | periods | [{"type":"text","value":"Etc/GMT+5"},{"type":"number","value":2040}] | number 0 | 0 records | 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945 | 0 | none |
      | ZP-PERIODS-DST-SINGLE | periods | [{"type":"text","value":"America/Chicago"},{"type":"number","value":2040}] | number 2 | 2 records | 5a44ea12cacb025f5da50578e17804be327dea19571cb97b3c4ddeb99665f60a | 0 | none |
      | ZP-PERIODS-DST-RANGE | periods | [{"type":"text","value":"America/Chicago"},{"type":"number","value":2039},{"type":"number","value":2040}] | number 4 | 4 records | 04fb38fec22162a7124bc0d7b1b37f0673bf6d2b0ca028cb278cdaca97106828 | 0 | none |
      | ZP-PERIODS-OMITTED-START | periods | [{"type":"text","value":"America/Chicago"},{"type":"absent"},{"type":"number","value":1883}] | number 2 | 2 records | 98d2f6fc0b20b4cf4f1228669cf349d3472353b0ee2e72a5d954019f91520218 | 0 | none |
      | ZP-PERIODS-DECREASING | periods | [{"type":"text","value":"America/Chicago"},{"type":"number","value":2041},{"type":"number","value":2040}] | number 0 | 0 records | 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945 | 0 | none |
      | ZP-PERIODS-FUTURE-DST | periods | [{"type":"text","value":"America/Chicago"},{"type":"number","value":2100}] | number 2 | 2 records | 4e4bacba96dc64554f4b5daffe77bf420aa009e68cd96d1483b57d9582cda2b2 | 0 | none |
      | ZP-PERIODS-FUTURE-STABLE | periods | [{"type":"text","value":"Etc/GMT+5"},{"type":"number","value":2100}] | number 0 | 0 records | 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945 | 0 | none |
      | ZP-PERIODS-INVALID-ZONE | periods | [{"type":"text","value":"Not/A_Zone"},{"type":"number","value":2040}] | undefined | 0 records | 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945 | 1 | none |
      | ZP-PERIODS-NONNUMERIC-YEAR | periods | [{"type":"text","value":"America/Chicago"},{"type":"text","value":"x"}] | number 0 | 0 records | 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945 | 1 | none |
      | ZP-PERIODS-ABSENT-YEAR | periods | [{"type":"text","value":"America/Chicago"},{"type":"absent"}] | number 0 | 0 records | 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945 | 0 | none |
      | ZP-ALL-UTC-ALIAS | all_periods | [{"type":"text","value":"UTC"},{"type":"number","value":2040}] | number 1 | 1 records | 809f3768fc543a70737a3b04bc7ff2dbf3967bf4ccc316ec60f38f1a0ce79e46 | 0 | none |
      | ZP-ALL-FIXED | all_periods | [{"type":"text","value":"Etc/GMT+5"},{"type":"number","value":2040}] | number 1 | 1 records | 620ca0ceefe4f46c1a14493304aade9783e11d0afb4b267f41a4568face79b41 | 0 | none |
      | ZP-ALL-DST | all_periods | [{"type":"text","value":"America/Chicago"},{"type":"number","value":2040}] | number 3 | 3 records | c7377d5ff2b59d73e60b684a7b87125fa85fa7f2d13ab4b9b9f6f93272329112 | 0 | none |
      | ZP-ALL-FUTURE-DST | all_periods | [{"type":"text","value":"America/Chicago"},{"type":"number","value":2100}] | number 3 | 3 records | 456b253eda12b7508315450463c073c5ef805cb7cb3eb5c1595ec9fe921e53eb | 0 | none |
      | ZP-ALL-ENDPOINT-0001 | all_periods | [{"type":"text","value":"America/Chicago"},{"type":"number","value":1}] | number 1 | 1 records | 3d705bf554a5fc310514df5e7c78cb27eaecb47e37947200662c84ba935eb705 | 0 | none |
      | ZP-ALL-ENDPOINT-9999 | all_periods | [{"type":"text","value":"America/Chicago"},{"type":"number","value":9999}] | number 3 | 3 records | e98cc8a2e4d9a6ba4f90c9500851be34791dfaba18760fcfd1c46b55e018f977 | 0 | none |
      | ZP-ALL-INVALID-ZONE | all_periods | [{"type":"text","value":"Not/A_Zone"},{"type":"number","value":2040}] | undefined | 0 records | 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945 | 1 | none |
      | ZP-ALL-NONNUMERIC-YEAR | all_periods | [{"type":"text","value":"America/Chicago"},{"type":"text","value":"x"}] | number 0 | 0 records | 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945 | 1 | none |
      | ZP-DATE-ABSOLUTE-NORMAL | date_period | [{"type":"field-list","value":[2040,1,15,12,0,0]},{"type":"text","value":"America/Chicago"},{"type":"number","value":0},{"type":"number","value":0}] | period record | 1 records | 77a97ebe5048e26ac15328b9894971b6ebe0ee8459d880084f16118570e200cd | 0 | none |
      | ZP-DATE-WALL-NORMAL | date_period | [{"type":"field-list","value":[2040,1,15,12,0,0]},{"type":"text","value":"America/Chicago"},{"type":"number","value":1},{"type":"number","value":0}] | period record | 1 records | 77a97ebe5048e26ac15328b9894971b6ebe0ee8459d880084f16118570e200cd | 0 | none |
      | ZP-DATE-WALL-GAP | date_period | [{"type":"field-list","value":[2040,3,11,2,30,0]},{"type":"text","value":"America/Chicago"},{"type":"number","value":1},{"type":"number","value":0}] | undefined | 0 records | 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945 | 0 | none |
      | ZP-DATE-WALL-OVERLAP-STANDARD | date_period | [{"type":"field-list","value":[2040,11,4,1,30,0]},{"type":"text","value":"America/Chicago"},{"type":"number","value":1},{"type":"number","value":0}] | period record | 1 records | a42e3ef6d1fb12b2aee424976608688fb50d4a3a04b537ec37e0a2e348222c8c | 0 | none |
      | ZP-DATE-WALL-OVERLAP-DAYLIGHT | date_period | [{"type":"field-list","value":[2040,11,4,1,30,0]},{"type":"text","value":"America/Chicago"},{"type":"number","value":1},{"type":"number","value":1}] | period record | 1 records | 94bb7b1f70d5b81adffc81dcc54c59c8190db5bd0dd7b2af10bb957251f65dab | 0 | none |
      | ZP-DATE-WALL-FIXED | date_period | [{"type":"field-list","value":[2040,6,1,12,0,0]},{"type":"text","value":"Etc/GMT+5"},{"type":"number","value":1},{"type":"number","value":0}] | period record | 1 records | 620ca0ceefe4f46c1a14493304aade9783e11d0afb4b267f41a4568face79b41 | 0 | none |
      | ZP-DATE-INVALID-ZONE | date_period | [{"type":"field-list","value":[2040,1,15,12,0,0]},{"type":"text","value":"Not/A_Zone"},{"type":"number","value":0},{"type":"number","value":0}] | undefined | 0 records | 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945 | 1 | none |
      | ZP-DATE-YEAR-NEGATIVE | date_period | [{"type":"field-list","value":[-1,1,1,0,0,0]},{"type":"text","value":"America/Chicago"},{"type":"number","value":0},{"type":"number","value":0}] | undefined | 0 records | 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945 | 0 | none |
      | ZP-DATE-YEAR-10000 | date_period | [{"type":"field-list","value":[10000,1,1,0,0,0]},{"type":"text","value":"America/Chicago"},{"type":"number","value":0},{"type":"number","value":0}] | undefined | 0 records | 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945 | 0 | none |
      | ZP-DATE-MALFORMED-SHORT | date_period | [{"type":"field-list","value":[2040,1]},{"type":"text","value":"America/Chicago"},{"type":"number","value":0},{"type":"number","value":0}] | undefined | 0 records | 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945 | 1 | none |
      | ZP-DATE-UNSUPPORTED-CARRIER | date_period | [{"type":"text","value":"2040-01-15 12:00:00"},{"type":"text","value":"America/Chicago"},{"type":"number","value":0},{"type":"number","value":0}] | no return | no return | no return | 0 | interrupted before return |
      | ZP-DATE-COERCED-FLAGS | date_period | [{"type":"field-list","value":[2040,11,4,1,30,0]},{"type":"text","value":"America/Chicago"},{"type":"text","value":"wall"},{"type":"text","value":"daylight"}] | period record | 1 records | a42e3ef6d1fb12b2aee424976608688fb50d4a3a04b537ec37e0a2e348222c8c | 1 | none |

  Scenario Outline: Preserve exact native warning text for <case>
    When the case is called in scalar and list context
    Then each call emits exactly the native warning "<warning>"

    Examples:
      | case | warning |
      | ZP-PERIODS-INVALID-ZONE | ERROR: [periods] Invalid zone: Not/A_Zone at /home/kevin/my_code/perlDateManipBdd/tools/probes/zone-period-family/probe.pl line 73. |
      | ZP-PERIODS-NONNUMERIC-YEAR | Argument "x" isn't numeric in addition (+) at /home/kevin/my_code/perlDateManipBdd/local/date-manip-7.00/lib/perl5/Date/Manip/TZ.pm line 1320. |
      | ZP-ALL-INVALID-ZONE | ERROR: [periods] Invalid zone: Not/A_Zone at /home/kevin/my_code/perlDateManipBdd/tools/probes/zone-period-family/probe.pl line 73. |
      | ZP-ALL-NONNUMERIC-YEAR | Argument "x" isn't numeric in addition (+) at /home/kevin/my_code/perlDateManipBdd/local/date-manip-7.00/lib/perl5/Date/Manip/TZ.pm line 1223. |
      | ZP-DATE-INVALID-ZONE | ERROR: [date_period] Invalid zone: Not/A_Zone at /home/kevin/my_code/perlDateManipBdd/tools/probes/zone-period-family/probe.pl line 73. |
      | ZP-DATE-MALFORMED-SHORT | ERROR: [date_period] Impossible error at /home/kevin/my_code/perlDateManipBdd/tools/probes/zone-period-family/probe.pl line 73. |
      | ZP-DATE-COERCED-FLAGS | Argument "daylight" isn't numeric in numeric eq (==) at /home/kevin/my_code/perlDateManipBdd/local/date-manip-7.00/lib/perl5/Date/Manip/TZ.pm line 1388. |

  Scenario: An unsupported text date carrier interrupts both native calls
    When date_period receives the text date carrier "2040-01-15 12:00:00" for zone "America/Chicago"
    Then scalar context is interrupted before producing a return value
    And list context is interrupted before producing a return value
    And both exceptions are exactly "Can't use string ("2040-01-15 12:00:00") as an ARRAY ref while "strict refs" in use at /home/kevin/my_code/perlDateManipBdd/local/date-manip-7.00/lib/perl5/Date/Manip/TZ.pm line 1357."
    And both calls emit no warnings
    And the timezone error remains empty after each exception
