from engine import Feature
import datetime as D, calendar as C, itertools, sys
from zoneinfo import ZoneInfo
FAM="edge-recurrence"; DAY=D.timedelta(1); MIN=D.date(1,1,1)
def P(s): return D.datetime.fromisoformat(s if " " in s else s+" 00:00:00")
def iso(t): return t.isoformat(" ")
def show(l): return "; ".join(map(iso,l)) or "none"
def easter(y):
    a=y%19;b,c=divmod(y,100);d,e=divmod(b,4);g=(8*b+13)//25;h=(19*a+b-d-g+15)%30;i,k=divmod(c,4);l=(32+2*e+2*i-h-k)%7;m=(a+11*h+22*l)//451;q=h+l-7*m+114
    return D.date(y,q//31,q%31+1)
def vals(t):
    o=[]
    for p in t.split(","):
        i=p.find("-",1)
        if i>0: o+=range(int(p[:i]),int(p[i+1:])+1)
        else: o.append(int(p))
    return o
def addm(t,n):
    y,m=divmod(t.year*12+t.month-1+n,12); m+=1
    if not 1<=y<=9999: return None
    return t.replace(year=y,month=m,day=min(t.day,C.monthrange(y,m)[1]))
def pick(days,n):   # nth of a list, from either end
    return days[n-1] if 0<n<=len(days) else days[n] if n<0 and -n<=len(days) else None
def week1(y,fd):    # ISO style: the week holding January 4
    j=D.date(y,1,4); return j-D.timedelta((j.isoweekday()-fd)%7)
class Rule:
    def __init__(s,text,anchor=None,fd=1):
        s.fd=fd
        if "*" in text:
            a,b=text.split("*"); L=[int(x) for x in a.split(":")] if a else []; R=[vals(x) for x in b.split(":")]
        else: L=[int(x) for x in text.split(":")];R=[]
        assert len(L)+len(R)==7,text
        s.k=len(L)
        if L and not any(L): L[-1]=1
        s.L=L;s.R=R;s.iv=(L+[0]*7)[:7]; s.anchor=anchor
    def base(s,n):
        t=s.anchor; y,m,w,d,h,mi,x=[v*n for v in s.iv]
        if y or m: t=addm(t,12*y+m)
        try: return t and t+D.timedelta(days=7*w+d,hours=h,minutes=mi,seconds=x)
        except OverflowError: return None
    def slots(s,t):
        """every position of one interval date, None where the position does not exist"""
        k=s.k;R=s.R
        if k==7: return [t]
        if k>=4: days=[t.date()]
        else:
            Y=[t.year] if k else R[0]
            M=[t.month] if (k>=2 and (s.L[1] or not any(s.L[:3]))) else R[1-k] if k<2 else [0]
            if k==2 and s.L[1]: M=[t.month]
            dd=R[3-k]; days=[]
            if k==3 and s.L[2]:
                w0=t.date()-D.timedelta((t.isoweekday()-s.fd)%7)
                days=sorted(w0+D.timedelta(((d or s.fd)-s.fd)%7) for d in dd)
            else:
                W=R[2-k] if k<3 else [0]
                for y in Y:
                    for m in M:
                        a=D.date(y,m or 1,1); n=C.monthrange(y,m)[1] if m else 365+C.isleap(y); al=[a+D.timedelta(i) for i in range(n)]
                        for w in W:
                            for d in dd:
                                if not w: days.append(pick(al,d or 1))
                                elif not m and not d:
                                    f=week1(y,s.fd); cnt=(week1(y+1,s.fd)-f).days//7 if y<9999 else 52
                                    days.append(f+D.timedelta(7*(w-1)) if 0<w<=cnt else f+D.timedelta(7*(cnt+w)) if w<0 and -w<=cnt else None)
                                else: days.append(pick([x for x in al if x.isoweekday()==(d or s.fd)],w))
        if k<=4: tm=itertools.product(*R[-3:])
        elif k==5: tm=[(t.hour,a,b) for a,b in itertools.product(*R)]
        else: tm=[(t.hour,t.minute,a) for a in R[0]]
        tm=list(tm)
        return [d and D.datetime.combine(d,D.time(*x)) for d in days for x in tm]
    def all(s,lo,hi):
        if s.k==0: l=s.slots(None)
        else:
            y,m,w,d,h,mi,x=s.iv; per=y*365.25+m*30.4+7*w+d+h/24+mi/1440+x/86400
            a=int((lo-s.anchor).total_seconds()/86400/per-400/per-3); b=int((hi-s.anchor).total_seconds()/86400/per+400/per+3)
            l=[z for n in range(a,b+1) if (t:=s.base(n)) for z in s.slots(t)]
        return sorted({z for z in l if z})
class Work:
    def __init__(s,hol=()): s.h={D.date.fromisoformat(x) for x in hol}
    def ok(s,t): return t.weekday()<5 and t.date() not in s.h
    def go(s,t,g):
        while not s.ok(t): t+=g*DAY
        return t
    def near(s,t,later):
        for k in range(1,99):
            for g in ((1,-1) if later else (-1,1)):
                if s.ok(t+g*k*DAY): return t+g*k*DAY
def modify(t,mods,W,fd=1,later=False):
    for m in mods.upper().split(","):
        a=m.rstrip("0123456789"); n=int(m[len(a):] or 0); wd=t.isoweekday()
        if a=="PD": t-=D.timedelta((wd-n)%7 or 7)
        elif a=="PT": t-=D.timedelta((wd-n)%7)
        elif a=="ND": t+=D.timedelta((n-wd)%7 or 7)
        elif a=="NT": t+=D.timedelta((n-wd)%7)
        elif a=="WD": t+=D.timedelta((n-fd)%7-(wd-fd)%7)
        elif a=="FD": t+=n*DAY
        elif a=="BD": t-=n*DAY
        elif a in("FW","BW"):
            t=W.go(t,1); g=1 if a=="FW" else -1
            for _ in range(n): t=W.go(t+g*DAY,g)
        elif a in ("CWD","CWN","CWP"): t=W.near(t,{"CWD":later,"CWN":True,"CWP":False}[a])
        elif a=="NWD": t=W.go(t,1)
        elif a=="PWD": t=W.go(t,-1)
        elif a=="DWD": t=t if W.ok(t) else W.near(t,later)
        elif a=="EASTER": t=D.datetime.combine(easter(t.year),t.time())
        elif (a=="IBD" and not W.ok(t)) or (a=="NBD" and W.ok(t)) or (a=="IW" and wd!=n) or (a=="NW" and wd==n): return None
        else: assert a in("IBD","NBD","IW","NW"),m
    return t
def enum(rule,anchor,lo,hi,mods=None,early=False,W=Work(),fd=1,later=False):
    lo,hi=P(lo),P(hi); r=Rule(rule,anchor and P(anchor),fd); pad=D.timedelta(90)
    if early: src=[t for t in r.all(lo,hi) if lo<=t<=hi]
    else: src=r.all(lo-pad if lo.year>1 else lo,hi+pad if hi.year<9999 else hi)
    o=[modify(t,mods,W,fd,later) if mods else t for t in src]; o=[t for t in o if t]
    if not early: o=[t for t in o if lo<=t<=hi]
    return o
F=[]
LIST="Then the list of occurrences ?events"
f=Feature(FAM,"calendar-selections","Selections at the ends of months, years and leap cycles","""Fields are years, months, weeks, days, hours, minutes, seconds. The part before the
asterisk is the step, the part after it selects positions. A position that a month or
a year does not have gives no event.""","REC-SEL")
def sel(r): return show(enum(r["rule"],r["anchor"],r["from"],r["to"]))
G='Given the recurrence "<rule>" anchored at "<anchor>" from "<from>" to "<to>"'
COL=["rule","anchor","from","to"]
Y40=("2040-01-01","2040-12-31 23:59:59"); Y41=("2041-01-01","2041-12-31 23:59:59")
f.outline("Days of the month that some months lack",[G,LIST],COL,[(ru,"2040-01-15",*w) for ru in ("0:1*0:29:0:0:0","0:1*0:30:0:0:0","0:1*0:31:0:0:0","0:1*0:-1:0:0:0","0:1*0:-29:0:0:0","0:1*0:-31:0:0:0","0:1*0:28-31:12:0:0","0:3*0:31:0:0:0","0:1*0:1,-1:0:0:0") for w in (("2039-12-31","2040-05-31"),("2041-01-31","2041-03-31"))],sel)
f.outline("Weekdays counted within a month",[G,LIST],COL,[(ru,"2040-01-15",*Y40) for ru in ("0:1*5:1:0:0:0","0:1*5:7:0:0:0","0:1*-1:5:0:0:0","0:1*-5:3:0:0:0","0:1*-4:6:0:0:0","0:2*1:1:0:0:0","0:1*1,-1:1:0:0:0","1*2:5:1-7:0:0:0","1*2:-5:1-7:0:0:0","1*6,12:1:1,5:0:0:0","0:7*1:4:0:0:0","0:1*2:0:0:0:0")],sel)
f.outline("Days counted within a year",[G,LIST],COL,[(ru,"2036-06-15","2036-01-01","2044-12-31 23:59:59") for ru in ("1*0:0:366:0:0:0","1*0:0:-366:0:0:0","1*0:0:365:0:0:0","1*0:0:-365:0:0:0","1*0:0:60:0:0:0","1*0:0:-306:0:0:0","1*0:0:-1:0:0:0","4*2:0:29:0:0:0","3*2:0:29:0:0:0","1:0*0:59,60,61:0:0:0","1:0:0*-1:0:0:0")]+[("1*2:0:29:0:0:0","2090-01-01","2092-01-01","2108-12-31"),("1*0:0:366:0:0:0","1990-01-01","1996-01-01","2008-12-31")],sel)
f.outline("Weekdays and weeks counted within a year",[G,LIST],COL,[(ru,"2036-06-15","2036-01-01","2044-12-31 23:59:59") for ru in ("1*0:53:1:0:0:0","1*0:53:7:0:0:0","1*0:-53:1:0:0:0","1*0:-1:5:0:0:0","1*0:52:5:0:0:0","1*0:1:0:0:0:0","1*0:52:0:0:0:0","1*0:53:0:0:0:0","1*0:-1:0:0:0:0","1*0:-53:0:0:0:0","2*0:1:4:0:0:0")],sel,note="A year has 52 or 53 weeks; the first week holds January 4.")
f.outline("Weeks stepped from an anchor inside the week",[G,LIST],COL,[(ru,a,"2039-12-19","2040-01-31") for ru in ("0:0:2*1:0:0:0","0:0:2*7:0:0:0","0:0:2*0:0:0:0","0:0:1*1,3,5:9:0:0","0:0:3*6-7:0:0:0") for a in ("2039-12-26","2040-01-01","2040-01-02")],sel)
f.outline("The first weekday decides which week holds the anchor",['Given the first weekday is "<first>"',G,LIST],["first"]+COL,[(fd,ru,"2040-01-01","2039-12-19","2040-02-05") for fd in ("Monday","Saturday","Sunday","Thursday") for ru in ("0:0:2*1:0:0:0","0:0:2*7:0:0:0","0:0:2*0:0:0:0","0:1*1:0:0:0:0","1*0:1:0:0:0:0","0:0:2*1,6,7:0:0:0")],lambda r:show(enum(r["rule"],r["anchor"],r["from"],r["to"],fd=list(C.day_name).index(r["first"])+1)))
f.outline("Plain steps from a month end",[G,LIST],COL,[(ru,a,"2039-11-01","2040-07-31 23:59:59") for ru in ("0:1:0:0:0:0:0","0:2:0:0:0:0:0","0:1:1:0:0:0:0","0:1:0:1:0:0:0") for a in ("2040-01-31","2040-02-29","2039-12-30 23:59:59")]+[("1:0:0:0:0:0:0","2040-02-29","2036-01-01","2044-12-31"),("4:0:0:0:0:0:0","2096-02-29","2088-01-01","2108-12-31"),("1:1:0:0:0:0:0","2040-01-31","2036-01-01","2044-12-31")],lambda r:show([t for n in range(-60,60) if (t:=Rule(r["rule"],P(r["anchor"])).base(n)) and P(r["from"])<=t<=P(r["to"])]),note="Every event is counted from the anchor itself, so a short month does not shorten the later ones.",reason="Before the anchor the reference leaves short months out, after it the last day stands in.")
f.outline("Steps shorter than a day over month and year ends",[G,LIST],COL,[("0:0:0:0:7:0:0","2039-12-31 12:00:00","2039-12-31","2040-01-01 12:00:00"),("0:0:0:0:0:50:0","2040-02-28 23:00:00","2040-02-28 23:00:00","2040-02-29 02:00:00"),("0:0:0:0:0:0:7","2039-12-31 23:59:50","2039-12-31 23:59:50","2040-01-01 00:00:10"),("0:0:0:1:12:0:0","2040-02-28","2040-02-25","2040-03-04"),("0:0:0:0:5*0,30:0","2039-12-31 20:15:10","2039-12-31 18:00:00","2040-01-01 07:00:00"),("0:0:0:0:0:45*15,45","2039-12-31 23:10:05","2039-12-31 23:00:00","2040-01-01 01:00:00"),("0:0:0:3*23:59:59","2040-02-26 05:00:00","2040-02-20","2040-03-10"),("0:0:0:1*0,23:0,59:0,59","2039-12-31","2039-12-31 23:00:00","2040-01-01 00:59:00"),("0:0:0:0*12:0:0","2040-02-28","2040-02-28","2040-03-01 12:00:00"),("0:0:0:0:0*30:0","2039-12-31","2039-12-31 22:00:00","2040-01-01 01:30:00")],sel)
f.outline("Fixed positions of named years",['Given the recurrence "<rule>"',LIST],["rule"],[(x,) for x in ("*2040:2:0:29:0:0:0","*2039-2044:2:0:29:0:0:0","*2041:2:0:29:0:0:0","*2039,2040:0:0:366:0:0:0","*2040:0:53:0:0:0:0","*2043:0:53:0:0:0:0","*2040:0:53:7:0:0:0","*2040:2:5:3:0:0:0","*2039-2041:12:0:31:23:59:59","*2040:1-12:0:31:0:0:0","*2040:12,1:0:1:0:0:0","*2040:2:0:-1,1:0:0:0","*2000,2100:2:0:-1:0:0:0","*2041:1:-1:4:0,12:0:0","*9999:12:0:30:0:0:0","*1:1:0:2:0:0:0")],lambda r:show(sorted({z for z in Rule(r["rule"]).slots(None) if z})))
f.outline("Bounds that touch an event",[G,LIST],COL,[("0:1*0:-1:12:0:0","2040-01-15",a,b) for a,b in (("2040-01-31 12:00:00","2040-02-29 12:00:00"),("2040-01-31 12:00:01","2040-02-29 11:59:59"),("2040-01-31 12:00:01","2040-02-29 12:00:00"),("2040-02-29 12:00:00","2040-02-29 12:00:00"),("2040-02-29 12:00:01","2040-02-29 12:00:01"),("2040-02-01","2040-02-29"),("2039-12-31 12:00:00","2040-01-31 11:59:59"))],sel)
f.outline("Anchors before, inside and after the bounds",[G,LIST],COL,[(ru,a,"2040-02-01","2040-04-30") for ru in ("0:2*0:1:0:0:0","0:0:3*4:0:0:0","0:0:0:25:0:0:0") for a in ("2030-01-01","2040-01-31","2040-03-15","2049-12-31")],sel)
f.outline("Events at the ends of the supported years",[G,LIST],COL,[("0:1*0:1:0:0:0","9999-06-15","9999-10-01","9999-12-30"),("0:1*0:1:0:0:0","0001-06-15","0001-01-02","0001-03-31"),("0:0:0:1:0:0:0","9999-12-25","9999-12-28","9999-12-30"),("0:0:0:1:0:0:0","0001-01-05","0001-01-02","0001-01-04"),("1*12:0:30:0:0:0","9990-01-01","9997-01-01","9999-12-30"),("0:0:1*1:0:0:0","9999-12-01","9999-12-13","9999-12-30")],sel,reason="The search looks past the ends of the supported years and stops there.")
F.append(f)
f=Feature(FAM,"adjustments-and-bounds","Adjusted events, the order of adjustments and the bounds","""Adjustments run from left to right. A filter removes the event at its own place in the
list. The bounds count for the adjusted event, or, when asked, for the event before it.
Weekday numbers run from Monday 1 to Sunday 7.""","REC-ADJ")
GA='Given the recurrence "<rule>" adjusted by "<adjust>" anchored at "<anchor>" from "<from>" to "<to>"'
GE=GA+" limited before adjustment"
def adj(early=False,W=Work(),later=False):
    def o(r):
        l=enum(r["rule"],r["anchor"],r["from"],r["to"],r["adjust"],early,W,later=later)
        return show(l) if l or r["_got"]["events"][0]=="V" else None
    return o
pairs=[("FD1,IBD","IBD,FD1"),("BD1,NBD","NBD,BD1"),("NWD,FD1","FD1,NWD"),("PWD,BD1","BD1,PWD"),("FW1,BW1","BW1,FW1"),("ND1,PD5","PD5,ND1"),("IW6,FD2","FD2,IW6"),("NT3,NW3","NW3,NT3"),("DWD,CWN","CWN,DWD"),("WD1,FD3","FD3,WD1")]
f.outline("Two adjustments in both orders",[GA,LIST],["rule","adjust","anchor","from","to"],[("0:1*0:1:0:0:0",m,"2040-01-01",*Y40) for p in pairs for m in p],adj())
f.outline("Three adjustments with a filter in the middle",[GA,LIST],["rule","adjust","anchor","from","to"],[("0:1*0:-1:0:0:0",m,"2040-01-01",*Y40) for m in ("FD1,IBD,FD1","IBD,FD1,IBD","IBD,FD1,NBD","NBD,PWD,IW5","NWD,IW1,FW1","FD7,PT1,BD7","NBD,BD1,IBD","EASTER,FD1,NWD","FD3,BD3,IBD","IW6,FD2,IW1")],adj())
HY="2039-12-30, 2040-01-02, 2040-04-02, 2040-05-01, 2040-05-02"
f.outline("Closures between the event and its workday",['Given the holidays are "'+HY+'"',GA,LIST],["rule","adjust","anchor","from","to"],[(ru,m,"2040-01-01","2039-12-01","2040-06-30") for ru in ("0:1*0:1:0:0:0","0:1*0:-1:0:0:0") for m in ("NWD","PWD","DWD","CWN","CWP","FW1","BW1","IBD","NBD","FW0","FW5","BW5,NWD")],adj(W=Work(HY.split(", "))))
f.outline("The tie between two equally near workdays",['Given the holidays are "'+HY+'"','Given the prefer later day is "<later>"',GA,LIST],["later","rule","adjust","anchor","from","to"],[(l,"0:1*0:1:0:0:0",m,"2040-01-01","2039-12-01","2040-06-30") for l in ("yes","no") for m in ("DWD","CWD","CWN","CWP")]+[(l,"*2040:5:0:2:0:0:0",m,"none","2040-04-01","2040-06-30") for l in ("yes","no") for m in ("DWD","CWD")],lambda r:show(enum(r["rule"],r["anchor"] if r["anchor"]!="none" else None,r["from"],r["to"],r["adjust"],W=Work(HY.split(", ")),later=r["later"]=="yes")))
B=[("1*1:0:1:0:0:0","DWD","2038-06-01",a,b) for a,b in (("2039-01-01","2039-12-31"),("2040-01-01","2040-12-31"),("2041-01-01","2041-12-31"),("2043-12-31","2044-12-31"),("2044-01-01","2044-12-31"),("2044-01-01","2044-01-01"))]
B+=[("0:1*0:-1:0:0:0",m,"2040-01-01",a,b) for m in ("FD1","BD1","NWD","FD31","BD31") for a,b in (("2040-02-29","2040-03-31"),("2040-03-01","2040-04-01"),("2040-02-28","2040-03-30"))]
B+=[("1*4:0:1:0:0:0",m,"2038-01-01",a,b) for m in ("EASTER","EASTER,FD49","EASTER,BD46") for a,b in (("2040-04-01","2041-04-21"),("2040-04-02","2041-04-20"),("2040-02-15","2041-06-09"))]
f.outline("The bounds count for the adjusted event",[GA,LIST],["rule","adjust","anchor","from","to"],B,adj(),note="The adjustment can carry an event into the bounds or out of them.")
f.outline("The bounds count for the event before adjustment",[GE,LIST],["rule","adjust","anchor","from","to"],B,adj(True),note="An adjusted event may then lie outside the bounds.",reason="The reference holds the step date (the first of the month here) against the bounds, not the selected day.")
f.outline("Adjustments that bring two events together",[GA,LIST],["rule","adjust","anchor","from","to"],[(ru,m,"2040-06-01","2040-06-01","2040-06-30") for ru,m in (("0:0:0:1:0:0:0","ND1"),("0:0:1*5,6,7:0:0:0","NWD"),("0:0:1*6,7:0:0:0","DWD"),("0:0:1*5,6,7:0:0:0","PWD"),("0:0:1*1-7:0:0:0","WD3"),("0:0:1*4,5:0:0:0","FW1"),("0:0:1*5,6:0:0:0","FW1"))],adj(),reason="The independent answer keeps every event, also when two fall on one day.")
f.outline("Adjustments keep the time of day",[GA,LIST],["rule","adjust","anchor","from","to"],[("0:0:1*6:23:59:59",m,"2040-06-01","2040-06-01","2040-06-30 23:59:59") for m in ("NWD","PWD","DWD","FW1","BW1","FD1","PT1","EASTER")],adj())
f.outline("Adjustment over a leap day and a year end",[GA,LIST],["rule","adjust","anchor","from","to"],[("1*2:0:28:0:0:0","FD1","2038-01-01","2039-01-01","2041-12-31"),("1*3:0:1:0:0:0","BD1","2038-01-01","2039-01-01","2041-12-31"),("1*12:0:31:0:0:0","FD1","2038-01-01","2039-01-01","2041-12-31"),("1*1:0:1:0:0:0","PD7","2038-01-01","2038-12-01","2041-12-31"),("1*0:0:366:0:0:0","NWD","2030-01-01","2032-01-01","2045-12-31"),("1*12:0:31:0:0:0","FD366","2038-01-01","2039-01-01","2041-12-31"),("1*2:0:29:0:0:0","FD366","2030-01-01","2036-01-01","2045-12-31")],adj())
F.append(f)
f=Feature(FAM,"positions-and-cursor","Look events up by number and walk to their neighbours","""Event 0 belongs to the anchor. Each step of the interval holds as many numbers as the
selection has positions; a position without a date answers "absent".""","REC-POS")
def nth(r):
    ru=Rule(r["rule"],P(r["anchor"])); o={}
    c=len(ru.slots(P(r["anchor"])))
    for n in (-3,-2,-1,0,1,2,3,7):
        q,m=divmod(n,c); t=ru.slots(ru.base(q))[m]; o[f"at {n}".replace("-","minus ").replace(" ","_")]=iso(t) if t else "absent"
    return o
NN=[f'Then occurrence {n} ?at_{str(n).replace("-","minus_")}' for n in (-3,-2,-1,0,1,2,3,7)]
f.outline("Events by number around an anchor",['Given the recurrence "<rule>" anchored at "<anchor>"']+NN,["rule","anchor"],[("0:1*0:31:0:0:0","2040-01-31"),("0:1*0:31:0:0:0","2040-02-10"),("0:1*0:-31:0:0:0","2040-01-31"),("0:1*5:1:0:0:0","2040-01-31"),("0:1*0:1,31:0:0:0","2040-02-10"),("0:1*0:29-31:0:0:0","2040-02-10"),("1*2:0:29:0:0:0","2040-07-01"),("1*2:0:29:0:0:0","2041-07-01"),("1*0:0:366:0:0:0","2039-07-01"),("0:0:1*1,5:9:0:0","2040-01-01"),("0:0:2*3:0:0:0","2040-01-01"),("0:0:1*7:9,17:0:0","2040-01-01"),("0:0:0:1*0,12:0:0","2039-12-31 18:00:00"),("0:0:0:0:36:0:0","2040-02-28 12:00:00"),("0:1:0:0:0:0:0","2040-01-31"),("1:0:0:0:0:0:0","2040-02-29"),("1*0:53:0:0:0:0","2040-07-01"),("1*2:5:3:0:0:0","2040-07-01"),("0:0:0:0:1*0,30:0","2040-02-29 23:15:00")],nth,reason="Before the anchor the reference leaves short months out, after it the last day stands in.")
WALK=["Then the following occurrence ?first","Then the following occurrence ?second","Then the following occurrence ?third","Then the preceding occurrence ?back","Then the following occurrence ?again"]
def walk(r):   # the walk begins at the bound but goes on past the other one
    a=enum(r["rule"],r["anchor"],r["from"],"2060-01-01",None if r["adjust"]=="none" else r["adjust"]); g=[iso(a[i]) if i<len(a) else "absent" for i in range(3)]
    return dict(zip(("first","second","third","back","again"),g+[g[1],g[2]])) if len(a)>2 else dict(zip(("first","second","third"),g))
f.outline("Walk forward, one back and forward again",[GA]+WALK,["rule","adjust","anchor","from","to"],[(ru,m,an,"2040-01-31","2041-12-31") for ru,m in (("0:1*0:31:0:0:0","none"),("0:1*0:-1:0:0:0","FD1"),("0:1*0:1:0:0:0","IBD"),("0:1*0:1:0:0:0","NWD,IW1"),("0:0:1*2,4:0:0:0","none"),("0:1*5:5:0:0:0","none"),("1*2:0:29:0:0:0","none"),("0:0:0:1:0:0:0","NBD")) for an in ("2039-06-15","2040-03-10","2045-01-01")],walk)
def rwalk(r):
    a=enum(r["rule"],r["anchor"],"2020-01-01",r["to"])[::-1]; g=[iso(a[i]) if i<len(a) else "absent" for i in range(3)]
    return dict(zip(("first","second","third","back","again"),g+[g[1],g[2]])) if len(a)>2 else dict(zip(("first","second","third"),g))
f.outline("Walk backward, one forward and backward again",[G]+[x.replace("following","@").replace("preceding","following").replace("@","preceding") for x in WALK],COL,[(ru,an,"2039-01-01","2040-02-29") for ru in ("0:1*0:31:0:0:0","0:1*0:-1:0:0:0","0:0:1*2,4:0:0:0","0:1*5:5:0:0:0","0:0:0:0:36:0:0") for an in ("2039-06-15","2040-02-29","2045-01-01")],rwalk)
f.script("A list of occurrences between two cursor steps",['Given the recurrence "0:1*0:-1:0:0:0" anchored at "2040-01-15" from "2040-01-01" to "2040-12-31"',"Then the following occurrence ?","Then the following occurrence ?",'Then the list of occurrences from "2040-08-01" to "2040-09-30" ?',"Then the following occurrence ?","Then the preceding occurrence ?"])
f.script("Looking an event up by number does not move the cursor",['Given the recurrence "0:1*0:-1:0:0:0" anchored at "2040-01-15" from "2040-01-01" to "2040-12-31"',"Then the following occurrence ?","Then occurrence 7 ?","Then the following occurrence ?"])
F.append(f)
f=Feature(FAM,"clock-changes","Events on days when the clock changes","""The session zone is America/New_York: 2040-03-11 has no 02:00 to 03:00 and 2040-11-04
has 01:00 to 02:00 twice. Other zones change at midnight or by half an hour.""","REC-DST")
def dst(r):
    z=ZoneInfo(r["zone"]); U=D.timezone.utc; ru=Rule(r["rule"],P(r["anchor"])); lo,hi=P(r["from"]),P(r["to"]); o=[]
    ex=lambda t:t.replace(tzinfo=z).astimezone(U).astimezone(z).replace(tzinfo=None)==t
    if ru.k==7 and not any(ru.iv[:4]):
        st=D.timedelta(hours=ru.iv[4],minutes=ru.iv[5],seconds=ru.iv[6]); a=ru.anchor.replace(tzinfo=z).astimezone(U)
        return show([t for n in range(-300,300) if lo<=(t:=(a+n*st).astimezone(z).replace(tzinfo=None))<=hi])
    if ru.k in(5,6): return None
    l=ru.all(lo,hi) if ru.k<7 else [ru.base(n) for n in range(-90,90)]
    if ru.k==7: l=[t if ex(t) else t+D.timedelta(hours=1) for t in l]
    return show([t for t in l if lo<=t<=hi and ex(t)])
GZ=['Given the clock is "2040-02-28 10:20:30 <zone>"',G,LIST]
NY="America/New_York"
S=("2040-03-09","2040-03-13"); A=("2040-11-02","2040-11-06")
f.outline("Selected times on days of a clock change",GZ,["zone"]+COL,[(NY,ru,an,*w) for ru in ("0:0:0:1*2:0:0","0:0:0:1*2:30:0","0:0:0:1*1,2,3:0:0","0:0:0:1*1:30:0","0:0:1*7:2:30:0") for an,w in (("2040-03-01",S),("2040-11-01",A))]+[("America/Sao_Paulo","0:0:0:1*0:0:0","2017-10-10","2017-10-13","2017-10-17"),("America/Sao_Paulo","0:0:0:1*23:30:0","2018-02-10","2018-02-16","2018-02-19"),("Australia/Lord_Howe","0:0:0:1*2:15:0","2040-10-01","2040-10-05","2040-10-09"),("Pacific/Apia","0:0:0:1*12:0:0","2011-12-20","2011-12-28","2012-01-01"),("Europe/London","0:1*-1:7:1:0:0","2040-01-01","2040-01-01","2040-12-31"),("Asia/Beirut","0:0:0:1*0:0:0","2040-03-20","2040-03-23","2040-03-27")],dst,note="A time that the day does not have gives no event.",reason="The missing day of the zone gives the next day a second event.")
f.outline("Plain day steps through a clock change",GZ,["zone"]+COL,[(NY,"0:0:0:1:0:0:0",an,*w) for an,w in (("2040-03-08 02:30:00",S),("2040-03-20 02:30:00",S),("2040-03-09 12:00:00",S),("2040-11-01 01:30:00",A),("2040-11-20 01:30:00",A))]+[(NY,"0:0:1:0:0:0:0","2040-02-26 02:30:00","2040-02-20","2040-03-31"),(NY,"0:1:0:0:0:0:0","2040-01-11 02:30:00","2040-01-01","2040-05-31"),(NY,"1:0:0:0:0:0:0","2039-03-11 02:30:00","2038-01-01","2042-12-31")],dst,note="A step that ends at a missing time moves an hour later, for that event alone.",reason="Counted back from the anchor, the reference leaves the event out.")
f.outline("Plain hour steps through a clock change",GZ,["zone"]+COL,[(NY,"0:0:0:0:1:0:0","2040-03-11 00:00:00","2040-03-11 00:00:00","2040-03-11 05:00:00"),(NY,"0:0:0:0:1:0:0","2040-11-04 00:00:00","2040-11-04 00:00:00","2040-11-04 04:00:00"),(NY,"0:0:0:0:0:30:0","2040-11-04 00:30:00","2040-11-04 00:30:00","2040-11-04 02:30:00"),(NY,"0:0:0:0:12:0:0","2040-03-10 00:00:00","2040-03-10","2040-03-13"),(NY,"0:0:0:0:24:0:0","2040-11-02 12:00:00","2040-11-02","2040-11-07"),(NY,"0:0:0:0:24:0:0","2040-03-09 02:30:00","2040-03-09","2040-03-13"),("Australia/Lord_Howe","0:0:0:0:1:0:0","2040-10-07 00:00:00","2040-10-07 00:00:00","2040-10-07 05:00:00")],dst,note="Hours, minutes and seconds are elapsed time.")
f.outline("Selected minutes of stepped hours through a clock change",GZ,["zone"]+COL,[(NY,"0:0:0:0:1*30:0","2040-03-11 00:00:00","2040-03-11 00:00:00","2040-03-11 05:00:00"),(NY,"0:0:0:0:1*0,45:0","2040-11-04 00:00:00","2040-11-04 00:00:00","2040-11-04 03:00:00"),(NY,"0:0:0:0:2*0:0","2040-03-11 00:00:00","2040-03-11 00:00:00","2040-03-11 08:00:00")])
f.outline("Adjusted events that land on a missing or repeated time",['Given the clock is "2040-02-28 10:20:30 America/New_York"',GA,LIST],["rule","adjust","anchor","from","to"],[("*2040:3:0:10:2:30:0","FD1","2040-01-01","2040-01-01","2040-12-31"),("*2040:3:0:12:2:30:0","BD1","2040-01-01","2040-01-01","2040-12-31"),("*2040:3:0:9:2:30:0","ND7","2040-01-01","2040-01-01","2040-12-31"),("*2040:11:0:3:1:30:0","FD1","2040-01-01","2040-01-01","2040-12-31"),("*2040:3:0:10:3:0:0","FD1","2040-01-01","2040-01-01","2040-12-31"),("*2040:3:0:9:2:30:0","FW1","2040-01-01","2040-01-01","2040-12-31")])
F.append(f)
f=Feature(FAM,"rules-limits-and-changes","Rules that say nothing, limits and changes between answers","""A rule that cannot be read is refused. A rule that can be read but never has an event
answers an empty list or a refusal.""","REC-LIM")
f.outline("Rules outside the grammar",['Given the recurrence "<rule>"',"Then the request ?result"],["rule"],[(x,) for x in ("1:2*3:4:5*6:7","0:1*0:32:0:0:0","0:1*0:-32:0:0:0","0:1*6:1:0:0:0","0:1*-6:1:0:0:0","1*13:0:1:0:0:0","1*0:0:367:0:0:0","1*0:0:-367:0:0:0","1*0:54:1:0:0:0","1*0:54:0:0:0:0","0:0:1*8:0:0:0","0:0:1*-1:0:0:0","0:0:0:1*24:0:0","0:0:0:1*0:60:0","0:0:0:1*0:0:60","0:0:0:1*-1:0:0","0:0:0:-1:0:0:0","0:0:0:1.5:0:0:0","0:0:0:1","0:0:0:0:0:0:0:1","1*2-:0:1:0:0:0","1*3,,4:0:1:0:0:0","1*a:0:1:0:0:0","*0:0:0:0:0:0:0:0","*10000:1:0:1:0:0:0","*-1:1:0:1:0:0:0","every 32nd day","every blue day","0:1*0:5-3:0:0:0","0:1*0:-1--3:0:0:0","0th Monday of every month")],lambda r:"refused",reason="The manual allows numbers up to 31 in a written rule.")
f.outline("Ranges and lists in odd order",['Given the recurrence "<rule>" anchored at "2040-01-01" from "2040-01-01" to "2040-03-31"',LIST],["rule"],[(x,) for x in ("0:1*0:5,3:0:0:0","0:1*0:3,3:0:0:0","0:1*0:3-5,4:0:0:0","0:1*0:5-5:0:0:0","0:1*0:-3--1:0:0:0","0:1*0:-1,1:0:0:0","0:1*0:27--1:0:0:0","0:1*0:31,-1:0:0:0","0:1*2--2:1:0:0:0","0:1*1,-5:1:0:0:0","0:0:1*7,1:12,6:0:0")])
f.outline("Selections that never have an event",['Given the maximum attempts is "<attempts>"','Given the recurrence "<rule>" anchored at "2040-01-01" from "2040-01-01" to "2045-12-31"',LIST],["attempts","rule"],[(a,x) for a in (1,20) for x in ("1*2:0:30:0:0:0","1*4,6:0:31:0:0:0","1*2:0:-30:0:0:0")])
f.outline("Rare selections and the number of attempts",['Given the maximum attempts is "<attempts>"','Given the recurrence "1*2:0:29:0:0:0" anchored at "<anchor>" from "<from>" to "2112-12-31"',"Then the following occurrence ?event"],["attempts","anchor","from"],[(a,an,an) for a in (1,2,5,20,100) for an in ("2041-01-01","2097-01-01")])
f.outline("Bounds without any event",['Given the recurrence "<rule>" anchored at "2040-01-01" from "<from>" to "<to>"',LIST],["rule","from","to"],[("0:1*0:1:0:0:0","2040-01-02","2040-01-31"),("0:1*0:1:0:0:0","2040-06-01","2040-05-01"),("1*2:0:29:0:0:0","2041-01-01","2043-12-31"),("0:0:0:0:1:0:0","2040-01-01 00:00:01","2040-01-01 00:59:59")])
f.outline("A step of nothing",['Given the recurrence "0:0:0:0:0:0:0" anchored at "2040-01-01" from "2040-01-01" to "<to>"',LIST],["to"],[("2040-01-01 00:00:03",),("2040-01-01 00:01:00",)])
f.outline("A step of nothing without close bounds",['Given the recurrence range is "<range>"','Given the recurrence "0:0:0:0:0:0:0" anchored at "2040-01-01"',LIST],["range"],[("none",),("year",),("all",)])
f.outline("A following event of a selection that never has one",['Given the maximum attempts is "<attempts>"','Given the recurrence "<rule>" anchored at "2040-01-01"',"Then the following occurrence ?event"],["attempts","rule"],[(a,x) for a in (1,20) for x in ("1*2:0:30:0:0:0","1*4,6:0:31:0:0:0")])
f.outline("A preceding event of a selection that never has one",['Given the maximum attempts is "<attempts>"','Given the recurrence "1*2:0:30:0:0:0" anchored at "2040-01-01"',"Then the preceding occurrence ?event"],["attempts"],[(1,),(3,)])
f.outline("Mixed day ranges across a clock change",['Given the clock is "2040-02-28 10:20:30 America/New_York"','Given the recurrence "0:1*0:10--22:2:30:0" anchored at "2041-03-10" from "2041-01-01" to "<to>"',LIST],["to"],[("2041-02-20",),("2041-03-20",)])
R0='Given the recurrence "0:1*0:1:0:0:0" adjusted by "NWD" anchored at "2040-01-01" from "2040-01-01" to "2040-04-30"'
f.script("Replace the adjustment, the bounds and then the rule",[R0,"Then the list of occurrences ?",'When I change the adjust part of the recurrence to "PWD"',"Then the list of occurrences ?",'When I change the to part of the recurrence to "2040-02-29"',"Then the list of occurrences ?",'When I change the rule part of the recurrence to "0:1*0:2:0:0:0"',"Then the list of occurrences ?"])
f.script("Move the anchor of a two-month step",['Given the recurrence "0:2*0:1:0:0:0" anchored at "2040-01-01" from "2040-01-01" to "2040-06-30"',"Then the list of occurrences ?",'When I change the anchor part of the recurrence to "2040-02-01"',"Then the list of occurrences ?","Then occurrence 0 ?"])
f.script("Holidays that change between two lists",['Given the holidays are "2040-02-01"',R0,"Then the list of occurrences ?",'When I change the forget holidays setting to "yes"',"Then the list of occurrences ?"],tags="@suspected-bug",note="The events found first are kept, although the setting they rest on has changed.")
f.script("A changed first weekday after the first list",['Given the recurrence "0:0:2*0:0:0:0" anchored at "2040-01-01" from "2039-12-20" to "2040-02-05"',"Then the list of occurrences ?",'When I change the first weekday setting to "Sunday"',"Then the list of occurrences ?"],tags="@suspected-bug",note="The events found first are kept, although the setting they rest on has changed.")
f.script("The preferred side of a tie changes after the first list",['Given the holidays are "2040-05-01, 2040-05-02, 2040-05-03"','Given the prefer later day is "yes"','Given the recurrence "*2040:5:0:2:0:0:0" adjusted by "DWD"',"Then the list of occurrences ?",'When I change the prefer later day setting to "no"',"Then the list of occurrences ?"],tags="@suspected-bug",note="The events found first are kept, although the setting they rest on has changed.")
f.script("Temporary bounds wider than the stored ones",['Given the recurrence "0:1*0:1:0:0:0" anchored at "2040-01-01" from "2040-03-01" to "2040-04-30"','Then the list of occurrences from "2040-01-01" to "2040-12-31" ?','Then the list of occurrences from "2040-04-01" ?','Then the list of occurrences to "2040-03-31" ?',"Then the list of occurrences ?"],note="Temporary bounds replace the stored ones.")
f.script("Temporary bounds that count before adjustment",['Given the recurrence "1*1:0:1:0:0:0" adjusted by "DWD" anchored at "2037-01-01"','Then the list of occurrences from "2039-01-01" to "2039-12-31" ?','Then the list of occurrences from "2039-01-01" to "2039-12-31" limited before adjustment ?','Then the list of occurrences from "2038-12-31" to "2039-12-31" ?'])
F.append(f)
if __name__=="__main__":
    for f in F[int((sys.argv+["0"])[1]):]: f.build().emit().report(14,150)
