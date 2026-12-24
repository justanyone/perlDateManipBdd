from engine import Feature
import datetime as D, calendar as C, re, sys
from arith_gen import fields, clamp, fmt
FAM="edge-business"; P=D.datetime.fromisoformat; DAY=D.timedelta(1); DN=list(C.day_name)
def iso(t): return t.isoformat(" ")
class Cal:
    def __init__(s,hol=(),week="Monday-Friday",hours="09:00-17:00",allday=False):
        s.h={D.date.fromisoformat(x) for x in hol} if not callable(hol) else hol; a,b=week.split("-"); s.a,s.b=DN.index(a),DN.index(b)
        def sec(x): p=list(map(int,x.split(":")))+[0,0]; return p[0]*3600+p[1]*60+p[2]
        s.o,s.c=(0,86400) if allday else map(sec,hours.split("-")); s.L=s.c-s.o
    def off(s,d): return s.h(d) if callable(s.h) else d in s.h
    def day(s,t): d=t.date() if isinstance(t,D.datetime) else t; return s.a<=d.weekday()<=s.b and not s.off(d)
    def sec(s,t): return t.hour*3600+t.minute*60+t.second
    def work(s,t,clock): return s.day(t) and (not clock or s.o<=s.sec(t)<=s.c)
    def at(s,d,x): return D.datetime.combine(d,D.time())+D.timedelta(seconds=x)
    def snap(s,t,clock):
        if clock:
            if s.day(t) and s.sec(t)<s.o: return s.at(t.date(),s.o)
            if s.work(t,True): return t
            d=t.date()+DAY
            while not s.day(d): d+=DAY
            return s.at(d,s.o)
        while not s.day(t): t+=DAY
        return t
    def step(s,t,n,clock=False):
        t=s.snap(t,clock); g=DAY if n>0 else -DAY
        for _ in range(abs(n)):
            t+=g
            while not s.day(t): t+=g
        return t
    def nearest(s,t,later):
        for k in range(0,400):
            for g in ((1,-1) if later else (-1,1)):
                if s.day(t+g*k*DAY): return t+g*k*DAY
    def add(s,t,f,sg=1):
        """walk along working time: every working day holds the seconds from opening to closing"""
        if f[0] or f[1]: t=clamp(t,sg*(f[0]*12+f[1]))
        if f[2]: t+=D.timedelta(7*sg*f[2])
        t=s.snap(t,True)
        n=sg*(f[3]*s.L+f[4]*3600+f[5]*60+f[6])
        if n==0: return t
        d=t.date(); x=s.sec(t)-s.o+n
        while x>=s.L:
            x-=s.L; d+=DAY
            while not s.day(d): d+=DAY
        while x<0:
            x+=s.L; d-=DAY
            while not s.day(d): d-=DAY
        return s.at(d,s.o+x)
    def diff(s,a,b):
        a,b=s.snap(a,True),s.snap(b,True); sg=1
        if a>b: a,b,sg=b,a,-1
        n=0; d=a.date()
        while d<b.date():
            d+=DAY
            if s.day(d): n+=1
        x=(n*s.L+s.sec(b)-s.sec(a))*sg; return x
def bfmt(cal,x,w=0,ym=0):
    """days of working length; weeks and months stand apart"""
    sg=-1 if x<0 else 1; t=abs(x); d,t=divmod(t,cal.L); parts=[w and abs(w) or 0]
    return ym,w,sg*d,sg*t
def same(c,a,b):
    n=lambda t: c.step(c.at(t.date(),c.o),1) if c.sec(t)==c.c else t
    return n(a)==n(b)
