@source-binding @perl-binding @excluded-from-portable-handoff
Feature: Native zone-name customization carriers and diagnostics
  These rows retain each Perl calling context, native return, warning, and error read.

  Background:
    Given Perl loads Date-Manip 7.00 from the pinned local installation
    And every case has a fresh configured Date and timezone service
    And every native request clears and reads public error text before and reads it after

  Scenario Outline: Preserve every native call step
    Given native step <binding step> belongs to case <case>
    When Perl calls <operation> in <context> context with arguments <arguments>
    Then the native outcome is <native outcome>
    And its diagnostics are <diagnostics>
    And the public error clear outcome is <error clear>
    And the public error outcomes are <error before> before and <error after> after

    Examples:
      | binding step | case | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | ZN-ALIAS-ADD-CASE-S01 | ZN-ALIAS-ADD-CASE | define_alias | scalar | ["Desk-Central","america/chicago"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-ADD-CASE-S02 | ZN-ALIAS-ADD-CASE | zone | scalar | ["DESK-CENTRAL"] | scalar "America/Chicago" | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-ADD-CASE-S03 | ZN-ALIAS-ADD-CASE | zone | list | ["desk-central"] | list ["America/Chicago"] | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-REPLACE-S01 | ZN-ALIAS-REPLACE | define_alias | scalar | ["project-zone","America/Chicago"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-REPLACE-S02 | ZN-ALIAS-REPLACE | zone | scalar | ["project-zone"] | scalar "America/Chicago" | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-REPLACE-S03 | ZN-ALIAS-REPLACE | define_alias | scalar | ["PROJECT-ZONE","Europe/London"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-REPLACE-S04 | ZN-ALIAS-REPLACE | zone | scalar | ["project-zone"] | scalar "Europe/London" | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-FAILED-REPLACE-S01 | ZN-ALIAS-FAILED-REPLACE | define_alias | scalar | ["retained-zone","America/Chicago"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-FAILED-REPLACE-S02 | ZN-ALIAS-FAILED-REPLACE | define_alias | scalar | ["retained-zone","No/Such_Zone"] | scalar 1 | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-FAILED-REPLACE-S03 | ZN-ALIAS-FAILED-REPLACE | zone | scalar | ["retained-zone"] | scalar "America/Chicago" | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-TARGET-ALIAS-S01 | ZN-ALIAS-TARGET-ALIAS | zone | scalar | ["US/Eastern"] | scalar "America/New_York" | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-TARGET-ALIAS-S02 | ZN-ALIAS-TARGET-ALIAS | define_alias | scalar | ["east-office","US/Eastern"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-TARGET-ALIAS-S03 | ZN-ALIAS-TARGET-ALIAS | zone | scalar | ["east-office"] | scalar "America/New_York" | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-CHAIN-SNAPSHOT-S01 | ZN-ALIAS-CHAIN-SNAPSHOT | define_alias | scalar | ["chain-a","America/Chicago"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-CHAIN-SNAPSHOT-S02 | ZN-ALIAS-CHAIN-SNAPSHOT | define_alias | scalar | ["chain-b","chain-a"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-CHAIN-SNAPSHOT-S03 | ZN-ALIAS-CHAIN-SNAPSHOT | define_alias | scalar | ["chain-a","Europe/London"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-CHAIN-SNAPSHOT-S04 | ZN-ALIAS-CHAIN-SNAPSHOT | zone | scalar | ["chain-a"] | scalar "Europe/London" | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-CHAIN-SNAPSHOT-S05 | ZN-ALIAS-CHAIN-SNAPSHOT | zone | scalar | ["chain-b"] | scalar "America/Chicago" | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-OVERRIDE-BUILTIN-S01 | ZN-ALIAS-OVERRIDE-BUILTIN | zone | scalar | ["US/Eastern"] | scalar "America/New_York" | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-OVERRIDE-BUILTIN-S02 | ZN-ALIAS-OVERRIDE-BUILTIN | define_alias | scalar | ["US/Eastern","Europe/London"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-OVERRIDE-BUILTIN-S03 | ZN-ALIAS-OVERRIDE-BUILTIN | zone | scalar | ["us/eastern"] | scalar "Europe/London" | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-OVERRIDE-BUILTIN-S04 | ZN-ALIAS-OVERRIDE-BUILTIN | define_alias | scalar | ["US/EASTERN","RESET"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-OVERRIDE-BUILTIN-S05 | ZN-ALIAS-OVERRIDE-BUILTIN | zone | scalar | ["US/Eastern"] | scalar "America/New_York" | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-RESET-ALL-S01 | ZN-ALIAS-RESET-ALL | define_alias | scalar | ["reset-alpha","America/Chicago"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-RESET-ALL-S02 | ZN-ALIAS-RESET-ALL | define_alias | scalar | ["reset-beta","Europe/London"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-RESET-ALL-S03 | ZN-ALIAS-RESET-ALL | define_alias | scalar | ["RESET","ignored"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-RESET-ALL-S04 | ZN-ALIAS-RESET-ALL | zone | scalar | ["reset-alpha"] | completed with undefined scalar | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-RESET-ALL-S05 | ZN-ALIAS-RESET-ALL | zone | scalar | ["reset-beta"] | completed with undefined scalar | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-EMPTY-S01 | ZN-ALIAS-EMPTY | define_alias | scalar | ["","America/Chicago"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-EMPTY-S02 | ZN-ALIAS-EMPTY | zone | scalar | [""] | scalar "America/Chicago" | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-OMITTED-S01 | ZN-ALIAS-OMITTED | define_alias | scalar | [] | scalar 1 | warnings ["Use of uninitialized value $alias in lc","Use of uninitialized value $zone in lc","Use of uninitialized value $zone in lc"] | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-MISSING-TARGET-S01 | ZN-ALIAS-MISSING-TARGET | define_alias | scalar | ["missing-target-zone"] | scalar 1 | warnings ["Use of uninitialized value $zone in lc","Use of uninitialized value $zone in lc"] | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-MISSING-TARGET-S02 | ZN-ALIAS-MISSING-TARGET | zone | scalar | ["missing-target-zone"] | completed with undefined scalar | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-EMPTY-TARGET-S01 | ZN-ALIAS-EMPTY-TARGET | define_alias | scalar | ["empty-target-zone",""] | scalar 1 | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-EMPTY-TARGET-S02 | ZN-ALIAS-EMPTY-TARGET | zone | scalar | ["empty-target-zone"] | completed with undefined scalar | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-EXTRA-ARGUMENT-S01 | ZN-ALIAS-EXTRA-ARGUMENT | define_alias | scalar | ["extra-zone","America/Chicago","ignored"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ALIAS-EXTRA-ARGUMENT-S02 | ZN-ALIAS-EXTRA-ARGUMENT | zone | scalar | ["extra-zone"] | scalar "America/Chicago" | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ABBREV-ORDER-CASE-S01 | ZN-ABBREV-ORDER-CASE | define_abbrev | list | ["eDt","america/toronto","AMERICA/NEW_YORK"] | list [] | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ABBREV-ORDER-CASE-S02 | ZN-ABBREV-ORDER-CASE | zone | list | ["EDT"] | list ["America/Toronto","America/New_York"] | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ABBREV-ORDER-CASE-S03 | ZN-ABBREV-ORDER-CASE | zone | scalar | ["edt"] | scalar "America/Toronto" | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ABBREV-DUPLICATE-S01 | ZN-ABBREV-DUPLICATE | define_abbrev | list | ["EDT","America/New_York","America/New_York","America/Toronto"] | list [] | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ABBREV-DUPLICATE-S02 | ZN-ABBREV-DUPLICATE | zone | list | ["EDT"] | list ["America/New_York","America/Toronto"] | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ABBREV-ALIAS-ZONE-S01 | ZN-ABBREV-ALIAS-ZONE | define_abbrev | list | ["EDT","US/Eastern"] | list [] | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ABBREV-ALIAS-ZONE-S02 | ZN-ABBREV-ALIAS-ZONE | zone | list | ["EDT"] | list ["America/New_York"] | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ABBREV-EMPTY-PREFERENCE-S01 | ZN-ABBREV-EMPTY-PREFERENCE | define_abbrev | list | ["EDT"] | list [] | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ABBREV-EMPTY-PREFERENCE-S02 | ZN-ABBREV-EMPTY-PREFERENCE | zone | list | ["EDT"] | list [] | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ABBREV-EMPTY-PREFERENCE-S03 | ZN-ABBREV-EMPTY-PREFERENCE | zone | scalar | ["EDT"] | scalar "" | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ABBREV-RESET-ONE-S01 | ZN-ABBREV-RESET-ONE | define_abbrev | list | ["EDT","America/Toronto"] | list [] | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ABBREV-RESET-ONE-S02 | ZN-ABBREV-RESET-ONE | zone | scalar | ["EDT"] | scalar "America/Toronto" | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ABBREV-RESET-ONE-S03 | ZN-ABBREV-RESET-ONE | define_abbrev | list | ["edt","RESET"] | list [0] | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ABBREV-RESET-ONE-S04 | ZN-ABBREV-RESET-ONE | zone | scalar | ["EDT"] | scalar "America/New_York" | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ABBREV-RESET-ALL-S01 | ZN-ABBREV-RESET-ALL | define_abbrev | list | ["EDT","America/Toronto"] | list [] | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ABBREV-RESET-ALL-S02 | ZN-ABBREV-RESET-ALL | zone | scalar | ["EDT"] | scalar "America/Toronto" | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ABBREV-RESET-ALL-S03 | ZN-ABBREV-RESET-ALL | define_abbrev | list | ["RESET"] | list [0] | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ABBREV-RESET-ALL-S04 | ZN-ABBREV-RESET-ALL | zone | scalar | ["EDT"] | scalar "America/New_York" | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ABBREV-UNKNOWN-S01 | ZN-ABBREV-UNKNOWN | define_abbrev | list | ["ZZQ","America/New_York"] | list [1] | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ABBREV-UNKNOWN-ZONE-S01 | ZN-ABBREV-UNKNOWN-ZONE | define_abbrev | list | ["EDT","No/Such_Zone"] | list [2,"No/Such_Zone"] | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ABBREV-NONMEMBER-S01 | ZN-ABBREV-NONMEMBER | define_abbrev | list | ["EDT","Asia/Tokyo"] | list [3,"Asia/Tokyo"] | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ABBREV-OMITTED-S01 | ZN-ABBREV-OMITTED | define_abbrev | list | [] | list [1] | warnings ["Use of uninitialized value $abbrev in lc"] | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ABBREV-EMPTY-S01 | ZN-ABBREV-EMPTY | define_abbrev | list | [""] | list [1] | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ABBREV-UNDEFINED-ZONE-S01 | ZN-ABBREV-UNDEFINED-ZONE | define_abbrev | list | ["EDT",null] | list [2,null] | warnings ["Use of uninitialized value $zone[0] in lc","Use of uninitialized value $zone in lc"] | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-ABBREV-EMPTY-ZONE-S01 | ZN-ABBREV-EMPTY-ZONE | define_abbrev | list | ["EDT",""] | list [2,""] | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-COLLISION-ALIAS-ABBREV-S01 | ZN-COLLISION-ALIAS-ABBREV | define_alias | scalar | ["EDT","Europe/London"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-COLLISION-ALIAS-ABBREV-S02 | ZN-COLLISION-ALIAS-ABBREV | zone | list | ["EDT"] | list ["Europe/London"] | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-COLLISION-ALIAS-ABBREV-S03 | ZN-COLLISION-ALIAS-ABBREV | define_abbrev | list | ["EDT","America/New_York"] | list [] | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-COLLISION-ALIAS-ABBREV-S04 | ZN-COLLISION-ALIAS-ABBREV | zone | list | ["EDT"] | list ["Europe/London"] | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-COLLISION-ALIAS-ABBREV-S05 | ZN-COLLISION-ALIAS-ABBREV | define_alias | scalar | ["EDT","reset"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-COLLISION-ALIAS-ABBREV-S06 | ZN-COLLISION-ALIAS-ABBREV | zone | list | ["EDT"] | list ["America/New_York"] | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-BIND-ALIAS-LIST-SUCCESS-S01 | ZN-BIND-ALIAS-LIST-SUCCESS | define_alias | list | ["list-alias","America/Chicago"] | list [0] | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-BIND-ALIAS-LIST-FAILURE-S01 | ZN-BIND-ALIAS-LIST-FAILURE | define_alias | list | ["list-alias","No/Such_Zone"] | list [1] | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-BIND-ABBREV-SCALAR-SUCCESS-S01 | ZN-BIND-ABBREV-SCALAR-SUCCESS | define_abbrev | scalar | ["EDT","America/New_York"] | completed with undefined scalar | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-BIND-ABBREV-SCALAR-RESET-S01 | ZN-BIND-ABBREV-SCALAR-RESET | define_abbrev | scalar | ["RESET"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-BIND-ABBREV-SCALAR-UNKNOWN-S01 | ZN-BIND-ABBREV-SCALAR-UNKNOWN | define_abbrev | scalar | ["ZZQ","America/New_York"] | scalar 1 | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-BIND-ABBREV-SCALAR-BAD-ZONE-S01 | ZN-BIND-ABBREV-SCALAR-BAD-ZONE | define_abbrev | scalar | ["EDT","No/Such_Zone"] | scalar "No/Such_Zone" | none | completed with undefined scalar | scalar "" | scalar "" |
      | ZN-BIND-ABBREV-SCALAR-NONMEMBER-S01 | ZN-BIND-ABBREV-SCALAR-NONMEMBER | define_abbrev | scalar | ["EDT","Asia/Tokyo"] | scalar "Asia/Tokyo" | none | completed with undefined scalar | scalar "" | scalar "" |
