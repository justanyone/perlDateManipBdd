CELL='''Cell notation: {U+00A0} is that character, {200 x ab} is "ab" 200 times (SPACE is a
blank there) and {nothing} is empty text.'''
H={
("edge-parsing","iso-dates"):("Numeric dates at the limits of the calendar","Month ends, ordinal days, weeks at the ends of years, shortened forms and\nfractions of a clock field, in English with month-first numeric order."),
("edge-parsing","times"):("Clock text at the limits of each field","The time is put onto a given date, so that only the clock text decides."),
("edge-parsing","zones"):("Offsets, abbreviations and zone names behind a time","Each row states the civil time and the same moment in universal time."),
("edge-parsing","written-dates"):("Dates written in English words","Every ordinal day, month names in every order, weekday agreement and numbered weekdays."),
("edge-parsing","numeric-order"):("Common numeric dates and the century of two-digit years","Both orders of day and month, separators, widths and the window edges."),
("edge-parsing","relative"):("Relative words and offsets from awkward moments","The clock stands at the ends of days, months and years, on a leap day and beside clock changes."),
("edge-parsing","durations"):("Duration text at the edges","Units, signs, carries, fractions and the colon form."),
("edge-parsing","repetitions"):("Repetitions written in English","Each row lists the dates inside a short range."),
("edge-parsing","malformed"):("Malformed, hostile and overlong text","The expected outcome is a refusal unless the text holds a complete date."),
("edge-parsing","patterns"):("Reading text with an explicit pattern","Each directive at the limits of its field, literal text and unusual patterns."),
("edge-parsing","options"):("Reading with some routes switched off","One option alone and options together."),
("edge-format","directives"):("Every formatting directive at the limits of its field","The expected text was computed apart from the library."),
("edge-format","week-fields"):("Week fields at the ends of a year","The fourteen kinds of year: each first weekday, common and leap."),
("edge-format","posix"):("Directives with their common Unix meaning","The expected text was computed apart from the library."),
("edge-format","zones"):("Zone and counted-second fields","Unusual offsets, clock changes and zones named in the text."),
("edge-format","patterns"):("Literal text, broken directives and forms that depend on the clock","The date is 17 October 2041, 05:06:07."),
("edge-format","durations"):("Writing durations","Signs, widths, padding and precision."),
("edge-config","values"):("Setting values at and beyond their limits","A refused value is reported and does not replace the old one."),
("edge-config","effects"):("What a setting changes, at its edges","Century rule, default time, month and year without day, period separator, week rules, repetition range."),
("edge-config","working-time"):("Working time under unusual working hours","Short, long, empty and missing working days."),
("edge-config","files"):("Configuration file text","Layout of lines, order of settings, sections and holiday lines."),
("edge-config","interactions"):("Settings that act together","Language with numeric order, and the fixed moment with its zone."),
("edge-language","encodings"):("Text in encodings other than UTF-8","Cells hold raw bytes in hexadecimal. The setting is given after the language."),
}
H={k:(t,a+"\n"+CELL) for k,(t,a) in H.items()}
H["edge-language"]=lambda f:(f"{f.capitalize()} text a native speaker would write","The clock stands at Thursday 17 October 2041, 09:00, with day-first numeric order.\nThe wording comes from general knowledge of the language, not from the library.\nScenarios tagged wording-not-understood keep the refusal of usual wording.\n"+CELL)
