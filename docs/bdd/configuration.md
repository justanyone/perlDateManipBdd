# configuration

272 portable and 9 Perl scenarios, all pass.

## Methods exercised
`Obj::new`, `new_config`, `config`, `get_config`, `err`, `version` (with and without flag), `base`, `tz`, `Delta::config`, DM6 `Date_Init`, DM5 `Date_Init` (scalar and list context), `EraseHolidays`.

Every setting name in the names list has accepted and rejected cases in settings.feature; the older backend's own settings are in legacy-settings.feature.

## CHANGES
- Diagnostic column reduced to a class ("invalid-setting diagnostic", "missing-file diagnostic", "invalid-zone diagnostic"); the exact warning texts moved to perl_features/configuration/native.feature. The step checks that the class is among the diagnostics, because some settings also report "deprecated-setting".
- object-lifecycle: the error text "[parse] Invalid date string" is "present" in the portable feature; the exact text is a Perl scenario.
- Added settings.feature, receivers.feature, legacy-settings.feature.

## Observed surprises
- `DateFormat` accepts any text; only exactly `US` means month first (`us` is day first).
- An invalid `Printable` value is accepted silently and behaves as 0.
- A bad `WorkWeekEnd` is reported under the name WorkWeekBeg.
- `WorkDay24Hr` set back to 0 does not restore the work day limits.
- `RecurRange` is checked without case but matched with case: `WEEK` is accepted and supplies no limits.
- `RecurRange=all` with a daily rule and no dates did not return within 20 s. No scenario runs it.
- An unknown zone in `ForceDate`/`SetDate` also prints uninitialised-value warnings (TZ.pm 183-185).
- `get_config` of an unknown name gives an empty string without a diagnostic.
- DM5: an impossible week or day number (`2040-W54-1`, `2040-W22-9`) parses as the current day.
- DM5: a holiday written as an ISO date (`2040-01-02 = Name`) in a personal file is not found; `January 2 2040 = Name` is.

## Not covered
MaxRecurAttempts is only shown to be stored; no observable effect on results was found. `SetDate` uses the running clock, so only the zone is asserted.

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
