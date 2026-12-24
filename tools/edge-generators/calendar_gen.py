from engine import Feature
import datetime as D, calendar as C, itertools
DAYS=list(C.day_name); FAM="edge-calendar"
def d(s): y,m,dd=map(int,s.split("-")); return D.date(y,m,dd)
def isleap(y): return C.isleap(y)
F=[]
# ---- 1 positions
f=Feature(FAM,"positions","Weekday, day of the year and day number at the turns of the calendar",
"The calendar is the Gregorian one carried back to year 1, without a Julian switch.","CAL-POS")
rows=[]
for y in (1,4,100,200,300,400,1000,1582,1600,1700,1752,1800,1900,1970,2000,2100,2400,4000,9999):
    rows+= [(f"{y:04d}-02-28",),(f"{y:04d}-03-01",),(f"{y:04d}-12-31",)]
    if isleap(y): rows.append((f"{y:04d}-02-29",))
rows+=[("0001-01-01",),("0001-01-02",),("0002-01-01",),("1582-10-04",),("1582-10-05",),("1582-10-14",),("1582-10-15",),("1752-09-02",),("1752-09-03",),("1752-09-13",),("1752-09-14",),("1969-12-31",),("1970-01-01",),("2000-01-01",),("2038-01-19",)]
f.outline("The place of a date in the week, the year and the day count",
 ["Then the weekday of <date> ?weekday","Then the day of the year of <date> ?ordinal","Then the day number of <date> ?number"],["date"],rows,
 lambda r:{"weekday":DAYS[d(r["date"]).weekday()],"ordinal":d(r["date"]).timetuple().tm_yday,"number":d(r["date"]).toordinal()})
rows=[(n,) for n in (1,2,59,60,365,366,730,1095,1096,1461,1462,36524,36525,146097,146098,577735,577736,577737,719162,719163,730179,730180,730485,766644,3652058,3652059)]
f.outline("The date that has a day number",["Then the date with day number <number> ?date"],["number"],rows,lambda r:D.date.fromordinal(int(r["number"])).isoformat())
f.outline("Day numbers outside years 1 to 9999",["Then the date with day number <number> ?date"],["number"],[(0,),(-1,),(3652060,),(3652061,)],lambda r:"absent",reason="No date in the supported years has this number.")
rows=[(y,n) for y in (1,4,100,400,1900,2000,2039,2040,2100,9999) for n in (59,60,61,365,366)]
def ordd(r):
    y,n=int(r["year"]),int(r["day"]); L=366 if isleap(y) else 365
    return "absent" if not 1<=n<=L else (D.date(y,1,1)+D.timedelta(n-1)).isoformat()
f.outline("The date on a numbered day of a year",["Then day <day> of the year <year> ?date"],["year","day"],rows,ordd,reason="The day number is past the end of the year.")
f.outline("Day numbers outside every year",["Then day <day> of the year <year> ?date"],["year","day"],[(2039,0),(2040,0),(2040,-1),(2040,367),(2039,-365)],ordd,reason="The day number is outside the year.")
def frac(r):
    y,n=int(r["year"]),float(r["day"]); t=D.datetime(y,1,1)+D.timedelta(days=n-1); return t.strftime("%Y-%m-%d %H:%M:%S").zfill(19)
f.outline("A fractional day of the year carries a clock time",["Then day <day> of the year <year> ?moment"],["year","day"],[(2040,x) for x in ("1.25","1.5","59.75","60.125","60.999","366.5","365.0625")]+[(2039,x) for x in("59.5","60.5","365.75","31.03125")],frac)
F.append(f)
# ---- 2 month lengths, validity
f=Feature(FAM,"month-ends","Last days of months and clock limits","A date is asked for with a clock, because the existence question takes both.","CAL-END")
rows=[(f"{y:04d}-02",) for y in (1,3,4,8,96,100,104,200,400,500,800,1000,1200,1600,1700,1800,1900,1904,1996,2000,2038,2100,2200,2300,2400,4000,8000,9996,9999)]
f.outline("The length of February follows the 4, 100 and 400 year rules",["Then the length of month <month> ?days"],["month"],rows,lambda r:C.monthrange(int(r["month"][:4]),2)[1])
rows=[]
for y in (1900,2000,2039):
    for m in range(1,13):
        L=C.monthrange(y,m)[1]
        rows+= [(f"{y}-{m:02d}-{L} 23:59:59",),(f"{y}-{m:02d}-{L+1} 00:00:00",)]