HB=["2039-12-23","2039-12-26","2039-12-27","2040-01-02"]; HB_=", ".join(HB)
F=[]
f=Feature(FAM,"workday-steps","Step over closures that join weekends and a year end","""Work week Monday to Friday, 09:00 to 17:00. Closed on 2039-12-23, 12-26, 12-27 and
2040-01-02, so the work stops from Thursday evening to Wednesday morning, and again
over the new year. A start on a closed day first moves forward to a working day.""","BUS-STP")
cal=Cal(HB)
GH=f'Given the holidays are "{HB_}"'
rows=[(t,di,n,"checking" if ck else "ignoring") for t in ("2039-12-22 12:00:00","2039-12-22 17:00:00","2039-12-22 17:00:01","2039-12-23 08:00:00","2039-12-25 12:00:00","2039-12-28 08:59:59","2039-12-31 23:59:59","2040-01-03 09:00:00") for di in("forward","back") for n in (0,1,4) for ck in (0,1)]
f.outline("Step a number of workdays, the clock ignored",[GH,'Given the date "<date>"',"When I step <direction> <count> workdays","Then the date ?result"],["date","direction","count"],[r[:3] for r in rows if r[3]=="ignoring"],lambda r:iso(cal.step(P(r["date"]),int(r["count"])*(1 if r["direction"]=="forward" else -1))))
f.outline("Step a number of workdays, the clock checked",[GH,'Given the date "<date>"',"When I step <direction> <count> workdays checking the clock","Then the date ?result"],["date","direction","count"],[r[:3] for r in rows if r[3]!="ignoring"],lambda r:iso(cal.step(P(r["date"]),int(r["count"])*(1 if r["direction"]=="forward" else -1),True)))
rows=[(f"{d} 13:00:00",p) for d in ("2039-12-22","2039-12-23","2039-12-24","2039-12-25","2039-12-26","2039-12-27","2039-12-28","2039-12-31","2040-01-01","2040-01-02") for p in("earlier","later")]
f.outline("The nearest workday from inside a closure",[GH,'Given the date "<date>"',"When I go to the nearest workday preferring the <side> side","Then the date ?result"],["date","side"],rows,lambda r:iso(cal.nearest(P(r["date"]),r["side"]=="later")))
rows=[("2040-06-08, 2040-06-11",d,p) for d in("2040-06-09","2040-06-10") for p in("earlier","later")]+[("2040-06-08, 2040-06-11, 2040-06-12",d,p) for d in("2040-06-09","2040-06-10") for p in("earlier","later")]+[("2040-06-06",d,p) for d in("2040-06-06",) for p in("earlier","later")]+[("2040-06-05, 2040-06-06, 2040-06-07",d,p) for d in("2040-06-05","2040-06-06","2040-06-07") for p in("earlier","later")]
f.outline("The tie between two workdays at equal distance",['Given the holidays are "<closed>"','Given the date "<date> 13:00:00"',"When I go to the nearest workday preferring the <side> side","Then the date ?result"],["closed","date","side"],rows,lambda r:iso(Cal(r["closed"].split(", ")).nearest(P(r["date"]+" 13:00:00"),r["side"]=="later")))
rows=[(t,) for t in ("2039-12-22 08:59:59","2039-12-22 09:00:00","2039-12-22 17:00:00","2039-12-22 17:00:01","2039-12-23 12:00:00","2039-12-24 12:00:00","2039-12-28 00:00:00","2039-12-28 23:59:59","2040-01-02 09:00:00","2039-12-30 16:59:59")]
f.outline("Tell whether a moment is working time",[GH,'Given the date "<date>"',"Then the date as a workday ?day","Then the date as a workday with its clock ?moment"],["date"],rows,lambda r:{"day":"yes" if cal.work(P(r["date"]),0) else "no","moment":"yes" if cal.work(P(r["date"]),1) else "no"})
F.append(f)
f=Feature(FAM,"working-time-sums","Add and subtract working time over closures","""Working time runs only from opening to closing. The closing instant of one day and the
opening instant of the next working day are one point; the later form is given.
Work week Monday to Friday, 09:00 to 17:00; the closures are those of the workday steps.""","BUS-SUM")
IV=["1 business hour","8 business hours","9 business hours","16 business hours","1 business day","1 business day 1 hour","5 business days","1 business week","1 business month","0 business days","1 business second","-1 business hour","-8 business hours","-1 business day","-1 business week","-5 business days 1 hour","30 business hours 90 minutes"]
rows=[(t,i) for t in ("2039-12-22 09:00:00","2039-12-22 16:30:00","2039-12-22 17:00:00","2039-12-24 12:00:00","2039-12-28 09:00:00","2039-12-28 07:00:00") for i in IV]
f.outline("Add working time",[GH,'Given the date "<date>"','When I add "<interval>"',"Then the date ?result"],["date","interval"],rows,lambda r:iso(cal.add(P(r["date"]),fields(r["interval"]))),reason="By the rule above a sum that ends at closing time moves on to the next opening; this start stays at closing time.")
rows=[(t,i) for t in ("2040-01-03 09:00:00","2040-01-03 09:30:00","2040-01-01 12:00:00","2039-12-28 10:00:00") for i in ("1 business hour","8 business hours","1 business day","1 business week","1 business month","-1 business hour","3 business days 7 hours","1 business second","1 business year")]
f.outline("Subtract working time",[GH,'Given the date "<date>"','When I subtract "<interval>"',"Then the date ?result"],["date","interval"],rows,lambda r:iso(cal.add(P(r["date"]),fields(r["interval"]),-1)))
rows=[(w,h,d,i) for w,h,d in (("Monday-Saturday","09:00-17:00","2040-06-08 16:00:00"),("Monday-Sunday","09:00-17:00","2040-06-08 16:00:00"),("Tuesday-Saturday","09:00-17:00","2040-06-09 16:00:00"),("Wednesday-Thursday","09:00-17:00","2040-06-07 16:00:00"),("Monday-Friday","08:30-12:45","2040-06-08 12:00:00"),("Monday-Friday","09:00:30-09:00:40","2040-06-08 09:00:35"),("Monday-Friday","00:00-12:00","2040-06-08 11:00:00"),("Monday-Friday","12:00-23:59","2040-06-08 23:00:00")) for i in ("1 business hour","1 business day","2 business days","1 business week","-1 business hour","-1 business day","9 business hours","5 business seconds")]
f.outline("Other weeks and other hours",['Given the work week is "<week>"','Given the work hours is "<hours>"','Given the date "<date>"','When I add "<interval>"',"Then the date ?result"],["week","hours","date","interval"],rows,lambda r:iso(Cal((),r["week"],r["hours"]).add(P(r["date"]),fields(r["interval"]))))
rows=[(t,i) for t in ("2040-06-08 23:30:00","2040-06-09 12:00:00","2040-06-11 00:00:00") for i in ("1 business hour","24 business hours","1 business day","-1 business hour","-24 business hours","-1 business second","0 business hours","1 business week")]
f.outline("Work around the clock",['Given the all-day work is "yes"','Given the date "<date>"','When I add "<interval>"',"Then the date ?result"],["date","interval"],rows,lambda r:iso(Cal((),allday=True).add(P(r["date"]),fields(r["interval"]))))
rows=[(z,t,i) for z,t in (("America/New_York","2040-03-10 23:00:00"),("America/New_York","2040-03-11 01:30:00"),("America/New_York","2040-11-04 00:30:00"),("America/New_York","2040-11-04 02:30:00")) for i in ("1 business hour","2 business hours","1 business day","-1 business hour","3 business hours")]
def bdst(r):
    # working time ignores clock changes, so the plain clock moves; a skipped clock is refused an expectation
    t=Cal((),"Monday-Sunday",allday=True).add(P(r["date"]),fields(r["interval"])); return None if iso(t)[:13]=="2040-03-11 02" else iso(t)
