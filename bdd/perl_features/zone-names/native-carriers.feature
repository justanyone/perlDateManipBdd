@perl-binding @excluded-from-portable-handoff @zone-names
Feature: Native zone-name customization carriers and diagnostics
  Each case keeps every Perl calling context, native return, warning and error read.

  Scenario: ZN-ALIAS-ADD-CASE
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_alias | scalar | ["Desk-Central","america/chicago"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | scalar | ["DESK-CENTRAL"] | scalar "America/Chicago" | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | list | ["desk-central"] | list ["America/Chicago"] | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-ALIAS-REPLACE
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_alias | scalar | ["project-zone","America/Chicago"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | scalar | ["project-zone"] | scalar "America/Chicago" | none | completed with undefined scalar | scalar "" | scalar "" |
      | define_alias | scalar | ["PROJECT-ZONE","Europe/London"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | scalar | ["project-zone"] | scalar "Europe/London" | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-ALIAS-FAILED-REPLACE
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_alias | scalar | ["retained-zone","America/Chicago"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | define_alias | scalar | ["retained-zone","No/Such_Zone"] | scalar 1 | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | scalar | ["retained-zone"] | scalar "America/Chicago" | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-ALIAS-TARGET-ALIAS
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | zone | scalar | ["US/Eastern"] | scalar "America/New_York" | none | completed with undefined scalar | scalar "" | scalar "" |
      | define_alias | scalar | ["east-office","US/Eastern"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | scalar | ["east-office"] | scalar "America/New_York" | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-ALIAS-CHAIN-SNAPSHOT
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_alias | scalar | ["chain-a","America/Chicago"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | define_alias | scalar | ["chain-b","chain-a"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | define_alias | scalar | ["chain-a","Europe/London"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | scalar | ["chain-a"] | scalar "Europe/London" | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | scalar | ["chain-b"] | scalar "America/Chicago" | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-ALIAS-OVERRIDE-BUILTIN
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | zone | scalar | ["US/Eastern"] | scalar "America/New_York" | none | completed with undefined scalar | scalar "" | scalar "" |
      | define_alias | scalar | ["US/Eastern","Europe/London"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | scalar | ["us/eastern"] | scalar "Europe/London" | none | completed with undefined scalar | scalar "" | scalar "" |
      | define_alias | scalar | ["US/EASTERN","RESET"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | scalar | ["US/Eastern"] | scalar "America/New_York" | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-ALIAS-RESET-ALL
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_alias | scalar | ["reset-alpha","America/Chicago"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | define_alias | scalar | ["reset-beta","Europe/London"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | define_alias | scalar | ["RESET","ignored"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | scalar | ["reset-alpha"] | completed with undefined scalar | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | scalar | ["reset-beta"] | completed with undefined scalar | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-ALIAS-EMPTY
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_alias | scalar | ["","America/Chicago"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | scalar | [""] | scalar "America/Chicago" | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-ALIAS-OMITTED
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_alias | scalar | [] | scalar 1 | warnings ["Use of uninitialized value $alias in lc","Use of uninitialized value $zone in lc","Use of uninitialized value $zone in lc"] | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-ALIAS-MISSING-TARGET
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_alias | scalar | ["missing-target-zone"] | scalar 1 | warnings ["Use of uninitialized value $zone in lc","Use of uninitialized value $zone in lc"] | completed with undefined scalar | scalar "" | scalar "" |
      | zone | scalar | ["missing-target-zone"] | completed with undefined scalar | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-ALIAS-EMPTY-TARGET
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_alias | scalar | ["empty-target-zone",""] | scalar 1 | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | scalar | ["empty-target-zone"] | completed with undefined scalar | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-ALIAS-EXTRA-ARGUMENT
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_alias | scalar | ["extra-zone","America/Chicago","ignored"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | scalar | ["extra-zone"] | scalar "America/Chicago" | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-ABBREV-ORDER-CASE
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_abbrev | list | ["eDt","america/toronto","AMERICA/NEW_YORK"] | list [] | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | list | ["EDT"] | list ["America/Toronto","America/New_York"] | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | scalar | ["edt"] | scalar "America/Toronto" | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-ABBREV-DUPLICATE
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_abbrev | list | ["EDT","America/New_York","America/New_York","America/Toronto"] | list [] | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | list | ["EDT"] | list ["America/New_York","America/Toronto"] | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-ABBREV-ALIAS-ZONE
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_abbrev | list | ["EDT","US/Eastern"] | list [] | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | list | ["EDT"] | list ["America/New_York"] | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-ABBREV-EMPTY-PREFERENCE
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_abbrev | list | ["EDT"] | list [] | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | list | ["EDT"] | list [] | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | scalar | ["EDT"] | scalar "" | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-ABBREV-RESET-ONE
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_abbrev | list | ["EDT","America/Toronto"] | list [] | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | scalar | ["EDT"] | scalar "America/Toronto" | none | completed with undefined scalar | scalar "" | scalar "" |
      | define_abbrev | list | ["edt","RESET"] | list [0] | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | scalar | ["EDT"] | scalar "America/New_York" | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-ABBREV-RESET-ALL
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_abbrev | list | ["EDT","America/Toronto"] | list [] | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | scalar | ["EDT"] | scalar "America/Toronto" | none | completed with undefined scalar | scalar "" | scalar "" |
      | define_abbrev | list | ["RESET"] | list [0] | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | scalar | ["EDT"] | scalar "America/New_York" | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-ABBREV-UNKNOWN
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_abbrev | list | ["ZZQ","America/New_York"] | list [1] | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-ABBREV-UNKNOWN-ZONE
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_abbrev | list | ["EDT","No/Such_Zone"] | list [2,"No/Such_Zone"] | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-ABBREV-NONMEMBER
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_abbrev | list | ["EDT","Asia/Tokyo"] | list [3,"Asia/Tokyo"] | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-ABBREV-OMITTED
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_abbrev | list | [] | list [1] | warnings ["Use of uninitialized value $abbrev in lc"] | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-ABBREV-EMPTY
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_abbrev | list | [""] | list [1] | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-ABBREV-UNDEFINED-ZONE
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_abbrev | list | ["EDT",null] | list [2,null] | warnings ["Use of uninitialized value $zone[0] in lc","Use of uninitialized value $zone in lc"] | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-ABBREV-EMPTY-ZONE
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_abbrev | list | ["EDT",""] | list [2,""] | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-COLLISION-ALIAS-ABBREV
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_alias | scalar | ["EDT","Europe/London"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | list | ["EDT"] | list ["Europe/London"] | none | completed with undefined scalar | scalar "" | scalar "" |
      | define_abbrev | list | ["EDT","America/New_York"] | list [] | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | list | ["EDT"] | list ["Europe/London"] | none | completed with undefined scalar | scalar "" | scalar "" |
      | define_alias | scalar | ["EDT","reset"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
      | zone | list | ["EDT"] | list ["America/New_York"] | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-BIND-ALIAS-LIST-SUCCESS
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_alias | list | ["list-alias","America/Chicago"] | list [0] | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-BIND-ALIAS-LIST-FAILURE
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_alias | list | ["list-alias","No/Such_Zone"] | list [1] | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-BIND-ABBREV-SCALAR-SUCCESS
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_abbrev | scalar | ["EDT","America/New_York"] | completed with undefined scalar | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-BIND-ABBREV-SCALAR-RESET
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_abbrev | scalar | ["RESET"] | scalar 0 | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-BIND-ABBREV-SCALAR-UNKNOWN
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_abbrev | scalar | ["ZZQ","America/New_York"] | scalar 1 | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-BIND-ABBREV-SCALAR-BAD-ZONE
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_abbrev | scalar | ["EDT","No/Such_Zone"] | scalar "No/Such_Zone" | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads

  Scenario: ZN-BIND-ABBREV-SCALAR-NONMEMBER
    When Perl makes these native zone calls in order:
      | operation | context | arguments | native outcome | diagnostics | error clear | error before | error after |
      | define_abbrev | scalar | ["EDT","Asia/Tokyo"] | scalar "Asia/Tokyo" | none | completed with undefined scalar | scalar "" | scalar "" |
    Then every native call has the listed outcome, diagnostics and error reads