rows+=[("2040-02-29 23:59:59",),("2040-02-30 00:00:00",),("2100-02-29 00:00:00",),("2400-02-29 00:00:00",),("0004-02-29 00:00:00",),("0100-02-29 00:00:00",),("0400-02-29 00:00:00",),("9999-12-31 23:59:59",),("0001-01-01 00:00:00",),("0-12-31 23:59:59",),("10000-01-01 00:00:00",),
 ("2016-12-31 23:59:60",),("2015-06-30 23:59:60",),("2040-06-30 24:00:00",),("2040-06-30 24:00:01",),("2040-06-30 24:01:00",),("2040-06-30 25:00:00",),("2040-06-30 23:60:00",),("2040-0-10 00:00:00",),("2040-13-10 00:00:00",),("2040-06-0 00:00:00",)]
def exists(r):
    a,b=r["date"].split(" "); y,m,dd=map(int,a.split("-")); h,mi,s=map(int,b.split(":"))
    if (h,mi,s)==(24,0,0): h=0
    try: D.datetime(y,m,dd,h,mi,s); return "yes"
    except ValueError: return "no"
f.outline("The last day of a month exists and the next one does not",["Then the existence of <date> ?exists"],["date"],rows,exists,note="Hour 24 is accepted only as the last instant of a day. Second 60 is never accepted, also not at real leap seconds.")
rows=[("2040-02-28 24:00:00",),("2040-02-29 24:00:00",),("2039-02-28 24:00:00",),("2100-02-28 24:00:00",),("2040-12-31 24:00:00",),("2040-06-30 24:00:00",),("1999-12-31 24:00:00",),("0001-01-01 24:00:00",)]
def h24(r):
    y,m,dd=map(int,r["text"][:10].split("-")); return (D.datetime(y,m,dd)+D.timedelta(1)).isoformat(" ").rjust(19,"0")
f.outline("Hour 24 is the first instant of the next day",["When I read the date \"<text>\"","Then the date ?date"],["text"],rows,h24)
f.outline("A date text that names no real instant",["When I read the date \"<text>\"","Then the request ?date"],["text"],[(x,) for x in ("2039-02-29 00:00:00","2100-02-29 12:00:00","2040-04-31 00:00:00","2016-12-31 23:59:60","9999-12-31 24:00:00","0000-12-31 00:00:00","2040-06-30 24:00:01","2040-00-01 00:00:00","2040-01-00 00:00:00","2039-366","2040-367","2040-000","2039-W53-1","2040-W01-0","2040-W01-8","2040-W00-1")],lambda r:"refused")
F.append(f)
# ---- 3 weeks
f=Feature(FAM,"weeks-at-year-ends","Weeks that cross a year boundary","""The other week families cover years 2001 to 2014 under every rule. These cases
add centuries, the first and last supported year and 53-week years.""","CAL-WEEK")
rows=[]
for y in (1600,1700,1800,1900,1903,1908,1970,1976,1999,2000,2004,2020,2026,2032,2037,2040,2099,2100,2400):
    for a in (f"{y:04d}-01-01",f"{y:04d}-12-31"): rows.append((a,))
rows+=[("0001-01-01",),("0001-12-31",),("0002-01-01",),("0004-12-31",),("0400-12-31",),("9998-12-31",),("9999-01-01",),("9999-12-31",),("2040-01-02",),("2039-12-25",),("2020-12-28",),("2021-01-03",),("2021-01-04",)]
def iso(r):
    a=d(r["date"]).isocalendar(); return f"{a[0]} week {a[1]}"
f.outline("The ISO week of the first and last days of a year",["Then the week of <date> ?week"],["date"],rows,iso)
rows=[(y,w) for y in (1903,1976,2004,2020,2026,2032,2037,2040,9999,1) for w in (1,52)]+[(y,53) for y in (2004,2020,2026,2032,2037,1976,2040)]
def ws(r):
    y,w=int(r["year"]),int(r["week"])
    try: return D.date.fromisocalendar(y,w,1).isoformat()
    except (ValueError,OverflowError): return "absent"
