@completeness @edges @observed-compatibility
Feature: Completeness after other input forms and parsing routes

  Background:
    Given a fresh English ASCII context with local zone "Etc/UTC"
    And the fixed clock is "2040-02-28 10:20:30 Etc/UTC"
    And numeric dates use month/day/year order and omitted clocks use midnight
    And I use these ordered completeness requests:
      | request | meaning |
      | all | omit the selector and query the complete value |
      | month | query month using selector m |
      | day | query day using selector d |
      | hour | query hour using selector h |
      | minute | query minute using selector mn |
      | second | query second using selector s |

  Scenario Outline: Completeness after <setup> of <input>
    Given a newly constructed empty date value
    When I perform <setup> using input <input>
    Then the setup status is <status> where null means no parse was requested
    When I perform every completeness request in the stated order
    Then the ordered query results are <results>

    Examples:
      | setup | input | status | results |
      | full parsing | "2040-02-29 16" | 0 | [0,1,1,1,0,0] |
      | full parsing | "2040-02-29 4pm" | 0 | [0,1,1,1,0,0] |
      | full parsing | "2040-060" | 0 | [0,1,1,0,0,0] |
      | full parsing | "2040-W09-3" | 0 | [0,1,1,0,0,0] |
      | full parsing | "--02" | 0 | [0,1,0,0,0,0] |
      | full parsing | "---29" | 0 | [0,1,1,0,0,0] |
      | full parsing | "16:05" | 0 | [0,1,1,1,1,0] |
      | full parsing | "noon" | 0 | [1,1,1,1,1,1] |
      | full parsing | "02/29" | 0 | [1,1,1,1,1,1] |
      | full parsing | "Feb 2040" | 0 | [1,1,1,1,1,1] |
      | full parsing | "Wednesday" | 0 | [1,1,1,1,1,1] |
      | full parsing | "now" | 0 | [1,1,1,1,1,1] |
      | full parsing | "epoch 0" | 0 | [1,1,1,1,1,1] |
      | full parsing | "in 2 hours" | 0 | [1,1,1,1,1,1] |
      | full parsing | "last day of February 2040" | 0 | [1,1,1,1,1,1] |
      | full parsing | "-02-29" | 1 | [null,null,null,null,null,null] |
      | date-only parsing | "2040-02-29" | 0 | [1,1,1,1,1,1] |
      | date-only parsing | "2040-02" | 0 | [0,1,0,1,1,1] |
      | date-only parsing | "2040" | 0 | [0,0,0,1,1,1] |
      | time-only parsing | "16:05:09" | 0 | [1,1,1,1,1,1] |
      | time-only parsing | "16:05" | 0 | [0,1,1,1,1,0] |
      | time-only parsing | "16" | 0 | [0,1,1,1,0,0] |
      | pattern parsing | ["%Y-%m-%d", "2040-02-29"] | 0 | [1,1,1,1,1,1] |
      | pattern parsing | ["%H:%M", "16:05"] | 0 | [0,1,1,1,1,0] |
      | pattern parsing | ["%Y", "2040"] | 0 | [1,1,1,1,1,1] |
