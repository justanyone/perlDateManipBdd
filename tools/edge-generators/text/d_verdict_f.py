V={}
def v(pid,mark,why,*texts):
    for t in texts: V.setdefault(pid,{})[t]=(mark,why)
v("EF-DIR","!","the last two digits of a one-digit year are padded with a blank",*[f"0001-01-02 00:00:00 ¦ {p}" for p in("%y","%D","%V")])
v("EF-WK","!","both halves of one Sunday-based week must have the same number","2016-01-01","2025-12-31","2026-01-01","2032-01-01","2036-12-29","2036-12-31")
v("EF-TEXTZONE","~","the zone text is written back as it was typed","2041-07-15 12:00:00 +05:30","2041-07-15 12:00:00 Z")
SG="the sign of Etc/GMT names is reversed"
for z in("Etc/GMT+12","Etc/GMT-14"):
    for p in("%z %Z","%N","%s %o"): v("EF-ZONE","!",SG,f"{z} ¦ 2041-07-15 12:00:00 ¦ {p}")
v("EF-LIT","!","a final 0 disappears","%Y0","%d0")
v("EF-POSIX","!","the century of a year below 1000 is not padded","0100-01-01 00:00:00 ¦ %C")
v("EF-POSIX","!","the two digits of a one-digit year are not padded with 0","0001-01-02 00:00:00 ¦ %g","0001-01-02 00:00:00 ¦ %y")
for d,p in (("2041-01-01","%U"),("2039-01-01","%U"),("2041-01-01","%W"),("2040-01-01","%W")): v("EF-POSIX","!","days before the first week belong to week 00",f"{d} 00:00:00 ¦ {p}")
for d in ("2040-12-31","2000-12-31"):
    for p in ("%U","%W"):
        if (d,p)!=("2000-12-31","%W"): v("EF-POSIX","!","the last days of the year keep counting in the same year",f"{d} 00:00:00 ¦ {p}")
v("EF-POSIX","~","the library documents 7 for Sunday in this mode too","2041-01-06 00:00:00 ¦ %w")
