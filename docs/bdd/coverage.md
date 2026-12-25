# Combined coverage (2026-12-25)

19,375 test cases, one run of the whole suite under Devel::Cover. Generated
data modules (TZ, Offset, Lang) are not listed.

| Module | Statement % | Branch % | Condition % |
|---|---|---|---|
| Base | 97.8 | 94.7 | 89.7 |
| DM5 (legacy) | 98.0 | 91.3 | 74.3 |
| DM6 | 98.7 | 96.8 | 90.4 |
| Date | 98.7 | 96.1 | 89.0 |
| Delta | 99.4 | 98.1 | 85.9 |
| Obj | 98.8 | 98.5 | 94.4 |
| Recur | 98.7 | 94.2 | 81.3 |
| TZ | 99.6 | 98.3 | 90.9 |
| TZ_Base | 94.2 | 91.8 | 100.0 |
| Total (all loaded Date::Manip files) | 98.8 | 94.3 | 83.1 |

Target (owner, 12-24): 98 % or more for all functionality. Raw branch coverage
stays under that in some modules. What is uncovered is listed, with reasons, in
`coverage-unreached-{base,date,dm}.md`; most reasons come from reading the
source, not from a run. The owner accepted this as sufficient on 2026-12-25.
