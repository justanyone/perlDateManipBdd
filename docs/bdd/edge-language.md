# edge-language

Text in all sixteen languages as a native speaker would write it, and character encodings.

Features: `bdd/features/edge-language/` (3066 rows and 12 single scenarios, all portable;
one file per language, `encodings.feature`, `switching.feature`).
Steps `bdd/steps/edge_language.py` (shared sentences in `bdd/steps/edge_text_common.py`),
adapter `adapters/perl/ops/edge-language.pl` (shared code in `edge-text-lib.pl`).
Each scenario is one session with a fixed clock. A session runs in a child process that is
stopped at its time limit: 60 s, or 10 s where the scenario says so.

Run: `BDD_JOBS=8 bdd/remote.sh HOST SLOT test_edge_language.py -q`.

Case ids are `<group>-<number>`; a group is one or more outlines of the named file. Tags:
`@suspected-bug` (the result disagrees with an independent expectation, given in the
`note` column), `@hang` (no answer in the time limit), `@observed-compatibility` (a choice
of the library that a plain reading would not predict).
`@wording-not-understood` marks usual wording that the library refuses; the refusal is
kept as the expected result.

The wording was written from general knowledge of each language and not taken from the
tables of the library. No native speaker has checked it.

## Public API map

`Date::parse`, `parse_time`, `printf`; `Delta::parse`; `Recur::parse`; settings `Language`,
`Encoding`.

## Partitions

Group ids are `EL-<language>-<part>`; each part exists for all sixteen languages.

| Partition | Covered by |
| --- | --- |
| Twelve month names, full and short, at month ends; accents left out; accents as separate marks; upper and lower case; first, second and third day | DATE |
| Seven weekday names with a date, full and short; contradiction; numbered and last weekday | DAY |
| today, tomorrow, yesterday and two days away; now; in/ago with units; next and last weekday, week, month, year; case; English words refused | REL |
| Noon, midnight, at + time, half-day words, national hour marks, 24:00 | TIME |
| Date with time in both orders, weekday, zone, relative day with time, numeric date | JOIN |
| Each unit, singular and plural, spelled numbers, joined units, working days, sign | DUR |
| Every day, every third day, last day of every month | REP |
| Month, weekday, short names, ordinal and half-day text written | OUT |
| Named encoding × language that uses it | EL-ENC-NAMED |
| No encoding named: UTF-8 and the national ones | EL-ENC-AUTO |
| UTF-16 with and without mark, UTF-32, EBCDIC, Shift JIS, wrong encoding named, cut and overlong sequences, byte order mark, no-break space | EL-ENC-ODD |
| Output encoding × language | EL-ENC-OUT |
| Language change, refused language, encoding before and after a language change, recovery after broken bytes | `switching.feature` |
| Language × numeric order | JOIN; edge-config EC-MIX |

Not covered here:

- The full product of language × every form of English. Each language has about 175 rows.
- Regional forms (Brazil against Portugal, Austria, Flanders, Nynorsk) apart from a few words.
- Pattern reading in each language.
- Holiday names with accents.

## Suspected bugs

| Cases | Example | Result | Why it looks wrong |
| --- | --- | --- | --- |
| EL-CA-REL-001, 002, 003 | `avui` | 2041-10-17 09:00:00 | today keeps the present time of day, unlike in every other language |
| EL-CA-TIME-011; EL-DA-TIME-014; EL-EN-TIME-012; EL-FI-TIME-014; EL-IT-TIME-014; EL-NO-TIME-013, 014; EL-PL-TIME-016; EL-RO-TIME-016; EL-RU-TIME-011; EL-ES-TIME-010; EL-SV-TIME-016; EL-TR-TIME-010, 011 | `17.06 ¦ 2041-10-17 01:02:03` | 2041-10-17 17:03:36 | the period is read as a decimal mark, so 6 minutes become 3 minutes 36 seconds |
| EL-DA-DATE-029, 030, 031; EL-DA-JOIN-003; EL-FI-DATE-012, 016, 034, 035, 036; EL-FI-DAY-020; EL-FI-JOIN-003; EL-ENC-NAMED-005, 006, 007, 008; EL-ENC-AUTO-003, 004 | `1. oktober 2041` | 2041-10-20 01:00:00 | the day number with its period is read as an hour and the year as a day |
| EL-DA-REL-031; EL-NL-REL-025; EL-FR-REL-026; EL-PL-REL-029; EL-ES-REL-031 | `sidste mandag` | 2041-12-30 00:00:00 | read as the last such weekday of the year |
| EL-DA-JOIN-012; EL-NL-JOIN-012; EL-FI-JOIN-012; EL-SV-JOIN-012 | `17.10.2041` | 2041-10-17 17:10:12 | the usual numeric date is read as a clock time |
| EL-DA-DUR-017; EL-NL-DUR-017; EL-NO-DUR-018; EL-SV-DUR-017 | `5 arbejdsdage` | 0:0:0:0:0:0:5 b | five working days are read as five seconds of working time |
| EL-IT-DATE-007; EL-RO-DATE-007; EL-ES-DATE-007 | `31 mar 2041` | refused | the short month name is taken as the weekday |
| EL-PL-REL-022 | `1 rok temu` | 2041-10-17 08:59:59 | one year ago is read as one second ago |
| EL-ENC-ODD-024 | `English ¦ cp037 ¦ F1 F7 40 D6 83 A3 96 82 85 99 40 F2 F0 F4 …` | refused | the named encoding is accepted but not decoded |
| EL-ENC-OUT-003…057 (30) | `French ¦ iso-8859-1 ¦ 2041-08-15 ¦ %B` | 616FC3BB74 | the output encoding has no effect, UTF-8 is always written |
| EL-PL-OUT-003 | `2041-02-04 ¦ %A %e %B` | poniedziałek  4 luty | February alone is written in the nominative, the other months in the genitive |
| EL-TR-OUT-025, 026, 027, 028, 029, 030 | `2041-10-01 ¦ %E` | bir | a cardinal number word is written instead of an ordinal |

