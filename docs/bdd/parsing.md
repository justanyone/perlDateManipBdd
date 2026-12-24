# parsing

Features: `bdd/features/parsing/` (`date-text`, `date-text-compatibility`,
`languages`, `edges`). Run: `bdd/remote.sh HOST SLOT test_parsing.py`.

## Public API map

| Public call | Scenarios |
| --- | --- |
| `Date::Manip::Date::parse` (all options: noiso8601, nocommon, noother, nospecial, nodelta, nodow, noholidays) | all files; profile `current-value` |
| `Date::Manip::DM6::ParseDateString` | profile `current-text` |
| `Date::Manip::DM5::ParseDateString` | profile `legacy-text` |
| `value`, `err`, `config` (Language, Encoding, DateFormat, DefaultTime, Format_MMMYYYY, YYtoYYYY, ConfigFile holidays) | `edges`, `date-text`, `languages` |

All 16 languages are parsed by the current profiles (UTF-8 and ASCII spellings;
Russian only as Cyrillic UTF-8).

## CHANGES against the drafts

- `@draft` tags removed. No expected value changed: the 283 draft rows passed as written.
- Error texts are stated as neutral codes (`<stage>/<reason>`, mapping in
  `adapters/perl/ops/parsing.pl`).

## Observed behavior worth a decision (frozen, tagged observed-compatibility)

- `"0"` is rejected as empty text (the library tests truthiness, not length).
- `"1"` is read as an offset of one second; `"29"` as the year 2900
  (legacy: 2029); `"204002"` as time 20:40:02 (legacy: February 2040);
  `"02292040"` and, with `noiso8601`, `"20400229"` become unrelated date-times.
- Legacy accepts `24:00:01`, `13 PM`, `2040-W54-1`, `2039-366`, `2039-000`.
- Legacy raises instead of returning empty text for `9999-12-31 24:00:00` and
  `in 100000 years` (observed; no scenario asserts these two).
- Legacy cannot be configured for Catalan, Finnish or Norwegian (raises), and
  rejects several native words of Italian, Polish, Russian, Spanish, Swedish and
  Turkish; it reads Polish `jutro` (tomorrow) as 2040-03-06.
- Zone-qualified text is returned converted to local time by the text profiles.
- `now EST` keeps 10:20:30 while `today EST` gives 05:00:00.
- An unaccepted `DefaultTime` value (e.g. `current`; the accepted one is `curr`)
  only warns and leaves midnight; the adapter now refuses such settings.

## Not covered

Encodings other than ASCII and UTF-8; `Printable` output form; SetDate/ForceDate
variations; DM5-only grammar; full cross product of languages with relative and special phrases.

## Coverage (Devel::Cover 1.52, trillian, 2026-12-24)

One run of all seven parsing families together (1231 scenarios, before the last
composed-text and gate rows were added). Library figures are shared with other
families' code in the same files.

| Module / region | statement | branch |
| --- | --- | --- |
| Date.pm, parsing subs and `complete` (lines 88-2605, 3990-4028) | 93.0% (1168/1256) | 81.7% (531/650, incl. condition-split rows) |
| DM6.pm, Date_Init and Parse* (86-151) | 97.6% | 83.3% |
| DM5.pm, ParseDate (1346-1392) | 92.3% | 72.2% |
| Whole Date.pm / Obj.pm / DM6.pm / DM5.pm | 60.2 / 50.9 / 11.7 / 47.3% | 53.5 / 47.0 / 6.7 / 30.1% |

The 99% / 95% target is not met for the parsing region. Harness notes: the shared
`support/adapter.py` passes `-merge 0`, which makes every adapter process wipe
the database, so these figures used a `BDD_ADAPTER` wrapper with one database
per process, merged with `cover -write`. Branch counts are only recorded when
`condition` coverage is also enabled.

Uncovered and believed unreachable: the `G/W/L/U specified multiple times`
errors in `_format_regexp` (the year/month duplicate check fires first).
Uncovered and open: weekday conflict returned by `_parse_date`, the delta retry
on the original string, zone-qualified `now`/`epoch` special forms, zone-name
fallbacks in `_parse_check`, single-digit week years, next/previous special
forms in `_parse_date_other`, and parse rules of individual languages.
