# week-rules-edges

232 portable and 236 Perl scenarios, all pass.

## Methods exercised
`Base::week_of_year`, `Base::config`/`get_config`/`err`, `Date::week_of_year`, DM6 and DM5 `Date_WeekOfYear` and `Date_Init`.

## CHANGES
No value changed. The `, <STDIN> line 1` warning suffix is not compared; the library path is written `<lib>/`; standard output is now captured and asserted.

## Observed surprises
None beyond those recorded in the feature files.

## Not covered
Nothing known beyond the coverage gaps below.

## Coverage
Measured on trillian on 2026-12-24 with the eight families of this group run
together (week-counts, week-count-edges, week-rules, week-rules-edges,
week-year-starts, configuration, config-files, languages): 1412 passed, one
merged Devel::Cover database (adapter given by `BDD_ADAPTER`). Figures are not
separable per family.

Routines of this group only (week, configuration and language routines of
Base, Obj, TZ_Base, TZ, DM5, DM6, Date, Delta; the two weekday routines are
left out): statements 1757/1794 = 97.9%, branches 636/726 = 87.6%.
**The target of 99% statements and 95% branches is not met.**

| file (group routines) | statements | branches |
|---|---|---|
| Base.pm | 332/333 | 160/166 |
| Obj.pm | 146/151 | 68/68 |
| TZ_Base.pm | 162/178 | 91/110 |
| TZ.pm (`_config_var_*`) | 96/101 | 48/54 |
| DM5.pm | 986/996 | 257/316 |
| DM6.pm | 16/16 | 6/6 |
| Date.pm (`week_of_year`) | 15/15 | 6/6 |

All 16 language modules and Lang/index.pm: 100% of statements.

Not reached: `DEBUG` trace branches of DM5 routines that the tracing scenario
does not enter; DM5 list and string builders for options no caller passes;
`TZ_Base::_now` operations no public call asks for; `_fix_year` on a calendar
service without zones; the file-open failure after a successful readability
test; `Obj::_init_args`; SetDate conversion errors; the DM5 week-number routine
with the January-first flag or an explicit week flag.
