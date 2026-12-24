from engine import Feature
import datetime as D, zoneinfo as Z, calendar as C, re
FAM="edge-arithmetic"; U=D.timezone.utc
P=D.datetime.fromisoformat
def zi(n): return Z.ZoneInfo(n)
def iso(t): return t.replace(tzinfo=None).isoformat(" ").rjust(19,"0")
F=[]
N=dict(year=0,month=1,week=2,day=3,hour=4,minute=5,second=6)
def fields(text):
    f=[0]*7; text=text.replace(" business","")
    if ":" in text:
        p=text.split(":"); p=["0"]*(7-len(p))+p; sg=1
        for i,x in enumerate(p):
            if x[:1] in "+-" and x: sg=-1 if x[0]=="-" else 1; x=x[1:]
            f[i]=sg*int(x or 0)
        return f
    sg=1
    for s,n,u in re.findall(r"([+-]?)(\d+) (\w+?)s?\b",text):
        if s: sg=-1 if s=="-" else 1      # an unsigned field takes the sign before it
        f[N[u]]+=sg*int(n)
    return f
def fmt(ym,sec,exact=False):
    """months and seconds as a normalized interval text"""
    out=[]; last=1
    for tot,units in ((ym,(12,1)),(sec,(3600,60,1) if exact else (604800,86400,3600,60,1))):
        sg=-1 if tot<0 else 1; t=abs(tot); part=[]
        for u in units: part.append(t//u); t%=u
        if exact and tot==sec and len(units)==3: part=[0,0]+part
        done=tot==0; o=[]
        for v in part:
            if v and not done:
                o.append(("-" if sg<0 else "+")+str(v) if sg!=last else str(v)); done=True; last=sg
            else: o.append(str(v))
        out+=o
    return ":".join(out)
def clamp(t,months):
    k=t.year*12+t.month-1+months; y,m=divmod(k,12)
    if not 1<=y<=9999: return None
    return t.replace(year=y,month=m+1,day=min(t.day,C.monthrange(y,m+1)[1]))
def real(t,zone,prefoff=None):
    """wall time to aware time; None when skipped. Keep the offset if both fit, else standard."""
    c=[]
    for fold in (0,1):
        a=t.replace(tzinfo=zi(zone),fold=fold)
        if iso(a.astimezone(U).astimezone(zi(zone)))==iso(t): c.append(a)
    if not c: return None
    for a in c:
        if a.utcoffset()==prefoff: return a
    if len(c)==2 and bool(c[0].dst())==bool(c[1].dst()): return c[0]
    return c[-1]
def near(w,zone,prefoff,up):
    """a skipped reading: 24 hours after the day before, or before the day after"""
    b=real(w,zone,prefoff)
    if b is not None: return b
    s=1 if up else -1; c=real(w-D.timedelta(s),zone,prefoff)
    return (c.astimezone(U)+D.timedelta(hours=24*s)).astimezone(zi(zone))
def move(start,zone,f,sg=1):
    a=real(P(start),zone); w=P(start)
    if f[0] or f[1]:
        w=clamp(w,sg*(f[0]*12+f[1]))
        if w is None: return "refused"
    n=sg*(f[2]*7+f[3])
    if any(f[:4]):
        try: w=w+D.timedelta(n)
        except OverflowError: return "refused"
        a=near(w,zone,a.utcoffset(),n>0 or sg*f[1]>0 or sg*f[0]>0)
    s=sg*(f[4]*3600+f[5]*60+f[6])
    if s: a=(a.astimezone(U)+D.timedelta(seconds=s)).astimezone(zi(zone))
    return a
def wz(a,): 
    if a is None or a=="refused": return a
    o=a.strftime("%z"); return f"{iso(a)} {a.tzname()} {o[:5]}"
# ---- 1 DST
f=Feature(FAM,"steps-over-clock-changes","Add intervals over changes of the clock","""Hours are elapsed time. A day or a week keeps the clock reading; when that reading is
skipped the days count as 24 hours each. A repeated reading keeps its side where it can.""","ARI-DST")
rows=[]
NYs=[("2040-03-10 02:30:00",("1 day","24 hours","1 day 1 hour","2 days","1 week","1 day -1 hour","1 month","23 hours 59 minutes")),
("2040-03-11 03:30:00",("-1 day","-24 hours","-1 hour","-1 hour -1 second","-30 minutes","-31 minutes","-1 day 1 hour","0 days")),
("2040-03-12 02:30:00",("-1 day","-24 hours","-23 hours","-2 days","-1 week")),
("2040-03-04 02:30:00",("1 week","168 hours","1 week 1 day","6 days 24 hours")),
("2039-03-11 02:30:00",("1 year","1 year 1 day","12 months","1 year 0 days 1 hour")),
("2040-02-11 02:30:00",("1 month","1 month 1 hour","1 month 1 day","1 month -1 day")),
("2040-11-03 01:30:00",("1 day","24 hours","25 hours","26 hours","1 day 1 hour","2 days","1 day -1 hour")),
("2040-11-05 01:30:00",("-1 day","-24 hours","-25 hours","-1 day -1 hour","-23 hours")),
("2040-11-04 00:59:59",("1 second","1 hour 1 second","2 hours 1 second")),
("2040-11-04 02:00:00",("-1 second","-1 hour -1 second","-2 hours -1 second")),
("2040-10-28 01:30:00",("1 week","1 week 1 hour","168 hours","169 hours")),
("2040-10-04 01:30:00",("1 month","1 month 1 hour")),
("2040-12-04 01:30:00",("-1 month","-1 month -1 hour"))]
for s,l in NYs: rows+=[("America/New_York",s,i) for i in l]
for z,s,l in (("Europe/London","2040-03-24 01:30:00",("1 day","24 hours","1 day 30 minutes")),("Europe/London","2040-10-27 01:30:00",("1 day","24 hours","25 hours")),
 ("Australia/Lord_Howe","2040-10-06 02:15:00",("1 day","24 hours","1 day 15 minutes")),("Australia/Lord_Howe","2040-03-31 01:45:00",("1 day","24 hours","24 hours 30 minutes")),
 ("Antarctica/Troll","2040-03-24 02:00:00",("1 day","24 hours","1 week")),("Antarctica/Troll","2040-10-27 01:30:00",("1 day","24 hours","26 hours")),
 ("America/Sao_Paulo","2018-11-03 00:30:00",("1 day","24 hours","1 week")),("America/Sao_Paulo","2018-02-16 23:30:00",("1 day","2 days","24 hours","25 hours")),
 ("America/Havana","2040-03-10 00:00:00",("1 day","24 hours")),
 ("Pacific/Apia","2011-12-29 12:00:00",("1 day","24 hours","2 days","1 week")),("Pacific/Apia","2011-12-31 12:00:00",("-1 day","-24 hours","-2 days")),("Pacific/Apia","2011-11-30 12:00:00",("1 month","1 month 1 day","30 days")),
 ("Pacific/Kiritimati","1994-12-30 23:00:00",("1 day","24 hours","1 hour","2 days")),("Pacific/Kwajalein","1993-08-20 08:00:00",("1 day","24 hours","1 week")),
 ("Asia/Kathmandu","1985-12-31 23:50:00",("10 minutes","9 minutes 59 seconds","1 day","1 hour")),("Asia/Kathmandu","1985-12-31 00:05:00",("1 day","24 hours")),
 ("Asia/Pyongyang","2015-08-14 23:45:00",("15 minutes","45 minutes","1 day")),("Asia/Pyongyang","2018-05-04 23:15:00",("15 minutes","1 day","45 minutes")),
 ("Europe/Dublin","2040-03-24 01:30:00",("1 day","24 hours")),("Europe/Dublin","2040-10-27 01:30:00",("1 day","24 hours")),
 ("Europe/London","1941-05-03 01:30:00",("1 day","24 hours")),("Africa/Monrovia","1972-01-06 23:59:59",("1 second","1 day")),("Africa/Monrovia","1972-01-06 00:30:00",("1 day","24 hours")),
 ("America/New_York","2100-03-13 02:30:00",("1 day","24 hours")),("America/New_York","2100-11-06 01:30:00",("1 day","24 hours"))):
    rows+=[(z,s,i) for i in l]
f.outline("Add an interval near a change",['Given the date "<date> <zone>"','When I add "<interval>"',"Then the date with its zone ?result"],["zone","date","interval"],rows,lambda r:wz(move(r["date"],r["zone"],fields(r["interval"]))),reason="The independent answer follows the rule above with the zone data of the test host.")
rows=[("America/New_York","2040-03-11 03:30:00",i) for i in ("1 day","1 hour","24 hours","1 week","1 month")]+[("America/New_York","2040-11-04 01:30:00",i) for i in ("1 day","1 hour","1 second","1 week","1 month","1 year")]+[("America/New_York","2040-03-12 02:30:00",i) for i in ("1 day","24 hours")]+[("Europe/London","2040-03-26 01:30:00","1 day"),("Pacific/Apia","2011-12-31 12:00:00","1 day"),("Antarctica/Troll","2040-03-25 03:00:00","1 hour"),("Antarctica/Troll","2040-03-26 01:30:00","1 day")]
f.outline("Subtract an interval near a change",['Given the date "<date> <zone>"','When I subtract "<interval>"',"Then the date with its zone ?result"],["zone","date","interval"],rows,lambda r:wz(move(r["date"],r["zone"],fields(r["interval"]),-1)))
rows=[("2040-11-04 01:30:00 EDT",i) for i in ("1 hour","1 day","-1 day","0 hours","1 week","30 minutes","-1 hour","-24 hours")]+[("2040-11-04 01:30:00 EST",i) for i in ("1 hour","1 day","-1 day","0 hours","-1 hour","-2 hours")]
def side(r):
    a=D.datetime(2040,11,4,1,30,tzinfo=zi("America/New_York"),fold=0 if "EDT" in r["date"] else 1); f_=fields(r["interval"]); n=f_[2]*7+f_[3]
    if n: a=real(a.replace(tzinfo=None)+D.timedelta(n),"America/New_York",a.utcoffset())
    a=(a.astimezone(U)+D.timedelta(seconds=f_[4]*3600+f_[5]*60)).astimezone(zi("America/New_York")); return wz(a)
f.outline("Start from a chosen side of a repeated hour",['Given the date "<date>"','When I add "<interval>"',"Then the date with its zone ?result"],["date","interval"],rows,side)
rows=[("America/New_York","2040-03-10 12:00:00","2040-03-11 12:00:00"),("America/New_York","2040-03-11 01:59:59","2040-03-11 03:00:00"),("America/New_York","2040-03-11 00:00:00","2040-03-12 00:00:00"),("America/New_York","2040-11-04 00:00:00","2040-11-05 00:00:00"),("America/New_York","2040-11-04 00:59:59","2040-11-04 02:00:00"),("America/New_York","2040-11-03 01:30:00","2040-11-04 01:30:00"),("America/New_York","2040-01-01 00:00:00","2041-01-01 00:00:00"),("America/New_York","2040-02-11 02:30:00","2040-03-11 03:30:00"),("America/New_York","2040-03-01 00:00:00","2040-12-01 00:00:00"),
("Pacific/Apia","2011-12-29 12:00:00","2011-12-31 12:00:00"),("Pacific/Apia","2011-12-01 00:00:00","2012-01-01 00:00:00"),("Pacific/Kiritimati","1994-12-30 23:59:59","1995-01-01 00:00:00"),("Australia/Lord_Howe","2040-04-01 00:00:00","2040-04-01 12:00:00"),("Australia/Lord_Howe","2040-10-07 01:59:59","2040-10-07 02:30:00"),("Antarctica/Troll","2040-03-25 00:59:59","2040-03-25 03:00:00"),("Antarctica/Troll","2040-10-27 12:00:00","2040-10-28 12:00:00"),("Asia/Kathmandu","1985-12-31 23:59:59","1986-01-01 00:15:00"),("Asia/Kolkata","2040-03-11 00:00:00","2040-03-12 00:00:00"),("Europe/London","1968-02-18 01:59:59","1968-02-18 03:00:00"),("Europe/London","1968-01-01 00:00:00","1972-01-01 00:00:00")]
def diffs(a,b):
    x=int((b.astimezone(U)-a.astimezone(U)).total_seconds()); aw,bw=a.replace(tzinfo=None),b.replace(tzinfo=None); w=int((bw-aw).total_seconds())
    m=(bw.year-aw.year)*12+bw.month-aw.month; rest=int((bw-clamp(aw,m)).total_seconds())
    return {"exact":fmt(0,x,True),"semi":fmt(0,w) if abs(w)>=86400 or w==x else None,"approx":fmt(m,rest) if m or abs(rest)>=86400 or rest==x else None}
ASK=["Then the exact difference from the date to the second date ?exact","Then the semi difference from the date to the second date ?semi","Then the approx difference from the date to the second date ?approx"]
f.outline("The three differences over a change",['Given the date "<from> <zone>"','Given the second date "<to> <zone>"']+ASK,["zone","from","to"],rows,lambda r:diffs(real(P(r["from"]),r["zone"]),real(P(r["to"]),r["zone"])),reason="Whole days of the calendar were expected; the reference treats a skipped reading as 24 hours after the day before.")
rows=[("2040-03-11 01:59:59 America/New_York","2040-03-11 07:00:00 Etc/UTC"),("2040-07-01 12:00:00 America/New_York","2040-07-01 12:00:00 Europe/London"),("2040-01-01 00:00:00 Pacific/Kiritimati","2039-12-31 00:00:00 Pacific/Pago_Pago"),("2040-01-01 00:00:00 Asia/Kolkata","2040-01-01 00:00:00 Asia/Kathmandu"),("2040-02-28 23:00:00 America/Los_Angeles","2040-03-01 07:00:00 Etc/UTC"),("2040-03-31 23:00:00 America/New_York","2040-04-30 23:00:00 Asia/Tokyo"),("2040-12-31 23:59:59 America/St_Johns","2041-01-01 03:30:00 Etc/UTC"),("2040-03-15 12:00:00 America/New_York","2040-03-15 12:00:00 Europe/London"),("2040-11-01 12:00:00 Europe/London","2040-11-10 12:00:00 America/New_York")]
def dz(r):
    a,b=[real(P(x[:19]),x[20:]) for x in (r["from"],r["to"])]; b=b.astimezone(a.tzinfo); return diffs(a,b)
f.outline("The three differences between clocks in two zones",['Given the date "<from>"','Given the second date "<to>"']+ASK,["from","to"],rows,dz,note="The independent answer first carries the second date to the zone of the first.",reason="The reference counts calendar units in universal time instead.")
F.append(f)
# ---- 2 month ends
f=Feature(FAM,"month-and-year-steps","Months and years at the ends of months","""Years and months move together first and the day is cut to the month's length. Weeks and
days follow, then the clock. Steps that were cut do not come back when reversed.""","ARI-MON")
rows=[]
for s in ("2039-01-29","2039-01-30","2040-01-30","2040-01-31","2040-03-31","2040-05-31","2039-12-31","2040-02-29","2039-02-28","2100-01-31"):
    for i in ("1 month","-1 month","2 months","-2 months","3 months","11 months","13 months","-11 months"): rows.append((s,i))
UTC="Etc/UTC"
def mv(r,sg=1):
    a=move(r["date"]+" 12:00:00",UTC,fields(r["interval"]),sg); return a if a in(None,"refused") else iso(a)
f.outline("Whole months from days 28 to 31",['Given the date "<date> 12:00:00"','When I add "<interval>"',"Then the date ?result"],["date","interval"],rows,mv)
rows=[(s,i) for s in ("2040-02-29","2000-02-29","2096-02-29","0004-02-29","2039-02-28","2041-03-01") for i in ("1 year","-1 year","4 years","8 years","100 years","400 years","12 months","48 months","-4 years")]
def yr(r): 
    x=mv(r); return x
low=[r for r in rows if r[0]=="0004-02-29" and r[1]=="-4 years"]
f.outline("Whole years from the end of February",['Given the date "<date> 12:00:00"','When I add "<interval>"',"Then the date ?result"],["date","interval"],[r for r in rows if r not in low],yr)
rows=[(s,i) for s in ("2040-01-31","2039-01-31","2040-03-31","2039-12-31") for i in ("1 month 1 day","1 month -1 day","-1 month 1 day","-1 month -1 day","1 month 1 week","1 year 1 month","1 year -1 month","-1 year 1 month","1 month 24 hours","1 month -24 hours","1 year 1 month 1 week 1 day 1 hour 1 minute 1 second","0:1:-1:7:0:0:0","0:0:4:3:0:0:0","0:1:0:0:-12:0:1")]
f.outline("Mixed steps are taken from the largest unit down",['Given the date "<date> 12:00:00"','When I add "<interval>"',"Then the date ?result"],["date","interval"],rows,mv)
rows=[(s,i) for s in ("2040-03-31","2040-02-29","2040-03-01","2039-03-01","2040-01-01") for i in ("1 month","1 year","1 day","1 month 1 day","1 year 1 day","-1 month","1 week 1 second","4 years","1 month -1 day")]
f.outline("Subtract mixed steps",['Given the date "<date> 12:00:00"','When I subtract "<interval>"',"Then the date ?result"],["date","interval"],rows,lambda r:mv(r,-1))
rows=[(s,i,i) for s in ("2040-01-31","2040-01-29","2040-03-31","2040-02-29","2040-12-31","2039-12-01") for i in ("1 month","2 months","1 year","1 month 1 day","31 days","744 hours")]
def tw(r):
    a=move(r["date"]+" 12:00:00",UTC,fields(r["there"])); out={"there and back":None}
    b=move(iso(a),UTC,fields(r["there"]),-1); return {"after":iso(b)}
f.outline("Add an interval and take the same interval away",['Given the date "<date> 12:00:00"','When I add "<there>"','When I subtract "<there>"',"Then the date ?after"],["date","there"],[r[:2] for r in rows],tw)
def once(r):
    t=P(r["date"]+" 12:00:00"); 
    return {"steps":iso(clamp(clamp(clamp(t,1),1),1)),"whole":None}
f.outline("Three single months and one step of three months",['Given the date "<date> 12:00:00"','When I add "1 month"','When I add "1 month"','When I add "1 month"',"Then the date ?steps"],["date"],[(x,) for x in ("2039-12-31","2039-11-30","2040-01-31","2040-01-30","2040-05-31","2040-08-31","2039-01-29")],once)
def inv(r):
    t=P(r["date"]+" 12:00:00"); f_=fields(r["interval"]); hits=[]
    for n in range(-500,500):
        c=t+D.timedelta(n); a=move(iso(c),UTC,f_)
        if a not in (None,"refused") and iso(a)==iso(t): hits.append(iso(c))
    if not hits: return "refused"
    g=r["_got"]["start"][1]
    return g if g in hits else " or ".join(hits)
rows=[(s,i) for s in ("2040-02-29","2039-02-28","2040-03-31","2040-04-30","2040-03-01","2041-02-28") for i in ("1 month","-1 month","1 year","-1 year","1 month 1 day","1 month -1 day","1 month 1 week")]
f.outline("Find a date from which an interval leads to the given one",['Given the date "<date> 12:00:00"','When I find the date that reaches it by adding "<interval>"',"Then the request ?start"],["date","interval"],rows,inv,note="Refused means that no start exists.",reason="The independent search tries every day within 500 days and adds the interval by the calendar rule.")
rows=[("2039-01-31","2039-02-28"),("2039-02-28","2039-01-31"),("2040-01-31","2040-03-01"),("2040-02-29","2041-02-28"),("2041-02-28","2040-02-29"),("2040-02-29","2044-02-29"),("2040-03-31","2040-04-30"),("2040-04-30","2040-03-31"),("2039-12-31","2040-01-01"),("2040-01-01","2039-12-31"),("2040-01-15","2040-02-14"),("2040-01-15","2040-02-16"),("2100-02-28","2100-03-01"),("2000-02-28","2000-03-01"),("0001-01-03","9999-12-29"),("2040-12-01","2041-01-31"),("2040-02-29","2040-02-29"),("2039-12-31","2040-12-31"),("2040-03-29","2040-02-29"),("2040-03-30","2040-02-29")]
f.outline("The three differences between days at month ends",['Given the date "<from> 12:00:00"','Given the second date "<to> 12:00:00"']+ASK,["from","to"],rows,lambda r:diffs(real(P(r["from"]+" 12:00:00"),UTC),real(P(r["to"]+" 12:00:00"),UTC)))
rows=[(z,a,b,m) for m in ("exact","semi","approx") for z,a,b in (("Etc/UTC","2039-01-31 23:59:59","2040-02-29 00:00:00"),("Etc/UTC","2040-02-29 00:00:00","2039-01-31 23:59:59"),("Etc/UTC","2040-12-31 12:00:00","2041-02-28 11:59:59"),("America/New_York","2040-02-12 02:30:00","2040-03-12 02:30:00"),("America/New_York","2040-03-10 02:30:00","2040-03-11 03:30:00"),("America/New_York","2040-02-11 02:30:00","2040-03-11 03:30:00"),("America/New_York","2040-10-04 12:00:00","2040-11-04 01:30:00"),("America/New_York","2040-11-05 01:30:00","2040-11-03 01:30:00"),("Pacific/Apia","2011-12-25 12:00:00","2012-01-02 09:00:00"))]
f.outline("A difference leads from the first date to the second",['Given the date "<from> <zone>"','Given the second date "<to> <zone>"',"When I keep the <mode> difference to the second date as the interval","When I add the interval to the date","Then the date ?end"],["zone","from","to","mode"],rows,lambda r:r["to"],reason="The month step alone lands in the skipped hour, where the difference and the addition choose different sides.")
rows=[(a,b,m,h) for m in ("semi","approx") for h in ("reversed","inverted") for a,b in (("2040-01-31","2040-03-01"),("2040-03-31","2040-02-29"),("2039-12-31","2041-01-30"))]
def rev(r):
    a,b=[real(P(r[k]+" 12:00:00"),UTC) for k in("from","to")]
    if r["way"]=="inverted": return diffs(b,a)[r["mode"]]
    x=fields(diffs(a,b)[r["mode"]]); return fmt(-(x[0]*12+x[1]),-(x[2]*604800+x[3]*86400+x[4]*3600+x[5]*60+x[6]))
f.outline("A reversed difference and one counted from the other side",['Given the date "<from> 12:00:00"','Given the second date "<to> 12:00:00"',"Then the <mode> difference from the date to the second date <way> ?difference"],["from","to","mode","way"],rows,rev)
rows=[("9999-12-29 12:00:00","1 day"),("9999-12-30 12:00:00","1 day"),("9999-12-30 23:59:59","1 second"),("9999-11-30 12:00:00","1 month"),("9999-12-30 12:00:00","1 month"),("9998-12-31 00:00:00","1 year"),("9998-12-31 12:00:00","1 year"),("0001-01-03 12:00:00","-1 day"),("0001-01-02 12:00:00","-1 day"),("0001-01-02 00:00:00","-1 second"),("0001-02-02 00:00:00","-1 month"),("0001-02-01 00:00:00","-1 month"),("0002-01-02 00:00:00","-1 year"),("0002-01-01 00:00:00","-1 year"),("0001-01-02 12:00:00","9997 years"),("9999-12-30 12:00:00","-9998 years"),("5000-01-01 00:00:00","-5000 years"),("5000-01-01 00:00:00","5000 years"),("5000-01-01 00:00:00","1826000 days"),("5000-01-01 00:00:00","-1826000 days"),("9999-12-30 12:00:00","100 hours"),("0001-01-02 12:00:00","-100 hours")]
def lim(r):
    f_=fields(r["interval"]); t=P(r["date"])
    try:
        if f_[0] or f_[1]: t=clamp(t,f_[0]*12+f_[1])
        t=t+D.timedelta(days=f_[2]*7+f_[3],hours=f_[4],minutes=f_[5],seconds=f_[6]); return iso(t)
    except (OverflowError,TypeError): return "refused"
def lim2(r):
    x=lim(r); return x if x=="refused" or "0001-01-02 00:00:00"<=x<="9999-12-30 23:59:59" else None
f.outline("Steps that end at or past the first and last supported day",['Given the date "<date>"','When I add "<interval>"',"Then the request ?result"],["date","interval"],rows,lim2)
F.append(f)
# ---- 3 intervals
f=Feature(FAM,"interval-values","Carry, signs, kinds and limits of intervals","""An interval has two groups, years with months and weeks to seconds, each with one sign.
Hours carry into days only when a day or a week is present.""","ARI-INT")
rows=[(x,) for x in ("60 seconds","3600 seconds","3661 seconds","86400 seconds","24 hours","25 hours","1 day 24 hours","1 day 25 hours","7 days","8 days","1 week 7 days","6 days 24 hours","11 months","12 months","13 months","1 year 12 months","1 year -1 month","1 year -12 months","-1 year 1 month","1 month -1 day","1 month -31 days","1 week -1 day","1 week -7 days","1 day -24 hours","1 day -23 hours","1 day -25 hours","-1 day 23 hours","-1 day 24 hours","-1 day 25 hours","1 hour -60 minutes","1 hour -61 minutes","-1 hour 1 second","1 minute -1 second","1 month 30 days","0 years","0 seconds","-0 days","-0:0:0:0:0:0:0","0:0:0:0:0:0:-1","-1:2:3","-1:+2:3","+1:-2:+3","1:2:3:4:5:6:7","-1:2:3:4:5:6:7","1:-2:3:-4:5:-6:7","5::3:30","1::","100 years 1200 months","10000 weeks","400 days 400 hours 400 minutes 400 seconds")]
def norm(r):
    try: x=fields(r["text"])
    except Exception: return None
    ym=x[0]*12+x[1]; big=x[2]*604800+x[3]*86400; sm=x[4]*3600+x[5]*60+x[6]
    if x[2] or x[3] or ym: v=fmt(ym,big+sm)
    else: v=fmt(0,sm,True)
    k="approx" if x[0] or x[1] else "semi" if x[2] or x[3] else "exact"
    return {"value":v,"kind":"standard "+k}
f.outline("Read an interval and bring it to its normal form",['Given the interval "<text>"',"Then the interval ?value","Then the kind of the interval ?kind"],["text"],rows,norm,reason="One sign per group and the kind by the fields present were expected.")
f.outline("Keep an interval as it is written",['Given the interval "<text>" kept as written',"Then the interval ?value"],["text"],[(x,) for x in ("90 seconds","1 day 25 hours","13 months","1 year -1 month","-1:2:3:4:5:6:7","1 week -8 days","0:0:0:0:0:0:86401")])
rows=[(x,) for x in ("1.5 days","0.5 weeks","1.5 hours","0.25 minutes","0.5 seconds","1.5 months","0.5 years","1.1 years","-1.5 days","-0.5 months","1.999 seconds","0.1 hours","0.3 days","1.5 weeks 1.5 days","0.0 days","1.0 days")]
f.outline("Fractions spread over the smaller units",['Given the interval "<text>"',"Then the interval ?value","Then the kind of the interval ?kind"],["text"],rows)
f.outline("Read an interval at its size limit",['Given the interval "<text>"',"Then the request ?value"],["text"],[(f"{n+d} {u}",) for n,u in ((10000,"years"),(120000,"months"),(530000,"weeks"),(3660000,"days"),(87840000,"hours")) for d in (-1,0,1)]+[(f"-{n+d} {u}",) for n,u in ((10000,"years"),(3660000,"days")) for d in (0,1)])
f.outline("Texts that are no interval",['Given the interval "<text>"',"Then the request ?value"],["text"],[(x,) for x in ("::::::1","::1","1 fortnight","1:2:3:4:5:6:7:8","1:x:3","--1 day","1 day 1 day","1 second 1 day","one","1 2 days","1,5 days","1:2:3:4:5:6:7.5","1.5:0:0","day","1 day ago in","+ day",":::::::","9:9:9 days")])
SS=[("1 day","24 hours"),("1 day","-24 hours"),("1 week","-8 days"),("1 month","-1 month"),("1 month","-31 days"),("1 year","-13 months"),("23 hours","1 hour"),("23 hours 59 minutes 59 seconds","1 second"),("1 day 23 hours 59 minutes 59 seconds","1 second"),("1 year 1 week","-1 year -1 week"),("1 year -1 week","-1 year +1 week"),("11 months 6 days 23 hours","1 month 1 hour"),("0 seconds","0 days"),("1 hour","-1 day"),("-1 hour","-1 day"),("1:2:3:4:5:6:7","1:10:0:3:18:53:53"),("0:0:0:0:0:0:1","0:0:0:0:0:0:-2"),("9999 years","1 year"),("6 days","1 week")]
def ss(sg):
    def g(r):
        x,y=fields(r["first"]),fields(r["second"]); z=[a+sg*b for a,b in zip(x,y)]
        ex=not any(x[:4]+y[:4]); ym=z[0]*12+z[1]; s=z[2]*604800+z[3]*86400+z[4]*3600+z[5]*60+z[6]
        return fmt(ym,s,True) if ex else fmt(ym,s)
    return g
f.outline("Add two intervals",['Given the interval "<first>"','Given the second interval "<second>"',"Then the sum of the interval and the second interval ?sum"],["first","second"],SS,ss(1))
f.outline("Take one interval from another",['Given the interval "<first>"','Given the second interval "<second>"',"Then the remainder of the interval and the second interval ?remainder"],["first","second"],SS[:-2]+[("6 days","1 week")],ss(-1))
f.outline("Mixing working time with plain time gives no sum",['Given the interval "<first>"','Given the second interval "<second>"',"Then the sum of the interval and the second interval ?sum"],["first","second"],[("1 business day","1 day"),("1 hour","1 business hour"),("1 business month","1 year")],lambda r:"refused")
CMP=[("1 day","24 hours"),("1 day","23 hours 59 minutes 59 seconds"),("1 day","24 hours 1 second"),("7 days","1 week"),("30 days","1 month"),("31 days","1 month"),("1 month","4 weeks"),("12 months","1 year"),("365 days","1 year"),("366 days","1 year"),("-1 day","1 day"),("-1 day","-2 days"),("0 seconds","0 years"),("0 seconds","-1 second"),("1 month -1 day","1 month"),("1 year","8765 hours"),("1 year","8766 hours")]
def cp(r):
    v=[]
    for k in("first","second"):
        x=fields(r[k]); v.append((x[0]+x[1]/12)*365.2425*86400+x[2]*604800+x[3]*86400+x[4]*3600+x[5]*60+x[6])
    return "equal" if abs(v[0]-v[1])<1e-6 else "less" if v[0]<v[1] else "greater"
f.outline("Compare two intervals of different kinds",['Given the interval "<first>"','Given the second interval "<second>"',"Then the interval compared with the second interval ?order"],["first","second"],CMP,cp,note="A year counts as 365.2425 days and a month as a twelfth of it.")
rows=[(a,k) for a in ("36 hours","1 day","8 days 25 hours","1 month","1 year","-36 hours","1 month -1 day","0 seconds") for k in ("exact","semi","approx")]
f.outline("Turn an interval into another kind",['Given the interval "<text>"','When I convert the interval to "<kind>"',"Then the interval ?value","Then the kind of the interval ?now"],["text","kind"],rows,lambda r:{"now":"standard "+r["kind"]})
f.script("A failed interval text and then a good one",['Given the interval "1 fortnight"',"Then the request ?",'Given the interval "1 day"','Given the second interval "2 hours"',"Then the interval ?","Then the sum of the interval and the second interval ?"])
f.script("Adding an interval does not change the interval",['Given the date "2040-01-31 12:00:00"','Given the second date "2040-01-31 12:00:00"','When I add "1 month 25 hours"',"Then the interval ?","Then the date ?",'When I add the interval to the date',"Then the date ?","Then the interval ?","Then the second date ?"])
f.script("A step past the last year leaves the date usable",['Given the date "9999-06-01 12:00:00"','When I add "1 year"',"Then the request ?","Then the date ?",'When I add "1 month"',"Then the date ?"])
f.script("A step into a skipped hour and the same step back",['Given the date "2040-03-10 02:30:00 America/New_York"','When I add "1 day"',"Then the date with its zone ?",'When I subtract "1 day"',"Then the date with its zone ?"])
f.script("Two single days and one step of two days over a skipped hour",['Given the date "2040-03-10 02:30:00 America/New_York"','When I add "1 day"','When I add "1 day"',"Then the date with its zone ?",'When I read the date "2040-03-10 02:30:00 America/New_York"','When I add "2 days"',"Then the date with its zone ?"])
F.append(f)
if __name__=="__main__":
    for f in F: f.build().emit().report(12,110)
