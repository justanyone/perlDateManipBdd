@object-lifecycle @perl-binding @excluded-from-portable-handoff
Feature: Public method availability and native construction warnings

  Scenario Outline: OBJ-018 Methods offered by a <kind> value
    Given I construct a <kind> "v" from "<text>"
    Then the methods offered by "v" are:
      | new | new_config | new_date | new_delta | new_recur | value   | set   | err | config | get_config | clone | clear | reset |
      | yes | yes        | yes      | yes       | yes       | <value> | <set> | yes | yes    | yes        | no    | no    | no    |

    Examples:
      | kind | text | value | set |
      | date | 2040-02-29 16:05:09 | yes | yes |
      | duration | 0:0:0:1:2:3:4 | yes | yes |
      | recurrence | 0:0:1:0:0:0:0 | no | no |

  Scenario: OBJ-023 A read of an unknown configuration name warns
    Given I construct an unset date "d"
    Then reading configuration names ["no-such-key"] from "d" gives [""]
    And that read warns "ERROR: [config] invalid config variable: no-such-key"

  Scenario: OBJ-025 A service given an extra constructor argument warns
    When I construct a new service with an extra argument
    Then that read warns "WARNING: [new] invalid arguments: junk"
