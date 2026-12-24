import json,collections,re
R="/home/kevin/my_code/perlDateManipBdd/"
I=json.load(open('index.json'))
def md(s): return s.replace("|","\\|")
def disp(r,n=60):
    t=" ¦ ".join(r); return t if len(t)<=n else t[:n]+"…"
def suspected(fam):
    b=collections.OrderedDict()
    for i in I:
        if i['family']==fam and i['mark'] in('!','hang'): b.setdefault(i['why'],[]).append(i)
    out=["| Cases | Example | Result | Why it looks wrong |","| --- | --- | --- | --- |"]
    for w,l in b.items():
        by=collections.OrderedDict()
        for i in l: by.setdefault(i['pid'],[]).append(i['cid'][-3:])
        ids="; ".join(f"{p}-{', '.join(v) if len(v)<9 else v[0]+'…'+v[-1]+f' ({len(v)})'}" for p,v in by.items())
        e=l[0]; g={"REJ":"refused","REJ*exception":"the call raises","REJ*time-limit":"no answer in 10 s","OK":"accepted"}.get(e['got'],e['got'])
        out.append(f"| {ids} | `{md(disp(e['cells']))}` | {md(g[:60])} | {w} |")
    return "\n".join(out)
def accepted(fam):
    b=collections.OrderedDict()
    for i in I:
        if i['family']==fam and i['mark']=='~': b.setdefault(i['why'],[]).append(i['cid'])
    return "\n".join(f"- {w}: {', '.join(v) if len(v)<6 else v[0]+' … '+v[-1]+f' ({len(v)})'}" for w,v in b.items())
def n(fam): return sum(i['family']==fam for i in I)
def foot(mod): return f"""Steps `bdd/steps/edge_{mod}.py` (shared sentences in `bdd/steps/edge_text_common.py`),
adapter `adapters/perl/ops/edge-{mod}.pl` (shared code in `edge-text-lib.pl`).
Each scenario is one session with a fixed clock. A session runs in a child process that is
stopped at its time limit: 60 s, or 10 s where the scenario says so.

Run: `BDD_JOBS=8 bdd/remote.sh HOST SLOT test_edge_{mod}.py -q`.

Case ids are `<group>-<number>`; a group is one or more outlines of the named file. Tags:
`@suspected-bug` (the result disagrees with an independent expectation, given in the
`note` column), `@hang` (no answer in the time limit), `@observed-compatibility` (a choice
of the library that a plain reading would not predict).
"""
def table(rows): return "| Partition | Covered by |\n| --- | --- |\n"+"\n".join(f"| {a} | {b} |" for a,b in rows)
def w(name,t): open(R+f"docs/bdd/edge-{name}.md","w").write(t.rstrip()+"\n")