f.outline("The first day of an ISO week",["Then the start of week <week> of <year> ?start"],["year","week"],rows,ws,reason="The ISO year has no such week; the answer runs on into the next week-year.")
def own_week1(y,rule,fd):
    # plain calendar rule: week one holds January n, or the first given weekday, or is the first whole week
    if rule.startswith("jan"): a=D.date(y,1,int(rule[3:]))
    else:
        w=fd if rule=="firstday" else int(rule[3:]); a=D.date(y,1,1)
        while a.isoweekday()!=w: a+=D.timedelta(1)
    while a.isoweekday()!=fd: a-=D.timedelta(1)
    return a
def own_week(day,rule,fd):
    for y in (day.year+1,day.year,day.year-1):
        s=own_week1(y,rule,fd)
        if s<=day: return f"{y} week {(day-s).days//7+1}"
rows=[]
for fdn in ("Monday","Saturday","Sunday"):
    for rule in ("jan1","jan4","jan7","firstday","dow1","dow4","dow7"):
        for day in ("1900-01-01","1999-12-31","2000-01-01","2100-12-31"): rows.append((fdn,rule,day))
f.outline("The week of a day at the turn of a century under each kind of week-one rule",['Given the first weekday is "<first weekday>"','Given the week-one rule is "<rule>"',"Then the week of <date> ?week"],["first weekday","rule","date"],rows,lambda r:own_week(d(r["date"]),r["rule"],DAYS.index(r["first weekday"])+1))
rows=[]
for fdn in ("Monday","Wednesday","Sunday"):
    for rule in ("jan1","jan4","jan7","firstday"):
        for y in (1900,2000,2096,2100): rows.append((fdn,rule,y))