In `switching.feature`: the setting `Encoding` still shows the old name after a language
change, although the new language no longer uses it.

## Usual wording that is not understood (503 rows)

The most serious ones are whole groups of everyday dates: Portuguese "17 de outubro de 2041";
Danish weekday with date and date with time; Finnish and Polish date phrases; Finnish
"eilen" (yesterday); Romanian "mâine" (tomorrow); Russian "3 дня назад" and "через 3 дня";
Turkish "5 gün" and "2 yıl"; Spanish "a las 5:06" and "mediodía"; German "um 5:06 Uhr".
Accents as separate marks are refused in every language that has them.

- Catalan (23): 31 marc{U+0327} 2041; 1r d'octubre de 2041; 2n d'octubre de 2041; 3r d'octubre de 2041; primer dilluns d'octubre de 2041; últim dilluns d'octubre de 2041; abans-d'ahir; en 3 dies; en 2 setmanes; en 5 hores; d'aquí a 6 mesos; dilluns vinent; la setmana vinent; setmana vinent; el mes passat; mes passat; l'any vinent; any vinent; 5:06 del matí; 17h06; 3 mesos; 2 dies i 3 hores; 5 dies laborables
- Danish (42): mandag den 14. oktober 2041; tirsdag den 15. oktober 2041; onsdag den 16. oktober 2041; torsdag den 17. oktober 2041; fredag den 18. oktober 2041; lørdag den 19. oktober 2041; søndag den 20. oktober 2041; første mandag i oktober 2041; i dag; I dag; I DAG; i morgen; I morgen; I MORGEN; i går; I går; I GÅR; i gar; i overmorgen; overmorgen; i forgårs; forgårs; for 3 dage siden; for 5 timer siden; for 1 år siden; sidste måned; middag; kl. 12 middag; ved midnat; 5:06 om morgenen; 5:06 om eftermiddagen; 17. oktober 2041 kl. 5:06; torsdag den 17. oktober 2041 17:06; i morgen kl. 5:06; i morgen middag; i går midnat; 17. oktober 2041 kl. 5:06 EST; 17.10.2041 17:06; 2 dage og 3 timer; hver tredje dag; sidste dag i hver måned
- Dutch (13): 1e oktober 2041; 2e oktober 2041; 3e oktober 2041; aanstaande maandag; 12 uur 's middags; middag; om 5:06 uur; om 23:59:59 uur; 17.06 uur; morgen 12 uur 's middags; 17.10.2041 17:06; 2 dagen en 3 uur; iedere dag
- English (6): day after tomorrow; day before yesterday; a year ago; 5:06 in the morning; 5:06 in the afternoon; 2 days and 3 hours
- Finnish (40): 30 kesa{U+0308}kuuta 2041; 31 heina{U+0308}kuuta 2041; maanantai 14. lokakuuta 2041; tiistai 15. lokakuuta 2041; keskiviikko 16. lokakuuta 2041; torstai 17. lokakuuta 2041; perjantai 18. lokakuuta 2041; lauantai 19. lokakuuta 2041; lokakuun 2041 ensimmäinen maanantai; ensimmäinen maanantai lokakuussa 2041; viimeinen maanantai lokakuussa 2041; eilen; Eilen; EILEN; 3 päivän kuluttua; kolmen päivän päästä; 2 viikon kuluttua; 5 tunnin kuluttua; 6 kuukauden kuluttua; seuraava maanantai; ensi viikolla; viime kuussa; ensi vuonna; klo 5:06; klo 23:59:59; 5:06 ap; 5:06 ip; klo 17.06; 17. lokakuuta 2041 klo 5:06; klo 5:06 17. lokakuuta 2041; torstai 17. lokakuuta 2041 17:06; huomenna klo 5:06; eilen keskiyö; 17. lokakuuta 2041 klo 5:06 EST; 17.10.2041 17:06; 2 päivää ja 3 tuntia; 5 työpäivää; 5 arkipäivää; joka kuukauden viimeinen päivä
- French (24): 28 fe{U+0301}vrier 2041; 31 aou{U+0302}t 2041; 31 de{U+0301}cembre 2041; le mardi 15 octobre 2041; le jeudi 17 octobre 2041; le samedi 19 octobre 2041; premier lundi d'octobre 2041; 1er lundi d'octobre 2041; dernier lundi d'octobre 2041; après-demain; après demain; avant-hier; avant hier; la semaine prochaine; semaine prochaine; le mois dernier; mois dernier; l'année prochaine; l'an prochain; 5h06 de l'après-midi; 17 h 06; 17 h; 2 jours et 3 heures; 5 jours ouvrés
- German (25): 31 Ma{U+0308}rz 2041; Dienstag, den 15. Oktober 2041; Donnerstag, den 17. Oktober 2041; Samstag, den 19. Oktober 2041; letzter Montag im Oktober 2041; vorgestern; vor einem Jahr; kommenden Montag; vorigen Montag; nächstes Jahr; mittags; um 5:06 Uhr; um 23:59:59 Uhr; 5:06 Uhr morgens; 5:06 Uhr nachmittags; 17.06 Uhr; 17 Uhr 06; 17 Uhr; 2 Tage und 3 Stunden; 5 Arbeitstage; 5 Werktage; täglich; alle 3 Tage; jeden dritten Tag; letzter Tag jeden Monats
- Italian (22): 1° ottobre 2041; l'altro ieri; ieri l'altro; ora; tra 3 giorni; tra tre giorni; tra 2 settimane; tra 5 ore; un anno fa; la settimana prossima; il mese scorso; l'anno prossimo; a mezzogiorno; a mezzanotte; alle ore 5:06; alle ore 23:59:59; 5:06 di mattina; 5:06 di pomeriggio; 5:06 del pomeriggio; ore 17:06; 2 giorni e 3 ore; tutti i giorni
- Norwegian (30): tirsdag den 15. oktober 2041; torsdag den 17. oktober 2041; lørdag den 19. oktober 2041; lordag 19 oktober 2041; sondag 20 oktober 2041; første mandag i oktober 2041; idag; imorgen; igår; i gar; i overmorgen; overmorgen; i forgårs; forgårs; for 3 dager siden; for 5 timer siden; for 1 år siden; sist mandag; sist måned; klokken 12; middag; ved midnatt; 5:06 om morgenen; 5:06 om ettermiddagen; i morgen klokken 12; 2 dager og 3 timer; 5 virkedager; hver 3. dag; siste dag i hver måned
- Polish (37): 30 wrzes{U+0301}nia 2041; 31 paz{U+0301}dziernika 2041; pt 18 października 2041; pierwszy poniedziałek października 2041; dzisiaj; dziś; Dzisiaj; DZISIAJ; pojutrze; przedwczoraj; za 2 tygodnie; 5 godzin temu; za 5 godzin; rok temu; w przyszłym roku; w południe; o północy; o godzinie 5:06; o godzinie 23:59:59; godz. 5:06; godz. 23:59:59; 5:06 rano; 5:06 po południu; godz. 17.06; 3 miesiące; 4 tygodnie; 6 godzin; 1 minuta; 1 sekunda; 2 dni i 3 godziny; 5 dni roboczych; codziennie; każdego dnia; co dzień; co 3 dni; co trzeci dzień; ostatni dzień każdego miesiąca
- Portuguese (56): 31 de janeiro de 2041; 28 de fevereiro de 2041; 31 de março de 2041; 31 marc{U+0327}o 2041; 30 de abril de 2041; 31 de maio de 2041; 30 de junho de 2041; 31 de julho de 2041; 31 de agosto de 2041; 30 de setembro de 2041; 31 de outubro de 2041; 30 de novembro de 2041; 31 de dezembro de 2041; 1º de outubro de 2041; 2 de outubro de 2041; 3 de outubro de 2041; segunda-feira, 14 de outubro de 2041; terça-feira, 15 de outubro de 2041; quarta-feira, 16 de outubro de 2041; quinta-feira, 17 de outubro de 2041; sexta-feira, 18 de outubro de 2041; sábado, 19 de outubro de 2041; domingo, 20 de outubro de 2041; primeira segunda-feira de outubro de 2041; última segunda-feira de outubro de 2041; depois de amanhã; anteontem; daqui a 3 dias; há 3 dias; 3 dias atrás; daqui a 2 semanas; há 5 horas; 5 horas atrás; há 1 ano; 1 ano atrás; segunda-feira passada; semana que vem; mês passado; ano que vem; ao meio-dia; à meia-noite; 5:06 da manhã; 5:06 da tarde; 17h06; 17h; 17 de outubro de 2041 às 5:06; às 5:06 17 de outubro de 2041; 17 de outubro de 2041 17:06:07; quinta-feira, 17 de outubro de 2041 17:06; 17 de outubro de 2041 às 5:06 EST; 2 dias e 3 horas; 5 dias úteis; todos os dias; a cada 3 dias; último dia de cada mês
- Romanian (40): mâine; Mâine; MÂINE; maine; poimâine; peste 3 zile; peste trei zile; acum 3 zile; peste 2 săptămâni; acum 5 ore; peste 5 ore; peste 6 luni; acum 1 an; acum un an; lunea viitoare; luni viitoare; lunea trecută; luni trecută; săptămâna viitoare; luna trecută; anul viitor; la ora 5:06; la ora 23:59:59; ora 5:06; ora 23:59:59; 5:06 dimineața; 5:06 după-amiaza; ora 17.06; mâine la 5:06; mâine amiază; 4 săptămâni; 1 săptămână; 1 minut; 1 secundă; 2 zile și 3 ore; în fiecare zi; la fiecare 3 zile; o dată la 3 zile
- Russian (34): 31 марта 2041 года; 30 июня 2041 года; 30 сентября 2041 года; 31 декабря 2041 года; 1-е октября 2041; 2-е октября 2041; 3-е октября 2041; первый понедельник октября 2041; через 3 дня; через три дня; 3 дня назад; три дня назад; через 2 недели; 5 часов назад; через 5 часов; через 6 месяцев; 1 год назад; год назад; в следующий понедельник; прошлый понедельник; в прошлый понедельник; на следующей неделе; следующая неделя; в прошлом месяце; прошлый месяц; в следующем году; в 17 часов; 3 месяца; 2 дня и 3 часа; ежедневно; каждые 3 дня; последний день каждого месяца
- Spanish (38): 1º de octubre de 2041; primer lunes de octubre de 2041; pasado mañana; anteayer; antes de ayer; dentro de 3 días; dentro de 2 semanas; hace un año; próximo lunes; el próximo lunes; lunes próximo; lunes pasado; el lunes pasado; próxima semana; la próxima semana; mes pasado; el mes pasado; próximo año; el próximo año; mediodía; al mediodía; a las 5:06; a las 23:59:59; 5:06 de la mañana; 5:06 de la tarde; 17h06; 17 de octubre de 2041 a las 5:06; a las 5:06 17 de octubre de 2041; mañana a las 5:06; mañana mediodía; 17 de octubre de 2041 a las 5:06 EST; 1 día; 2 días y 3 horas; 5 días laborables; 5 días hábiles; cada día; todos los días; último día de cada mes
- Swedish (31): den 28 februari 2041; den 30 april 2041; den 30 juni 2041; den 31 augusti 2041; den 31 oktober 2041; den 31 december 2041; tisdag den 15 oktober 2041; torsdag den 17 oktober 2041; lördag den 19 oktober 2041; första måndagen i oktober 2041; första måndag i oktober 2041; sista måndagen i oktober 2041; i övermorgon; övermorgon; i förrgår; förrgår; för 3 dagar sedan; för 5 timmar sedan; för 1 år sedan; förra måndagen; förra månaden; klockan 12; vid midnatt; 5:06 på morgonen; 5:06 på eftermiddagen; 17.10.2041 17:06; 2 dagar och 3 timmar; var 3:e dag; var tredje dag; sista dagen i varje månad
- Turkish (42): 28 S{U+0327}ubat 2041; 31 Ag{U+0306}ustos 2041; 30 Eylu{U+0308}l 2041; Ekim 2041'in ilk pazartesisi; ilk pazartesi Ekim 2041; öbür gün; yarından sonra; evvelsi gün; önceki gün; şu an; 3 gün sonra; üç gün sonra; 3 gün önce; üç gün önce; 5 saat önce; 1 yıl önce; bir yıl önce; önümüzdeki pazartesi; geçen pazartesi; haftaya; geçen ay; gelecek yıl; seneye; öğle; sabah 5:06; akşam 5:06; öğleden sonra 5:06; yarın öğle; 2 yıl; 5 gün; 1 yıl; 1 gün; 2 gün ve 3 saat; 2 gün 3 saat; 5 iş günü; 5 GÜN; her gün; her 3 günde bir; 3 günde bir; her ayın son günü

## Choices of the library worth knowing

- that encoding is not among the ones the language tries: EL-ENC-AUTO-009 … EL-ENC-AUTO-043 (7)
- the short everyday weekday name is written: EL-PT-OUT-001 … EL-PT-OUT-021 (10)