w("parsing",f"""# edge-parsing

Text for dates, times, relative wording, durations and repetitions in English, and reading
by an explicit pattern.

Features: `bdd/features/edge-parsing/` ({n('edge-parsing')} rows and 21 single scenarios, portable) and
`bdd/perl_features/edge-parsing/` (25 Perl-only cases). The Perl-only steps are in
`bdd/steps/perl_edge_parsing.py`, operations in `edge-parsing-native.pl`.
{foot('parsing')}
## Public API map

`Date::parse` with its options, `parse_time`, `parse_date`, `parse_format`, `value`, `err`;
`Delta::parse`; `Recur::parse` and `dates`; `printf` in the Perl-only file.

## Partitions

{table([
("Month ends, day 0 and 1 past the end, leap and century years, ordinal days 0/1/59/60/365/366/367","EP-DAY"),
("Earliest and latest supported moment, year 0000","EP-LIMIT, EP-DAY"),
("Week dates: weeks 00/01/52/53/54, weekdays 0/1/7/8, first and last week of the year kinds","EP-WEEK"),
("Shortened and omitted date fields, half-written forms","EP-PART, EP-CLOCKPART"),
("Joined date and time, T, blank, basic and extended form","EP-JOIN"),
("Fraction of hour, minute, second; point and comma; long fractions","EP-FRAC"),
("Clock limits (24:00, 24:00:01, 23:59:60), field widths, surplus fields","EP-CLOCK"),
("12-hour clock 0/1/11/12/13, spellings and case of the half-day mark, \"at\"","EP-HALF"),
("Named times alone and in a whole date","EP-NAMED, EP-NAMEDFULL"),
("Offsets: sign, width, half and quarter hours, limits, beyond the limits","EP-OFF"),
("Abbreviations, letter zones and zone names; clock changes; case","EP-ABBR"),
("Zones at the ends of the calendar","EP-SHIFT"),
("Every ordinal day 1st to 31st in figures and words","EP-ORD"),
("Order of day, month and year; marks between them; missing year","EP-FORM"),
("Weekday that agrees or contradicts, full, short and misspelled","EP-DOW"),
("Numbered and last weekday in a month and a year, absent fifth, 53rd","EP-NTH, EP-YEAREND"),
("Weekday and week number in words","EP-WKTEXT"),
("Upper, lower and mixed case of whole texts","EP-CASE"),
("Numeric order × separator × width × weekday × zone","EP-SEP"),
("Two-digit years 00 to 99 × clock year (window edges)","EP-YY; settings in edge-config EC-YY"),
("now, today, tomorrow, yesterday × ends of day, month, year, leap day","EP-REL"),
("Relative weekdays from each day of the week","EP-RELDOW"),
("Offsets: sign, unit, ago/in/later, month-end clamp, zero, very large","EP-OFFSET"),
("Offsets across a clock change","EP-RELDST"),
("Offsets in working time","EP-RELBUS"),
("Counted seconds: 0, 1, before 0, 2^31, calendar ends, overflow","EP-EPOCH"),
("Duration units, spelled numbers, signs that carry, surplus words","EP-DUR"),
("Fractions of each unit","EP-DURFRAC"),
("Colon form: 1 to 8 fields, empty fields, signs, carry limits","EP-COLON"),
("Repetition wording and its limits (0 days, 5th weekday, 31st)","EP-REC"),
("Malformed: empty, blanks, control characters, marks, joined words, look-alikes, trailing text, overlong","EP-BAD"),
("Digits of other scripts, full-width marks","EP-UDIG"),
("Pattern directives at field limits, inconsistent and missing fields","EP-PAT"),
("Pattern literals, composites, escapes, empty and broken patterns, named groups","EP-PATLIT"),
("Reading routes switched off, alone and together, unknown option","EP-OPT"),
("Valid → refused → valid on one receiver, partial date and time updates, moving clock","`recovery.feature`"),
("Undefined, number, reference, object, character and byte strings; list and scalar context; caller's variables; message text","`perl_features/edge-parsing/native.feature`"),
])}

Not covered here:

- Token lists and the text left over: `gaps-current` and the older parsing families.
- Every directive × every directive in patterns: chosen pairs only.
- Repetition fields, bases and modifiers: `edge-recurrence`.
- Clock gaps and overlaps per zone: `edge-zones`.
- The older engine of Date::Manip 6: this family runs on the current engine only.

## Independent check

Calendar facts, week numbers, conversions and offsets were computed with Python `datetime`,
`calendar` and `zoneinfo` before the first observation. Wording was judged by its plain
English meaning.

## Suspected bugs

{suspected('edge-parsing')}

Also in `recovery.feature`: 24:00 put onto a date gives 00:00 of the same day, while the
same time in a whole text gives the next day. In `native.feature`: the first text outside ASCII
that a process reads clears a pending `$@` of the caller; later ones do not.

The three `@hang` rows of this family and edge-format need a time guard in any program that
reads text from strangers: a run of 20,000 blanks inside a date is enough.

## Choices of the library worth knowing

{accepted('edge-parsing')}
- `UTF-8 bytes with the wide flag` (Perl-only): the same bytes are read when the wide flag is
  off and refused when it is on.
""")
w("format",f"""# edge-format

Writing dates and durations with patterns.

Features: `bdd/features/edge-format/` ({n('edge-format')} rows, all portable).
{foot('format')}
## Public API map

`Date::printf`; `Delta::printf`; setting `Use_POSIX_Printf`.

## Partitions

{table([
("Every directive × first and last year, one-digit fields, midnight, noon, 12-hour edges, last second, leap day","EF-DIR"),
("Week and week-year fields × fourteen kinds of year × both year ends","EF-WK"),
("Directives with their common Unix meaning, same limits","EF-POSIX"),
("Offset, zone name, counted seconds × half and quarter hour zones × summer, winter, both passes of a repeated hour","EF-ZONE"),
("Zone typed in the text","EF-TEXTZONE"),
("Literal text, doubled percent, unknown directive, lone percent at the end, line ends, other scripts, long patterns","EF-LIT"),
("Form that changes with the distance from the clock (six-month edges)","EF-LS"),
("Order of numeric fields after a change of numeric order","EF-ORDER"),
("Duration fields: sign, width, padding, precision, sums over unit ranges, business kind","EF-DUR"),
("Writing in 16 languages","edge-language, group OUT"),
("Unset value, list and scalar results","`perl_features/edge-parsing/native.feature`"),
])}

Not covered here: every directive × every zone; week rules other than the default
(edge-config EC-WEEK); extended date directives in groups beyond the rows of EF-LIT.

## Independent check

Expected texts were computed with Python (`strftime`, `isocalendar`, `zoneinfo`).

## Suspected bugs

{suspected('edge-format')}

## Choices of the library worth knowing

{accepted('edge-format')}
""")
w("config",f"""# edge-config

Setting values, what they change, configuration files, and changes in the middle of a session.

Features: `bdd/features/edge-config/` ({n('edge-config')} rows and 30 single scenarios, all portable).
{foot('config')}
## Public API map

`config`, `get_config`; effects seen through `Date::parse`, `printf`, `calc`,
`is_business_day`, `Recur::dates`.

## Partitions

{table([
("Each setting: below, at and above its limits, empty, blank, text for a number, case","EC-VAL"),
("Name of the setting: case, unknown, empty","EC-VAL, EC-FILE"),
("Century window 0, 89, 99, 100, fixed century, × clock year","EC-YY"),
("Time given to a date without one","EC-DEF"),
("Month and year without a day × both orders × calendar ends","EC-MMM"),
("Period as clock separator","EC-PER"),
("First weekday × first-week rule × year ends","EC-WEEK"),
("Working hours to the minute, 24 hours, one-day and seven-day weeks","EC-WORK"),
("Working day of no length; every day a holiday","EC-ZERO, EC-NOWORK"),
("File layout: blanks, comments, empty lines, line ends, order, repeated names, no equals sign","EC-FILE"),
("Holiday lines: fixed date, single date, rule, feast rule, same day, same name, name that is a number or a known word, other scripts, impossible date","EC-HOL"),
("Language × numeric order","EC-MIX"),
("Fixed moment × its zone × calendar ends","EC-CLOCK"),
("Impossible fixed moment","EC-BADNOW"),
("Range given to a repetition without one","EC-RANGE"),
("Attempt limit","EC-TRIES"),
("Change after first use, refused change, return to the defaults, file against direct setting, erase and define again","`changes.feature`"),
])}

Not covered here:

- The moving clock of `SetDate`: only its values are here; its effect is in the older
  configuration family.
- Zone sources in the environment or the host. The keys `TZ` and `Jan1Week1` are refused by the
  current engine (EC-VAL).
- Event lines: `edge-business` and the older families.
- The output setting `Printable` × every form: `value-serialization`.

## Suspected bugs

{suspected('edge-config')}

In `changes.feature`:

- `PeriodTimeSep` and `Format_MMMYYYY` have no effect, and cannot be taken back, after the
  first text that needs them was read. The order of calls changes the meaning of a date.
- A holiday added after the first look-up of a name stays unknown. The same is true for a name
  that was erased, looked up and defined again.
- A refused `WorkDayBeg` or `WorkDayEnd` that crosses the other end is reported, but the next
  working-time movement does not come back (`@hang`). Other refused values are harmless.

## Choices of the library worth knowing

{accepted('edge-config')}
""")
names=dict(CA="Catalan",DA="Danish",NL="Dutch",EN="English",FI="Finnish",FR="French",DE="German",IT="Italian",NO="Norwegian",PL="Polish",PT="Portuguese",RO="Romanian",RU="Russian",ES="Spanish",SV="Swedish",TR="Turkish")
un=collections.OrderedDict()
for i in I:
    if i['mark']=='?': un.setdefault(i['pid'].split('-')[1],[]).append(i['cells'][0])
