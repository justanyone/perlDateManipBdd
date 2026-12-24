# Unreached code in Base.pm, TZ_Base.pm and TZ.pm (Date::Manip 7.00)

Coverage is the union, line by line, of the merged run of 19,247 cases and the
`base-gap2` scenarios.

| Module | Statements before | after | Branches before | after |
|---|---|---|---|---|
| Base | 1067/1094 (97.5%) | 1072/1094 (98.0%) | 556/592 (93.9%) | 561/592 (94.8%) |
| TZ_Base | 161/174 (92.5%) | 164/174 (94.3%) | 97/110 (88.2%) | 101/110 (91.8%) |
| TZ | 885/901 (98.2%) | 898/901 (99.7%) | 523/548 (95.4%) | 539/548 (98.4%) |

Without the items below, each figure is 100%. Numbers are source lines; T and F
are the branch outcome that is not recorded.

"Ran" means that a run showed the behaviour. "Source" means reasoned from the
source only.

## Exercised, but the coverage tool does not record it

- Base 1689 T: a non-numeric field gives no joined duration. Ran.
- Base 2304 T: hours above 23 in an offset string give no result. Ran.
- TZ 720 T: a data search with a missing local time file finds no zone. Ran.

## Base.pm

- 908-915, 910 TF: `_calc_date_time_strings` is called only by the data
  generator TZdata.pm, which is outside the public library. Source.
- 922 T, 946 F, 949: every caller of `_calc_date_ymwd` passes a date without a
  time. Source.
- 54, 81, 280, 315, 370 T: the initializers run without the force flag only
  once, when the object is built. Source.
- 1049 F, 1051 T, 1052: the `conf` section always exists, and the only caller
  creates a section only when it is missing. Source.
- 1098 T, 1120 T: the functions that are tested there always return 0. Source.
- 1410 T: compares the settings hash itself with a language name, so it is never
  true (suspected bug). Source.
- 1514 F, 1528, 1548 T, 1549-1550, 1580 F, 1605: all 16 language files define
  every element that is looked up; only altered language data reaches these.
  Source (the files were searched).
- 1621-1624: `_method` has no caller. Source.
- 1643 T: every caller of `_mod_add` passes a non-zero constant. Source.
- 1766 T: the pattern allows only up to three integers, which the field check
  accepts. Source.
- 2023 T, 2024: the delta object always passes a type. Source.
- 2033 T: an error is returned only for a type given as an option, and this call
  gives none. Source.
- 2121 T, 2123 T, 2125-2126: every caller passes a sign of 0 or -1. Source.
- 2339 T, 2344-2346: the offset string pattern gives minutes no sign. Source.
- 2607 T, 2608: no zone file has a last rule of the `dom` kind. Source (the
  files were searched). 2607 F: the only kinds are `ge`, `le` and `last`.
- 2678 F: the text is re-encoded as UTF-8 just before the check. Source.

## TZ_Base.pm

- 181 F, 184-185: every name that is read with `_config` is a default setting.
  Source.
- 194 F, 202 F, 205-206: `_fix_year` is called only on zone objects. Source.
- 281 T, 282: every caller of `_now` for `now` or `time` passes the update flag.
  Source.
- 295 (`offset`, `abb` T; `mn` F; `s` TF), 309, 312, 336, 339-340: no caller
  asks for `offset`, `abb` or `s`, or passes another name. Source.

## TZ.pm

- 180 T: every caller of `_module` checks first that the zone is not loaded.
  Source.
- 916 F, 917: the date starts as an empty list reference, which is true, so a
  date written as text is always refused (suspected bug). Ran.
- 1383 F, 1394-1395: three periods would have to contain one wall clock time.
  Source.
- 1616 F, 1631 F: zone names are lower case here and are compared with
  `Etc/GMT`, so the two are never equal. Ran the conversions; reason from source.
- 1761 F: only the four names tested are sent to this function. Source.
- 1886 T: every operation that reaches this point has set the date. Source.
- 1912 F: there are only four operations, and all are tested. Source.