f.outline("Work around the clock and on Sundays over a clock change",['Given the all-day work is "yes"','Given the work week is "Monday-Sunday"','Given the date "<date> <zone>"','When I add "<interval>"',"Then the date ?result"],["zone","date","interval"],rows,bdst,note="Working time leaves clock changes out of account.")
f.outline("Find the working moment from which an interval leads to the given one",[GH,'Given the date "<date>"','When I find the date that reaches it by adding "<interval>"',"Then the request ?start"],["date","interval"],[(t,i) for t in ("2039-12-28 09:00:00","2039-12-28 10:00:00","2039-12-22 17:00:00","2040-01-02 12:00:00","2040-01-03 09:00:00") for i in ("1 business hour","1 business day","1 business week","1 business month","-1 business day","1 business week 1 hour")],
 lambda r:r["_got"]["start"][1] if r["_got"]["start"][0]=="V" and same(cal,cal.add(P(r["_got"]["start"][1]),fields(r["interval"])),P(r["date"])) else None if r["_got"]["start"][0]!="V" else "a date that leads there",note="Refused means that the search found no start.",reason="Adding the interval to the answer does not lead back.")
F.append(f)
f=Feature(FAM,"working-time-differences","Measure working time between two dates","The closures are those of the workday steps; 8 hours of work make a day.","BUS-DIF")
def bd(c,a,b):
    x=c.diff(a,b); L=c.L; sg="-" if x<0 else ""; d,t=divmod(abs(x),L); p=[d,t//3600,t//60%60,t%60]; o=[]; done=sg==""
    for v in p:
        if v and not done: o.append("-"+str(v)); done=True
        else: o.append(str(v))
    return "0:0:0:"+":".join(o)
pts=[("2039-12-22 09:00:00","2039-12-22 17:00:00"),("2039-12-22 16:00:00","2039-12-28 10:00:00"),("2039-12-22 17:00:00","2039-12-28 09:00:00"),("2039-12-23 00:00:00","2039-12-27 23:59:59"),("2039-12-24 12:00:00","2039-12-31 12:00:00"),("2039-12-28 08:00:00","2039-12-28 18:00:00"),("2039-12-30 16:59:59","2040-01-03 09:00:01"),("2039-12-01 09:00:00","2040-02-01 09:00:00"),("2039-12-22 12:00:00","2039-12-22 12:00:00"),("2039-12-29 10:00:00","2039-12-30 09:00:00"),("2039-12-22 09:00:00","2039-12-28 17:00:00"),("2039-12-25 12:00:00","2039-12-26 12:00:00")]
rows=pts+[(b,a) for a,b in pts if a!=b]
f.outline("The working time between two moments",[GH,'Given the date "<from>"','Given the second date "<to>"',"Then the business difference from the date to the second date ?worked"],["from","to"],rows,lambda r:bd(cal,P(r["from"]),P(r["to"])))
rows=[(a,b,m) for a,b in pts+[(b,a) for a,b in pts[:5]] for m in ("business","bsemi","bapprox")]
f.outline("A working-time difference leads from the first date to the second",[GH,'Given the date "<from>"','Given the second date "<to>"',"When I keep the <mode> difference to the second date as the interval","When I add the interval to the date","Then the date ?end"],["from","to","mode"],rows,
 lambda r:r["_got"]["end"][1] if same(cal,P(r["_got"]["end"][1]),cal.snap(P(r["to"]),True)) else iso(cal.snap(P(r["to"]),True)),note="An end at closing time or outside working time stands for the next opening, and the other way round.",reason="The sum was expected to end at the second date or at the next opening after it.")
rows=[(w,h,a,b) for w,h in (("Monday-Saturday","09:00-17:00"),("Monday-Sunday","00:00-12:00"),("Tuesday-Thursday","08:30-12:45")) for a,b in (("2040-06-01 10:00:00","2040-06-11 11:00:00"),("2040-06-11 11:00:00","2040-06-01 10:00:00"),("2040-06-09 12:30:00","2040-06-10 09:15:00"),("2040-02-28 10:00:00","2040-03-01 10:00:00"))]
f.outline("Differences under other weeks and hours",['Given the work week is "<week>"','Given the work hours is "<hours>"','Given the date "<from>"','Given the second date "<to>"',"Then the business difference from the date to the second date ?worked"],["week","hours","from","to"],rows,lambda r:bd(Cal((),r["week"],r["hours"]),P(r["from"]),P(r["to"])))
rows=[(a,b) for a,b in (("2040-06-08 00:00:00","2040-06-11 00:00:00"),("2040-06-08 23:59:59","2040-06-11 00:00:01"),("2040-06-09 00:00:00","2040-06-10 23:59:59"),("2040-06-11 00:00:01","2040-06-08 23:59:59"))]
f.outline("Differences when the work never stops on a workday",['Given the all-day work is "yes"','Given the date "<from>"','Given the second date "<to>"',"Then the business difference from the date to the second date ?worked"],["from","to"],rows,lambda r:bd(Cal((),allday=True),P(r["from"]),P(r["to"])))
F.append(f)
# holidays
f=Feature(FAM,"holiday-rules","Holidays that move, meet, cross years or do not exist","""Rules use the recurrence notation. DWD moves to the nearest workday, NWD to the next
one, PWD to the one before; earlier definitions already count as closed days.""","BUS-HOL")
def observe(d,closed,rule):
    c=Cal([x.isoformat() for x in closed]); t=D.datetime.combine(d,D.time())
    return {"DWD":lambda:c.nearest(t,False),"NWD":lambda:c.snap(t,False),"PWD":lambda:next(t-k*DAY for k in range(30) if c.day(t-k*DAY))}[rule]().date()
def nthw(y,m,n,w):
    l=[x for x in range(1,C.monthrange(y,m)[1]+1) if C.weekday(y,m,x)==w]; return D.date(y,m,l[n-1 if n>0 else n])
def easter(y):
    a=y%19;b,c=divmod(y,100);d,e=divmod(b,4);g=(8*b+13)//25;h=(19*a+b-d-g+15)%30;i,k=divmod(c,4);l=(32+2*e+2*i-h-k)%7;m=(a+11*h+22*l)//451;q=h+l-7*m+114
    return D.date(y,q//31,q%31+1)
HR=[("1*1:0:1:0:0:0*DWD","New Year"),("1*1:3:1:0:0:0","Third Monday"),("1*5:-1:1:0:0:0","Last Monday"),("1*7:0:4:0:0:0*DWD","Summer Day"),("1*11:4:4:0:0:0","Fourth Thursday"),("1*11:4:4:0:0:0*FD1","Day After"),("1*12:0:25:0:0:0*DWD","Winter Day")]
def us(y,ny=True):
    o={}
    def put(d,n): o.setdefault(d,[]).append(n)
    # definitions are observed in order, with the closed days so far; the moved new year of the next year may fall in this one
    for k in (y-1,y,y+1):
        cl=[]
        def ob(d,n,rule=None):
            if rule: d=observe(d,cl,rule)
            cl.append(d)
            if d.year==y: put(d,n)
        ob(D.date(k,1,1),"New Year","DWD");ob(nthw(k,1,3,0),"Third Monday");ob(nthw(k,5,-1,0),"Last Monday");ob(D.date(k,7,4),"Summer Day","DWD");ob(nthw(k,11,4,3),"Fourth Thursday");ob(nthw(k,11,4,3)+DAY,"Day After");ob(D.date(k,12,25),"Winter Day","DWD")
    return "; ".join(f"{d} {'+'.join(n)}" for d,n in sorted(o.items()))
f.outline("A full set of moving holidays, year by year",[("holidays",HR),"Then the list of holidays in <year> ?holidays"],["year"],[(y,) for y in (2021,2022,2023,2026,2027,2028,2033,2039,2040,2100)],lambda r:us(int(r["year"])),note="A new year's day on a Saturday is kept on the last Friday of the old year.")
ER=[("1*4:0:1:0:0:0*EASTER,PD5","Good Friday"),("1*4:0:1:0:0:0*EASTER","Easter"),("1*4:0:1:0:0:0*EASTER,FD1","Easter Monday"),("1*4:0:1:0:0:0*EASTER,FD39","Ascension"),("1*4:0:1:0:0:0*EASTER,FD50","Whit Monday")]
f.outline("Holidays counted from Easter",[("holidays",ER),"Then the list of holidays in <year> ?holidays"],["year"],[(y,) for y in (2008,2011,2038,2040,1818,1943,2285,2000)],lambda r:"; ".join(f"{easter(int(r['year']))+D.timedelta(k)} {n}" for k,n in ((-2,"Good Friday"),(0,"Easter"),(1,"Easter Monday"),(39,"Ascension"),(50,"Whit Monday"))))
BX=[("1*12:0:25:0:0:0*NWD","First Day"),("1*12:0:25:0:0:0*NWD","Second Day"),("1*12:0:25:0:0:0*NWD","Third Day")]
def bx(r):
    y=int(r["year"]);cl=[];o=[]
    for n in ("First Day","Second Day","Third Day"): d=observe(D.date(y,12,25),cl,"NWD");cl.append(d);o.append(f"{d} {n}")
    return "; ".join(o)
f.outline("The same rule three times pushes each holiday past the one before",[("holidays",BX),"Then the list of holidays in <year> ?holidays"],["year"],[(y,) for y in (2037,2038,2039,2040,2041,2042,2043)],bx)
f.outline("A holiday that some years do not have",[("holidays",[("Feb 29","Leap Day"),("1*0:53:1:0:0:0","Monday 53"),("1*2:5:3:0:0:0","Fifth Wednesday"),("1*0:0:366:0:0:0","Day 366")]),"Then the list of holidays in <year> ?holidays"],["year"],[(y,) for y in (2039,2040,2041,2044,2068,2096,2100,2000,2001)])
f.outline("One holiday name with one definition per case",[("holidays",[("1*6:0:19:0:0:0*IW6","Day Off"),("1*6:0:19:0:0:0*IW7,FD1","Day Off"),("1*6:0:19:0:0:0*IBD","Day Off")]),"Then the list of holidays in <year> ?holidays"],["year"],[(y,) for y in range(2039,2046)],
 lambda r:(lambda d:f"{d+DAY if d.weekday()==6 else d} Day Off")(D.date(int(r["year"]),6,19)),note="A Saturday stays, a Sunday moves to Monday.")
f.outline("Several names on one day",[("holidays",[("2040-05-01","First"),("May 1","Second"),("1*5:0:1:0:0:0","Third"),("2040-05-01","First")]),'Given the date "<date>"',"Then the list of holiday names on the date ?names"],["date"],[("2040-05-01 00:00:00",),("2040-05-01 23:59:59",),("2040-05-02 00:00:00",),("2041-05-01 12:00:00",),("2039-05-01 12:00:00",)])
f.outline("Work Sunday to Thursday through a weekly holiday",['Given the work week is "Monday-Sunday"','Given the holidays are "0:0:1*5,6:0:0:0"','Given the date "<date>"','When I add "<interval>"',"Then the date ?result"],["date","interval"],[(t,i) for t in ("2040-06-07 16:00:00","2040-06-08 12:00:00","2040-06-10 09:00:00","2039-12-29 16:00:00") for i in ("1 business hour","2 business hours","1 business day","-1 business hour","-1 business day","5 business days")],
 lambda r:iso(Cal(lambda d:d.weekday() in(4,5),"Monday-Sunday").add(P(r["date"]),fields(r["interval"]))))
f.outline("A holiday on a weekend or beside the range changes no working time",['Given the holidays are "<closed>"','Given the date "2040-06-08 16:00:00"','When I add "2 business hours"',"Then the date ?result"],["closed"],[(x,) for x in ("none","2040-06-09","2040-06-10","2040-06-07","2040-06-12","2040-06-11","2040-06-09, 2040-06-10, 2040-06-11")],lambda r:iso(Cal([] if r["closed"]=="none" else r["closed"].split(", ")).add(P("2040-06-08 16:00:00"),[0,0,0,0,2,0,0])))
for what,act in (("add a day of work",'When I add "1 business day"'),("step one workday","When I step forward 1 workdays"),("look for the nearest workday","When I go to the nearest workday")):
    f.outline(f"When every day is a holiday it is impossible to {what}",['Given the holidays are "<rule>"','Given the date "2040-06-08 16:00:00"',act,"Then the request ?result"],["rule"],[("0:0:0:1*0:0:0",),("1*1-12:0:1-31:0:0:0",)],lambda r:"refused",note="No workday exists, so the request cannot have an answer.")
f.script("Holidays defined after the holidays were first used",['Given the date "2040-06-08 16:00:00"','When I add "2 business hours"',"Then the date ?",'When I define the holidays "2040-06-11"','When I read the date "2040-06-08 16:00:00"','When I add "2 business hours"',"Then the date ?","Then the list of holidays in 2040 ?"],tags="@suspected-bug",note="The new holiday has no effect, although it was accepted.")
f.script("Holidays forgotten and then defined anew",['Given the holidays are "2040-06-11"','Given the date "2040-06-08 16:00:00"','When I add "2 business hours"',"Then the date ?",'When I change the forget holidays setting to "yes"','When I define the holidays "2040-06-12"','When I read the date "2040-06-08 16:00:00"','When I add "2 business hours"',"Then the date ?",'When I add "1 business day"',"Then the date ?","Then the list of holidays in 2040 ?"])
f.script("Two lists of holidays defined before the first use",['When I define the holidays "2040-06-11"','When I define the holidays "2040-06-12"',"Then the list of holidays in 2040 ?"])
f.script("Forgotten holidays count as workdays again",['Given the holidays are "2040-06-11, 2040-06-12"','Given the date "2040-06-08 16:00:00"','When I add "1 business day"',"Then the date ?",'When I change the forget holidays setting to "yes"','When I read the date "2040-06-08 16:00:00"','When I add "1 business day"',"Then the date ?","Then the list of holidays in 2040 ?"])
f.script("A date text that is no date does not disturb the holidays",['Given the holidays are "2040-06-11"','When I read the date "2040-06-31"',"Then the request ?",'When I step forward 1 workdays',"Then the request ?",'When I read the date "2040-06-08 16:00:00"','When I step forward 1 workdays',"Then the date ?"])
f.script("New work hours apply to dates read before",['Given the date "2040-06-08 16:00:00"','When I change the work hours setting to "08:00-16:30"','When I add "1 business hour"',"Then the date ?",'When I change the all-day work setting to "yes"','When I add "1 business hour"',"Then the date ?",'When I change the work week setting to "Monday-Sunday"','When I read the date "2040-06-08 23:30:00"','When I add "1 business hour"',"Then the date ?"])
f.script("New work hours change the length of an interval in days",['Given the interval "10 business hours"',"Then the interval ?",'When I change the work hours setting to "09:00-14:00"',"Then the interval ?",'When I read the date "2040-06-08 09:00:00"','When I add the interval to the date',"Then the date ?",'When I add "10 business hours"',"Then the interval ?"])
F.append(f)
# events
f=Feature(FAM,"events","Events at the edges of days, years and each other","""An event with one date and a clock lasts an hour; a bare day lasts the day. The range
asked for includes both of its ends.""","BUS-EVT")
EV=[("2040-02-29","Leap"),("2040-02-28 23:30:00","Late"),("2040-02-28 22:00:00 ; 2040-03-01 02:00:00","Night"),("2040-12-31 ; 2041-01-01","Turn"),("2040-06-01 10:00:00 ; 2:00:00","Morning"),("2040-06-01 12:00:00 ; 1:00:00","Noon"),("2040-06-01 11:00:00 ; 2040-06-01 11:30:00","Inside"),("2040-06-01 10:00:00 ; 2:00:00","Twin"),("2040-07-01 09:00:00 ; 2040-07-01 09:00:00","Instant"),("1*8:0:1:9:0:0 ; 30:00:00","Yearly"),("Sep 10","Bare")]
EV[4:6]=[("2040-06-01 10:00:00 ; 2:00:00","Clocklike"),("2040-06-01 10:00:00 ; 2 hours","Morning"),("2040-06-01 12:00:00 ; +1:00:00","Noon")]
EV[EV.index(("2040-06-01 10:00:00 ; 2:00:00","Twin"))]=("2040-06-01 10:00:00 ; 120 minutes","Twin")
S1=D.timedelta(seconds=1)
def span(a,b): return P(a),P(b)
TRUE=[span("2040-02-29 00:00:00","2040-02-29 23:59:59")+("Leap",),span("2040-02-28 23:30:00","2040-02-29 00:29:59")+("Late",),span("2040-02-28 22:00:00","2040-03-01 02:00:00")+("Night",),span("2040-12-31 00:00:00","2041-01-01 23:59:59")+("Turn",),
 span("2040-06-01 10:00:00","2040-06-01 11:59:59")+("Clocklike",),span("2040-06-01 10:00:00","2040-06-01 11:59:59")+("Morning",),span("2040-06-01 12:00:00","2040-06-01 12:59:59")+("Noon",),span("2040-06-01 11:00:00","2040-06-01 11:30:00")+("Inside",),span("2040-06-01 10:00:00","2040-06-01 11:59:59")+("Twin",),span("2040-07-01 09:00:00","2040-07-01 09:00:00")+("Instant",)]
for y in (2039,2040,2041): TRUE+=[span(f"{y}-08-01 09:00:00",f"{y}-08-02 14:59:59")+("Yearly",),span(f"{y}-09-10 00:00:00",f"{y}-09-10 23:59:59")+("Bare",)]
def evs(a,b):
    l=sorted(e for e in TRUE if e[0]<=b and e[1]>=a); return "; ".join(f"{iso(x)} to {iso(y)} {n}" for x,y,n in l) or "none"
def chg(a,b):
    p=sorted({a}|{x for x,_,_ in TRUE if a<=x<=b}|{y+S1 for _,y,_ in TRUE if a<=y+S1<=b}); o=[];last=None
    for t in p:
        n=sorted(z for x,y,z in TRUE if x<=t<=y)
        if n!=last: o.append(f"{iso(t)} {'+'.join(n) or '-'}"); last=n
    return "none" if len(o)==1 and o[0].endswith(" -") else "; ".join(o)
RS="The reference takes 2:00:00 after a date as a clock time and drops the event, and it finds a repeated event only from its first day."
AT=[(t,) for t in ("2040-02-28 21:59:59","2040-02-28 22:00:00","2040-02-28 23:59:59","2040-02-29 00:00:00","2040-02-29 00:29:59","2040-02-29 00:30:00","2040-02-29 23:59:59","2040-03-01 02:00:00","2040-03-01 02:00:01","2040-12-31 00:00:00","2041-01-01 23:59:59","2041-01-02 00:00:00","2040-06-01 09:59:59","2040-06-01 10:00:00","2040-06-01 11:00:00","2040-06-01 11:30:00","2040-06-01 11:30:01","2040-06-01 11:59:59","2040-06-01 12:00:00","2040-06-01 12:59:59","2040-06-01 13:00:00","2040-07-01 09:00:00","2040-08-01 08:59:59","2040-08-01 09:00:00","2040-08-02 14:59:59","2040-08-02 15:00:00","2041-08-01 09:00:00","2040-09-10 12:00:00","2041-09-10 12:00:00")]
f.outline("The events running at an instant",[("events",EV),'Given the date "<date>"',"Then the list of events at that instant ?events"],["date"],AT,lambda r:evs(P(r["date"]),P(r["date"])),reason=RS)
f.outline("The events touching a day",[("events",EV),'Given the date "<date> 12:00:00"',"Then the list of events during that day ?events","Then the list of event changes during that day ?changes"],["date"],[(x,) for x in ("2040-02-27","2040-02-28","2040-02-29","2040-03-01","2040-06-01","2040-07-01","2040-08-01","2040-08-02","2040-12-31","2041-01-01","2040-09-10")],lambda r:{"events":evs(P(r["date"]+" 00:00:00"),P(r["date"]+" 23:59:59")),"changes":chg(P(r["date"]+" 00:00:00"),P(r["date"]+" 23:59:59"))},reason=RS)
f.outline("The events touching a range",[("events",EV),'Given the date "<from>"','Given the second date "<to>"',"Then the list of events up to the second date ?events","Then the list of event changes up to the second date ?changes"],["from","to"],[("2040-02-28 23:59:59","2040-02-29 00:00:00"),("2040-03-01 02:00:00","2040-03-01 02:00:00"),("2040-06-01 11:30:00","2040-06-01 12:00:00"),("2040-06-01 13:00:00","2040-06-30 00:00:00"),("2040-12-31 23:59:59","2041-01-01 00:00:00"),("2040-02-01 00:00:00","2040-05-31 23:59:59"),("2040-06-30 00:00:00","2040-07-31 00:00:00"),("2040-08-01 12:00:00","2040-08-03 00:00:00"),("2040-08-02 12:00:00","2040-08-03 00:00:00"),("2040-08-02 15:00:00","2041-08-01 09:00:00"),("2040-06-02 00:00:00","2040-05-31 00:00:00")],lambda r:{"events":evs(*sorted((P(r["from"]),P(r["to"])))),"changes":chg(*sorted((P(r["from"]),P(r["to"]))))},reason=RS)
f.script("The clock of the session after a list of events",[("events",[("2040-06-08","Fair")]),'Given the clock is "2040-02-28 10:20:30 Etc/UTC"','When I read the date "now"',"Then the date ?",'When I read the date "2040-06-08 12:00:00"',"Then the list of events at that instant ?",'When I read the date "now"',"Then the date ?",'When I read the date "tomorrow"',"Then the date ?"],tags="@suspected-bug",note="Asking for events should leave the present moment alone.")
f.script("The clock of the session after a list of events in another year",[("events",[("2042-06-08","Fair")]),'Given the date "2042-06-08 12:00:00"',"Then the list of events during that day ?",'When I read the date "now"',"Then the date ?",'When I read the date "Mar 1"',"Then the date ?"],tags="@suspected-bug",note="A text without a year takes the year of the present moment.")
f.script("Events do not stop work",[("events",[("2040-06-08 ; 2040-06-12","Fair")]),'Given the date "2040-06-08 16:00:00"',"Then the date as a workday with its clock ?",'When I add "2 business hours"',"Then the date ?","Then the list of events at that instant ?"])
f.script("Forgotten events are gone while holidays stay",[("events",[("2040-06-08","Fair")]),('holidays',[("2040-06-08","Rest")]),'Given the date "2040-06-08 12:00:00"',"Then the list of events at that instant ?",'When I change the forget events setting to "yes"',"Then the list of events at that instant ?","Then the list of holiday names on the date ?"])
F.append(f)
if __name__=="__main__":
    for f in F[int((sys.argv+["0"])[1]):]: f.build().emit().report(12,130)