unk="\n".join(f"- {names[k]} ({len(v)}): "+"; ".join(dict.fromkeys(v)) for k,v in un.items())
w("language",f"""# edge-language

Text in all sixteen languages as a native speaker would write it, and character encodings.

Features: `bdd/features/edge-language/` ({n('edge-language')} rows and 12 single scenarios, all portable;
one file per language, `encodings.feature`, `switching.feature`).
{foot('language')}`@wording-not-understood` marks usual wording that the library refuses; the refusal is
kept as the expected result.

The wording was written from general knowledge of each language and not taken from the
tables of the library. No native speaker has checked it.

## Public API map

`Date::parse`, `parse_time`, `printf`; `Delta::parse`; `Recur::parse`; settings `Language`,
`Encoding`.

## Partitions

Group ids are `EL-<language>-<part>`; each part exists for all sixteen languages.

{table([
("Twelve month names, full and short, at month ends; accents left out; accents as separate marks; upper and lower case; first, second and third day","DATE"),
("Seven weekday names with a date, full and short; contradiction; numbered and last weekday","DAY"),
("today, tomorrow, yesterday and two days away; now; in/ago with units; next and last weekday, week, month, year; case; English words refused","REL"),
("Noon, midnight, at + time, half-day words, national hour marks, 24:00","TIME"),
("Date with time in both orders, weekday, zone, relative day with time, numeric date","JOIN"),
("Each unit, singular and plural, spelled numbers, joined units, working days, sign","DUR"),
("Every day, every third day, last day of every month","REP"),
("Month, weekday, short names, ordinal and half-day text written","OUT"),
("Named encoding × language that uses it","EL-ENC-NAMED"),
("No encoding named: UTF-8 and the national ones","EL-ENC-AUTO"),
("UTF-16 with and without mark, UTF-32, EBCDIC, Shift JIS, wrong encoding named, cut and overlong sequences, byte order mark, no-break space","EL-ENC-ODD"),
("Output encoding × language","EL-ENC-OUT"),
("Language change, refused language, encoding before and after a language change, recovery after broken bytes","`switching.feature`"),
("Language × numeric order","JOIN; edge-config EC-MIX"),
])}

Not covered here:

- The full product of language × every form of English. Each language has about 175 rows.
- Regional forms (Brazil against Portugal, Austria, Flanders, Nynorsk) apart from a few words.
- Pattern reading in each language.
- Holiday names with accents.

## Suspected bugs

{suspected('edge-language')}

In `switching.feature`: the setting `Encoding` still shows the old name after a language
change, although the new language no longer uses it.

## Usual wording that is not understood ({sum(map(len,un.values()))} rows)

The most serious ones are whole groups of everyday dates: Portuguese "17 de outubro de 2041";
Danish weekday with date and date with time; Finnish and Polish date phrases; Finnish
"eilen" (yesterday); Romanian "mâine" (tomorrow); Russian "3 дня назад" and "через 3 дня";
Turkish "5 gün" and "2 yıl"; Spanish "a las 5:06" and "mediodía"; German "um 5:06 Uhr".
Accents as separate marks are refused in every language that has them.

{unk}

## Choices of the library worth knowing

{accepted('edge-language')}
""")
