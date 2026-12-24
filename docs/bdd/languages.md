# languages

193 portable and 4 Perl scenarios, all pass. Covers all 16 languages.

## Methods exercised
`Obj::config("Language")`, `Date::parse`, `parse_date`, `parse_time`, `printf`, `Delta::parse`, `Recur::parse`/`dates`, DM5 `Date_Init(Language=...)`, `ParseDate`, `UnixDate`.

## CHANGES
- current-profile.feature (was the DM6 draft): error column "empty text" is "accepted", "[parse] Invalid date string" is "rejected", step "their parse outcome is"; exact text is the Perl scenario LANG-BIND-ASCII-ERROR.
- The DM5 comparison draft is legacy-profile.feature.
- Added phrases.feature: our own phrases per language for dates, times of day, durations, repeating events and formatted names. "rejected" records a phrase that is not understood.

## Observed surprises
- Danish, French and Norwegian "last Monday" (`sidste mandag`, `lundi dernier`, `siste mandag`) give 2040-12-24, the last Monday of the year, not the previous Monday.
- Russian "in 3 days" forms ending in `дня` give 15:00:00: the word is also read as 3 pm.
- "every Tuesday" and "every other month" style frequencies are rejected in every language tried.
- Turkish rejects several of the tried phrases (`3 gün sonra`, `geçen pazartesi`).

## Not covered
A rejected phrase may be a phrasing the library does not offer; no claim is made that it is a fault.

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
