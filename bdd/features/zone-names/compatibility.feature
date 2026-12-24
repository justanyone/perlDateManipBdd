@observed-compatibility @disputed @zone-names
Feature: Retain selected zone-name edge behavior
  These outcomes preserve selected unsupported shapes and collision behavior.
  They do not make an empty name, omitted field, extra field, or collision portable input.

  Background:
    Given a fresh timezone service with named-zone data version tzdata2026c
    And zone-name matching ignores letter case

  Scenario Outline: Retain a selected edge sequence
    When I execute the typed zone-name requests <request sequence>
    Then the observed ordered outcomes are <outcome trace>

    Examples:
      | case | request sequence | outcome trace |
      | ZN-ALIAS-CHAIN-SNAPSHOT | [{"operation":"define zone alias","typed arguments":["chain-a","America/Chicago"]},{"operation":"define zone alias","typed arguments":["chain-b","chain-a"]},{"operation":"define zone alias","typed arguments":["chain-a","Europe/London"]},{"operation":"resolve first matching zone","typed arguments":["chain-a"]},{"operation":"resolve first matching zone","typed arguments":["chain-b"]}] | [{"kind":"accepted","status":0},{"kind":"accepted","status":0},{"kind":"accepted","status":0},{"kind":"first matching zone","value":"Europe/London"},{"kind":"first matching zone","value":"America/Chicago"}] |
      | ZN-ALIAS-EMPTY | [{"operation":"define zone alias","typed arguments":["","America/Chicago"]},{"operation":"resolve first matching zone","typed arguments":[""]}] | [{"kind":"accepted","status":0},{"kind":"first matching zone","value":"America/Chicago"}] |
      | ZN-ALIAS-OMITTED | [{"operation":"define zone alias","typed arguments":[]}] | [{"kind":"rejected","status":1}] |
      | ZN-ALIAS-MISSING-TARGET | [{"operation":"define zone alias","typed arguments":["missing-target-zone"]},{"operation":"resolve first matching zone","typed arguments":["missing-target-zone"]}] | [{"kind":"rejected","status":1},{"kind":"unrecognized request","value":null}] |
      | ZN-ALIAS-EMPTY-TARGET | [{"operation":"define zone alias","typed arguments":["empty-target-zone",""]},{"operation":"resolve first matching zone","typed arguments":["empty-target-zone"]}] | [{"kind":"rejected","status":1},{"kind":"unrecognized request","value":null}] |
      | ZN-ALIAS-EXTRA-ARGUMENT | [{"operation":"define zone alias","typed arguments":["extra-zone","America/Chicago","ignored"]},{"operation":"resolve first matching zone","typed arguments":["extra-zone"]}] | [{"kind":"accepted","status":0},{"kind":"first matching zone","value":"America/Chicago"}] |
      | ZN-ABBREV-EMPTY-PREFERENCE | [{"operation":"set abbreviation zone preference","typed arguments":["EDT"]},{"operation":"resolve all matching zones","typed arguments":["EDT"]},{"operation":"resolve first matching zone","typed arguments":["EDT"]}] | [{"kind":"accepted","result":[]},{"kind":"matching zones","values":[]},{"kind":"no matching zone","value":""}] |
      | ZN-ABBREV-OMITTED | [{"operation":"set abbreviation zone preference","typed arguments":[]}] | [{"kind":"rejected","result":[1],"reason":"unknown abbreviation"}] |
      | ZN-ABBREV-EMPTY | [{"operation":"set abbreviation zone preference","typed arguments":[""]}] | [{"kind":"rejected","result":[1],"reason":"unknown abbreviation"}] |
      | ZN-ABBREV-UNDEFINED-ZONE | [{"operation":"set abbreviation zone preference","typed arguments":["EDT",null]}] | [{"kind":"rejected","result":[2,null],"reason":"unknown zone"}] |
      | ZN-ABBREV-EMPTY-ZONE | [{"operation":"set abbreviation zone preference","typed arguments":["EDT",""]}] | [{"kind":"rejected","result":[2,""],"reason":"unknown zone"}] |
      | ZN-COLLISION-ALIAS-ABBREV | [{"operation":"define zone alias","typed arguments":["EDT","Europe/London"]},{"operation":"resolve all matching zones","typed arguments":["EDT"]},{"operation":"set abbreviation zone preference","typed arguments":["EDT","America/New_York"]},{"operation":"resolve all matching zones","typed arguments":["EDT"]},{"operation":"define zone alias","typed arguments":["EDT","reset"]},{"operation":"resolve all matching zones","typed arguments":["EDT"]}] | [{"kind":"accepted","status":0},{"kind":"matching zones","values":["Europe/London"]},{"kind":"accepted","result":[]},{"kind":"matching zones","values":["Europe/London"]},{"kind":"accepted","status":0},{"kind":"matching zones","values":["America/New_York"]}] |
