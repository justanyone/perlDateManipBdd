@portable @zone-names @observed-reference
Feature: Set named-zone preferences for timezone abbreviations
  An abbreviation preference is an ordered subset of named zones that have used it.
  Each example gives the complete ordered request sequence and literal outcomes.

  Background:
    Given a fresh timezone service with named-zone data version tzdata2026c
    And zone-name matching ignores letter case

  Scenario Outline: Apply an abbreviation preference sequence
    When I execute the typed zone-name requests <request sequence>
    Then the ordered outcomes are <outcome trace>

    Examples:
      | case | request sequence | outcome trace |
      | ZN-ABBREV-ORDER-CASE | [{"operation":"set abbreviation zone preference","typed arguments":["eDt","america/toronto","AMERICA/NEW_YORK"]},{"operation":"resolve all matching zones","typed arguments":["EDT"]},{"operation":"resolve first matching zone","typed arguments":["edt"]}] | [{"kind":"accepted","result":[]},{"kind":"matching zones","values":["America/Toronto","America/New_York"]},{"kind":"first matching zone","value":"America/Toronto"}] |
      | ZN-ABBREV-DUPLICATE | [{"operation":"set abbreviation zone preference","typed arguments":["EDT","America/New_York","America/New_York","America/Toronto"]},{"operation":"resolve all matching zones","typed arguments":["EDT"]}] | [{"kind":"accepted","result":[]},{"kind":"matching zones","values":["America/New_York","America/Toronto"]}] |
      | ZN-ABBREV-ALIAS-ZONE | [{"operation":"set abbreviation zone preference","typed arguments":["EDT","US/Eastern"]},{"operation":"resolve all matching zones","typed arguments":["EDT"]}] | [{"kind":"accepted","result":[]},{"kind":"matching zones","values":["America/New_York"]}] |
      | ZN-ABBREV-RESET-ONE | [{"operation":"set abbreviation zone preference","typed arguments":["EDT","America/Toronto"]},{"operation":"resolve first matching zone","typed arguments":["EDT"]},{"operation":"set abbreviation zone preference","typed arguments":["edt","RESET"]},{"operation":"resolve first matching zone","typed arguments":["EDT"]}] | [{"kind":"accepted","result":[]},{"kind":"first matching zone","value":"America/Toronto"},{"kind":"reset accepted","result":[0]},{"kind":"first matching zone","value":"America/New_York"}] |
      | ZN-ABBREV-RESET-ALL | [{"operation":"set abbreviation zone preference","typed arguments":["EDT","America/Toronto"]},{"operation":"resolve first matching zone","typed arguments":["EDT"]},{"operation":"set abbreviation zone preference","typed arguments":["RESET"]},{"operation":"resolve first matching zone","typed arguments":["EDT"]}] | [{"kind":"accepted","result":[]},{"kind":"first matching zone","value":"America/Toronto"},{"kind":"reset accepted","result":[0]},{"kind":"first matching zone","value":"America/New_York"}] |
      | ZN-ABBREV-UNKNOWN | [{"operation":"set abbreviation zone preference","typed arguments":["ZZQ","America/New_York"]}] | [{"kind":"rejected","result":[1],"reason":"unknown abbreviation"}] |
      | ZN-ABBREV-UNKNOWN-ZONE | [{"operation":"set abbreviation zone preference","typed arguments":["EDT","No/Such_Zone"]}] | [{"kind":"rejected","result":[2,"No/Such_Zone"],"reason":"unknown zone"}] |
      | ZN-ABBREV-NONMEMBER | [{"operation":"set abbreviation zone preference","typed arguments":["EDT","Asia/Tokyo"]}] | [{"kind":"rejected","result":[3,"Asia/Tokyo"],"reason":"zone has not used abbreviation"}] |
