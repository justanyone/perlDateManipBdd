V={}
def v(pid,mark,why,*texts):
    for t in texts: V.setdefault(pid,{})[t]=(mark,why)
C="Catalan Danish Dutch English Finnish French German Italian Norwegian Polish Portuguese Romanian Russian Spanish Swedish Turkish"
B=" ¦ 2041-10-17 01:02:03"
for c in "CA DA EN FI IT NO PL RO RU ES SV TR".split():
    v(f"EL-{c}-TIME","!","the period is read as a decimal mark, so 6 minutes become 3 minutes 36 seconds",*[x+B for x in(("17.06",) if c in("DA","SV") else ("17.06","kl. 17.06","saat 17.06"))])
v("EL-CA-REL","!","today keeps the present time of day, unlike in every other language","avui","Avui","AVUI")
HR="the day number with its period is read as an hour and the year as a day"
v("EL-DA-DATE","!",HR,"1. oktober 2041","2. oktober 2041","3. oktober 2041")
v("EL-FI-DATE","!",HR,"1. lokakuuta 2041","2. lokakuuta 2041","3. lokakuuta 2041")
v("EL-FI-DAY","!",HR,"sunnuntai 20. lokakuuta 2041")
LY="read as the last such weekday of the year"
v("EL-DA-REL","!",LY,"sidste mandag"); v("EL-NL-REL","!",LY,"afgelopen maandag"); v("EL-FR-REL","!",LY,"lundi dernier"); v("EL-PL-REL","!",LY,"ostatni poniedziałek"); v("EL-ES-REL","!",LY,"último lunes")
v("EL-PL-REL","!","one year ago is read as one second ago","1 rok temu")
for c in("DA","NL","FI","SV"): v(f"EL-{c}-JOIN","!","the usual numeric date is read as a clock time","17.10.2041")
BD="five working days are read as five seconds of working time"
v("EL-DA-DUR","!",BD,"5 arbejdsdage"); v("EL-NL-DUR","!",BD,"5 werkdagen"); v("EL-NO-DUR","!",BD,"5 arbeidsdager"); v("EL-SV-DUR","!",BD,"5 arbetsdagar")
MAR="the short month name is taken as the weekday"
for c in("IT","RO","ES"): v(f"EL-{c}-DATE","!",MAR,"31 mar 2041")
v("EL-DA-JOIN","!",HR,"17. oktober 2041 17:06:07"); v("EL-FI-JOIN","!",HR,"17. lokakuuta 2041 17:06:07")
v("EL-FI-DATE","!",HR,"30. kesäkuuta 2041","31. heinäkuuta 2041")
for t in ("73 C3 B8 6E 64 61 67 20 32 30 2E 20 6F 6B 74 6F 62 65 72 20 32 30 34 31","73 F8 6E 64 61 67 20 32 30 2E 20 6F 6B 74 6F 62 65 72 20 32 30 34 31"):
    v("EL-ENC-NAMED","!",HR,t); v("EL-ENC-AUTO","!",HR,t)
NT="that encoding is not among the ones the language tries"
v("EL-ENC-AUTO","~",NT,"33 31 20 61 6F 96 74 20 32 30 34 31","31 35 20 4D 84 72 7A 20 32 30 34 31","31 35 20 77 72 7A 65 9C 6E 69 61 20 32 30 34 31","31 35 20 77 72 7A 65 F7 6E 69 61 20 32 30 34 31","31 35 20 AC A0 E0 E2 A0 20 32 30 34 31","A7 A0 A2 E2 E0 A0")
import d_lang2, gen
for o in gen.OUTS:
    if o.pid=="EL-ENC-AUTO":
        for r in o.rows:
            if r[0]=="Polish" and r[2].startswith("9C 72"): v("EL-ENC-AUTO","~",NT,r[2])
    if o.pid=="EL-ENC-ODD":
        for r in o.rows:
            if r[1]=="cp037": v("EL-ENC-ODD","!","the named encoding is accepted but not decoded",r[2])
    if o.pid=="EL-ENC-OUT":
        for r in o.rows:
            out=(r[1].split(",")[-1] if r[1]!="{nothing}" else "")
            if out not in("","utf-8") and not (r[0]=="English" and "utf-16" not in out): v("EL-ENC-OUT","!","the output encoding has no effect, UTF-8 is always written"," ¦ ".join(r[:4]))
    if o.pid=="EL-PT-OUT":
        for r in o.rows:
            if r[1]=="%A %e %B" and "-feira" in r[2]: v("EL-PT-OUT","~","the short everyday weekday name is written"," ¦ ".join(r[:2]))
for d in ("01","03","21","22","23","31"): v("EL-TR-OUT","!","a cardinal number word is written instead of an ordinal",f"2041-10-{d} ¦ %E")
v("EL-PL-OUT","!","February alone is written in the nominative, the other months in the genitive","2041-02-04 ¦ %A %e %B")