def yrs(r):
    fd=DAYS.index(r["first weekday"])+1; y=int(r["year"]); a=own_week1(y,r["rule"],fd); b=own_week1(y+1,r["rule"],fd)
    return {"weeks":(b-a).days//7,"start":a.isoformat()}
f.outline("Length and start of a week-year at a century",['Given the first weekday is "<first weekday>"','Given the week-one rule is "<rule>"',"Then the number of weeks in <year> ?weeks","Then the start of week 1 of <year> ?start"],["first weekday","rule","year"],rows,yrs)
F.append(f)
# ---- 4 nth weekday
f=Feature(FAM,"numbered-weekdays","Numbered weekdays of months and years","Occurrences count from the start, or from the end when negative.","CAL-NTH")
def nth(r):
    y=int(r["year"]);m=int(r.get("month",0) or 0);n=int(r["number"]);w=DAYS.index(r["weekday"])
    a=D.date(y,m or 1,1); b=D.date(y,m or 12,C.monthrange(y,m or 12)[1])
    l=[a+D.timedelta(i) for i in range((b-a).days+1) if (a+D.timedelta(i)).weekday()==w]
    try: return l[n-1 if n>0 else n].isoformat()
    except IndexError: return "absent"
rows=[]
for y in (1,2000,2004,2008,2012,2016,2020,2024,2039,2040,2100,9999):
    first=C.weekday(y,2,1)
    for w in (DAYS[first],DAYS[(first+1)%7]):
        rows+= [(w,5,f"{y:04d}","02"),(w,-5,f"{y:04d}","02")]
rows=[r for r in rows]
f.outline("The fifth weekday of February exists only in a leap year on the weekday of the first",["Then <weekday> number <number> of <year>-<month> ?date"],["weekday","number","year","month"],rows,nth)
rows=[]
for (y,m) in ((2039,"12"),(2040,"01"),(2040,"03"),(2040,"04"),(2100,"02")):
    L=C.monthrange(y,int(m))[1]
    for w in (DAYS[C.weekday(y,int(m),1)],DAYS[C.weekday(y,int(m),L)],DAYS[(C.weekday(y,int(m),1)-1)%7]):
        for n in (1,4,5,-1,-4,-5): rows.append((w,n,y,m))
f.outline("Weekdays on the first and last day of a month",["Then <weekday> number <number> of <year>-<month> ?date"],["weekday","number","year","month"],sorted(set(rows),key=rows.index),nth)
rows=[(w,n,y) for y in (2000,2039,2040,2100) for w in (DAYS[C.weekday(y,1,1)],DAYS[C.weekday(y,12,31)],DAYS[(C.weekday(y,1,1)-1)%7]) for n in (1,52,53,-1,-52,-53)]
f.outline("The 52nd and 53rd weekday of a year",["Then <weekday> number <number> of <year> ?date"],["weekday","number","year"],sorted(set(rows),key=rows.index),nth)
F.append(f)
# ---- 5 seeking
f=Feature(FAM,"seeking","Seek a weekday or a clock time across calendar edges","""Strictly never keeps the present day. Inclusively may keep it. By time compares
the wanted clock time with the present one.""","CAL-SEEK")
def seek(r):
    t=D.datetime.fromisoformat(r["date"]); w=DAYS.index(r["weekday"]); s=1 if r["direction"]=="forward" else -1
    rule=r["rule"]; tm=r.get("time"); 
    want=D.time(*(map(int,tm.split(":")))) if tm else t.time()
    x=t.date()
    if rule=="strictly": x+=s*D.timedelta(1)
    while x.weekday()!=w: x+=s*D.timedelta(1)
    c=D.datetime.combine(x,want)
    if rule=="by time" and (c-t).total_seconds()*s<=0: c+=s*D.timedelta(7)
    return c.isoformat(" ")
rows=[]
for day in ("2039-12-31 18:15:00","2040-02-29 18:15:00","2100-02-28 18:15:00","2000-01-01 18:15:00"):
    w0=D.datetime.fromisoformat(day).weekday()
    for w in (DAYS[w0],DAYS[(w0+1)%7],DAYS[(w0-1)%7]):
        for di in ("forward","back"):
            for rule in ("strictly","inclusively","by time"): rows.append((day,di,rule,w))
f.outline("Seek a weekday over the end of a year, a leap day and a century",['Given the date "<date>"',"When I seek <direction> <rule> to <weekday>","Then the date ?found"],["date","direction","rule","weekday"],rows,seek,note="Without a clock time the present one is kept.")
rows=[]
for di in ("forward","back"):
    for rule in ("strictly","inclusively","by time"):
        for tm in ("18:15:00","18:14:59","18:15:01","00:00:00","23:59:59"): rows.append(("2040-02-29 18:15:00",di,rule,"Wednesday",tm))
f.outline("Seek the present weekday at a clock time around the present one",['Given the date "<date>"','When I seek <direction> <rule> to <weekday> at "<time>"',"Then the date ?found"],["date","direction","rule","weekday","time"],rows,seek)
def seekt(r):
    t=D.datetime.fromisoformat(r["date"]); s=1 if r["direction"]=="forward" else -1
    p=[None if x=="*" else int(x) for x in r["time"].split(":")]; p+= [0]*(3-len(p))
    # fields after a given one default to zero
    c=t if r["rule"]=="inclusively" else t+D.timedelta(seconds=s)
    for _ in range(90000):
        if all(q is None or q==v for q,v in zip(p,(c.hour,c.minute,c.second))): return c.isoformat(" ")
        c+=D.timedelta(seconds=s)
rows=[]
for day,times in (("2039-12-31 23:59:59",("00:00:00","23:59:59","*:00:00","*:*:00","*:59:59")),("2040-01-01 00:00:00",("00:00:00","23:59:59","*:00:00","*:*:00","*:59:59")),("2040-02-28 18:15:00",("18","18:15","18:30","00:00","*:15","*:16","*:*:30"))):
    for tm in times:
        for di in ("forward","back"):
            for rule in ("strictly","inclusively"): rows.append((day,di,rule,tm))
f.outline("Seek a clock pattern over midnight, a year end and a leap day",['Given the date "<date>"','When I seek <direction> <rule> at "<time>"',"Then the date ?found"],["date","direction","rule","time"],rows,seekt,note="A star leaves a leading clock field open.")
F.append(f)
# ---- 6 field updates
f=Feature(FAM,"field-updates","Replace one field of a date","A replacement never rolls over: the new combination must exist.","CAL-SET")
rows=[("2040-01-31 10:20:30",a,b) for a,b in (("month",2),("month",3),("month",4),("month",12),("month",0),("month",13),("day",31),("day",32),("day",0),("day",1),("hour",23),("hour",24),("hour",0),("hour",-1),("minute",59),("minute",60),("minute",0),("second",59),("second",60),("second",0),("year",1),("year",9999),("year",0),("year",10000))]+\
 [("2040-02-29 10:20:30",a,b) for a,b in (("year",2039),("year",2044),("year",2100),("year",2400),("year",1900),("year",2000),("day",30),("day",28),("month",4),("month",1))]+[("2040-12-31 23:59:59","month",11),("2040-12-31 23:59:59","month",10),("2039-02-28 00:00:00","day",29)]
def upd(r):
    t=D.datetime.fromisoformat(r["date"])
    try: return t.replace(**{r["field"]:int(r["value"])}).isoformat(" ")
    except ValueError: return "refused"
f.outline("Replace a field with a value at its limit",['Given the date "<date>"','When I set the <field> to "<value>"',"Then the request ?result"],["date","field","value"],rows,upd)
f.outline("Replace the whole clock",['Given the date "2040-02-29 10:20:30"','When I set the time to "<time>"',"Then the request ?result"],["time"],[("00:00:00",),("23:59:59",),("24:00:00",),("24:00:01",),("23:59:60",),("12:60:00",)],lambda r:{"00:00:00":"2040-02-29 00:00:00","23:59:59":"2040-02-29 23:59:59"}.get(r["time"],"refused"),reason="A date text reads hour 24 as the next midnight.")
for t,val in (("a month without that day","month to \"2\""),("an hour past the day","hour to \"25\"")):
    f.script(f"The date after setting {t}, then a repair",['Given the date "2040-01-31 10:20:30"',f"When I set the {val}","Then the date ?","Then the date in universal time ?",'When I set the day to "15"',"Then the date ?",'When I read the date "2041-03-04 05:06:07"',"Then the date ?",'When I set the day to "31"',"Then the date ?"],tags="@suspected-bug")
f.script("A failed reading and then a good one",['Given the date "2040-01-31 10:20:30"','When I read the date "2040-02-30"',"Then the request ?","Then the date ?",'When I set the day to "1"',"Then the request ?",'When I seek forward strictly to Monday',"Then the request ?",'When I read the date "2040-02-29"',"Then the date ?","Then the date in universal time ?"])
f.script("Month and day are replaced in the order that keeps each step real",['Given the date "2040-01-31 00:00:00"','When I set the day to "29"','When I set the month to "2"',"Then the date ?",'When I read the date "2040-01-31 00:00:00"','When I set the day to "1"','When I set the month to "4"','When I set the day to "30"',"Then the date ?"])
f.outline("Replace a field so that the clock falls in or beside a skipped hour",['Given the clock is "2040-02-28 10:20:30 America/New_York"','Given the date "<date>"','When I set the <field> to "<value>"',"Then the request ?result"],["date","field","value"],[("2040-03-10 02:30:00","day",11),("2040-03-11 01:30:00","hour",2),("2040-03-11 01:30:00","hour",3),("2040-02-11 02:30:00","month",3),("2041-03-11 02:30:00","year",2040),("2040-03-11 01:59:59","hour",1),("2040-03-11 03:00:00","hour",1)],
 lambda r:"refused" if D.datetime.fromisoformat(r["date"]).replace(**{r["field"]:int(r["value"])}).strftime("%m-%d %H")=="03-11 02" else D.datetime.fromisoformat(r["date"]).replace(**{r["field"]:int(r["value"])}).isoformat(" "))
rows=[]
for k in ("daylight","standard"):
    for fi,v in (("hour",1),("minute",59),("day",4)): 
        rows.append(({"hour":"2040-11-04 03:30:00","minute":"2040-11-04 01:30:00","day":"2040-11-03 01:30:00"}[fi],fi,v,k))
f.outline("Choose the side of a repeated hour while replacing a field",['Given the clock is "2040-02-28 10:20:30 America/New_York"','Given the date "<date>"','When I set the <field> to "<value>" in <kind> time',"Then the date with its zone ?result"],["date","field","value","kind"],rows,
 lambda r:D.datetime.fromisoformat(r["date"]).replace(**{r["field"]:int(r["value"])}).isoformat(" ")+(" EDT -0400" if r["kind"]=="daylight" else " EST -0500"))
F.append(f)
if __name__=="__main__":
    for f in F: f.build().emit().report()
