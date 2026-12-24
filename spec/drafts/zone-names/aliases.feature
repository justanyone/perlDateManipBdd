@portable @zone-names @observed-reference
Feature: Define and update timezone aliases
  A successful alias definition maps one supplied name to a resolvable named zone.
  Each example gives the complete ordered request sequence and literal outcomes.

  Background:
    Given a fresh timezone service with named-zone data version tzdata2026c
    And zone-name matching ignores letter case

  Scenario Outline: Apply an alias state sequence
    When I execute the typed zone-name requests <request sequence>
    Then the ordered outcomes are <outcome trace>

    Examples:
      | case | request sequence | outcome trace |
      | ZN-ALIAS-ADD-CASE | [{"operation":"define zone alias","typed arguments":["Desk-Central","america/chicago"]},{"operation":"resolve first matching zone","typed arguments":["DESK-CENTRAL"]},{"operation":"resolve all matching zones","typed arguments":["desk-central"]}] | [{"kind":"accepted","status":0},{"kind":"first matching zone","value":"America/Chicago"},{"kind":"matching zones","values":["America/Chicago"]}] |
      | ZN-ALIAS-REPLACE | [{"operation":"define zone alias","typed arguments":["project-zone","America/Chicago"]},{"operation":"resolve first matching zone","typed arguments":["project-zone"]},{"operation":"define zone alias","typed arguments":["PROJECT-ZONE","Europe/London"]},{"operation":"resolve first matching zone","typed arguments":["project-zone"]}] | [{"kind":"accepted","status":0},{"kind":"first matching zone","value":"America/Chicago"},{"kind":"accepted","status":0},{"kind":"first matching zone","value":"Europe/London"}] |
      | ZN-ALIAS-FAILED-REPLACE | [{"operation":"define zone alias","typed arguments":["retained-zone","America/Chicago"]},{"operation":"define zone alias","typed arguments":["retained-zone","No/Such_Zone"]},{"operation":"resolve first matching zone","typed arguments":["retained-zone"]}] | [{"kind":"accepted","status":0},{"kind":"rejected","status":1},{"kind":"first matching zone","value":"America/Chicago"}] |
      | ZN-ALIAS-TARGET-ALIAS | [{"operation":"resolve first matching zone","typed arguments":["US/Eastern"]},{"operation":"define zone alias","typed arguments":["east-office","US/Eastern"]},{"operation":"resolve first matching zone","typed arguments":["east-office"]}] | [{"kind":"first matching zone","value":"America/New_York"},{"kind":"accepted","status":0},{"kind":"first matching zone","value":"America/New_York"}] |
      | ZN-ALIAS-OVERRIDE-BUILTIN | [{"operation":"resolve first matching zone","typed arguments":["US/Eastern"]},{"operation":"define zone alias","typed arguments":["US/Eastern","Europe/London"]},{"operation":"resolve first matching zone","typed arguments":["us/eastern"]},{"operation":"define zone alias","typed arguments":["US/EASTERN","RESET"]},{"operation":"resolve first matching zone","typed arguments":["US/Eastern"]}] | [{"kind":"first matching zone","value":"America/New_York"},{"kind":"accepted","status":0},{"kind":"first matching zone","value":"Europe/London"},{"kind":"accepted","status":0},{"kind":"first matching zone","value":"America/New_York"}] |
      | ZN-ALIAS-RESET-ALL | [{"operation":"define zone alias","typed arguments":["reset-alpha","America/Chicago"]},{"operation":"define zone alias","typed arguments":["reset-beta","Europe/London"]},{"operation":"define zone alias","typed arguments":["RESET","ignored"]},{"operation":"resolve first matching zone","typed arguments":["reset-alpha"]},{"operation":"resolve first matching zone","typed arguments":["reset-beta"]}] | [{"kind":"accepted","status":0},{"kind":"accepted","status":0},{"kind":"accepted","status":0},{"kind":"unrecognized request","value":null},{"kind":"unrecognized request","value":null}] |
