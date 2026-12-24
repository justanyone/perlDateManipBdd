from gen import *
import datetime as dt, calendar as cal
from d_parse1 import MN,P
from d_parse3 import DN
def addm(d,n):
    k=d.year*12+d.month-1+n; y,m=divmod(k,12); m+=1
    return d.replace(year=y,month=m,day=min(d.day,cal.monthrange(y,m)[1]))
D=dt.datetime; TD=dt.timedelta
def day(d): return str(d.date())
CL=[D(2039,12,31,23,59,59),D(2041,1,1,0,0,0),D(2040,2,29,12,0,0),D(2041,3,31,7,8,9),D(2041,1,31,7,8,9),D(2100,2,28,7,8,9)]
rows=[]
for c in CL:
    s=str(c)
    rows+= [(s,"now",s),(s,"today",day(c)),(s,"tomorrow",day(c+TD(1))),(s,"yesterday",day(c-TD(1))),
     (s,"next week",day(c+TD(7))),(s,"last week",day(c-TD(7))),(s,"next month",day(addm(c,1))),(s,"last month",day(addm(c,-1))),
     (s,"next year",day(addm(c,12))),(s,"last year",day(addm(c,-12))),
     (s,"in 1 month",str(addm(c,1))),(s,"1 month ago",str(addm(c,-1))),(s,"in 4 years",str(addm(c,48))),
     (s,"in 90 minutes",str(c+TD(minutes=90))),(s,"1 second ago",str(c-TD(seconds=1)))]
G(P,"relative","EP-REL","Relative words at the ends of days, months and years",rows,cols=("clock","text"))
rows=[]
for k in range(7):
    c=D(2041,10,14,9,0,0)+TD(k)
    for w in (DN[k],DN[(k+1)%7],DN[(k-1)%7]):
        ahead=(DN.index(w)-c.weekday()-1)%7+1; back=(c.weekday()-DN.index(w)-1)%7+1
        rows.append((str(c),"next "+w,day(c+TD(ahead)))); rows.append((str(c),"last "+w,day(c-TD(back))))
        mon=c-TD(c.weekday()); rows.append((str(c),w,day(mon+TD(DN.index(w)))))
G(P,"relative","EP-RELDOW","A bare, next or last weekday asked on every weekday",rows,cols=("clock","text"))
c=D(2040,2,28,10,20,30)
def s(**k): return str(c+TD(**k))
rows=[("in 0 days",str(c)),("0 days ago",str(c)),("in 36 hours",s(hours=36)),("in 1 day 12 hours",s(days=1,hours=12)),("in 100 days",s(days=100)),
 ("in 1000000 seconds",s(seconds=1000000)),("in 2147483648 seconds",s(seconds=2**31)),("in 4294967296 seconds",s(seconds=2**32)),("in 86400 seconds",s(days=1)),("3 weeks, 2 days ago",s(days=-23)),
 ("in 1 year 2 months 3 days",str(addm(c,14)+TD(3))),("in 7959 years",str(c.replace(year=9999))),("in 7960 years","REJ"),("2039 years ago","0001-02-28 10:20:30"),("2040 years ago","REJ"),("in 24000 months","4040-02-28 10:20:30"),
 ("in 12 months",str(addm(c,12))),("in 1 hour, 1 minute, and 1 second",s(hours=1,minutes=1,seconds=1))]
rows+=T(f"""
in a day => 
in an hour => 
in one day => {s(days=1)}
in ten days => {s(days=10)}
in twenty days => {s(days=20)}
in thirty-one days => {s(days=31)}
in thirty-two days => 
in 32 days => {s(days=32)}
in 1.5 hours => {s(minutes=90)}
in 1,5 hours => 
in 0.5 days => {s(hours=12)}
in half an hour => REJ
in a couple of days => REJ
in 1 fortnight => REJ
in 1 decade => REJ
in 1 quarter => REJ
in 1 day => {s(days=1)}
in 1 days => {s(days=1)}
in 2 day => {s(days=2)}
in 3d => {s(days=3)}
in 3 d => {s(days=3)}
in 3 D => 
in 3 Days => {s(days=3)}
IN 3 DAYS => {s(days=3)}
In 3 days => {s(days=3)}
in 3 hr => {s(hours=3)}
in 3 hrs => {s(hours=3)}
in 3 h => {s(hours=3)}
in 3 min => {s(minutes=3)}
in 3 mins => {s(minutes=3)}
in 3 mn => 
in 3 m => 
in 3 mon => 
in 3 mos => 
in 3 M => 
in 3 s => {s(seconds=3)}
in 3 sec => {s(seconds=3)}
in 3 secs => {s(seconds=3)}
in 3 w => {s(days=21)}
in 3 wk => {s(days=21)}
in 3 wks => {s(days=21)}
in 3 y => {addm(c,36)}
in 3 yr => {addm(c,36)}
in 3 yrs => {addm(c,36)}
in 3 ms => 
3 days => 
+3 days => 
-3 days => 
3 days later => {s(days=3)}
3 days from now => 
3 days hence => 
3 days from today => 
3 days before now => 
3 days after tomorrow => REJ
3 days in => 
in 3 days ago => 
ago 3 days => 
in -3 days => 
-3 days ago => 
in +3 days => 
in 3 days 4 hours ago => 
in 3 days in 4 hours => REJ
day after tomorrow => 
the day after tomorrow => 
day before yesterday => 
overmorrow => REJ
ereyesterday => REJ
tonight => 
this week => REJ
this Friday => 
this month => REJ
next fortnight => REJ
previous month => 
previous Friday => 
following Friday => 
coming Friday => REJ
past Friday => REJ
NEXT FRIDAY => 2040-03-02
Next Friday => 2040-03-02
nextFriday => REJ
next  Friday => 
next Fri => 2040-03-02
last Fri => 2040-02-24
next F => 
next Friday at 5pm => 2040-03-02 17:00:00
5pm next Friday => 2040-03-02 17:00:00
next Friday 5pm EST => 
next day => 
last day => 
next hour => 
next Friday week => REJ
Friday next => 
Friday next week => 
week from Friday => REJ
Friday in 2 weeks => 
in 2 weeks on Friday => 2040-03-16 10:20:30
2 weeks ago Friday => 2040-02-17 10:20:30
2 weeks ago on Friday => 2040-02-17 10:20:30
Friday in 1 month => 
in 1 day at 5pm => 2040-02-29 17:00:00
in 1 day 5pm => 
5pm in 1 day => 
in 1 day at noon => 2040-02-29 12:00:00
in 1 day at midnight => 2040-02-29
in 1 day 1 hour at noon => 
now + 3 days => REJ
now EST => 
now at noon => 
tomorrow today => REJ
today tomorrow => REJ
tomorrow tomorrow => REJ
tomorrow noon => 2040-02-29 12:00:00
tomorrow 24:00 => 
tomorrow 9:15 am => 2040-02-29 09:15:00
9:15am tomorrow => 2040-02-29 09:15:00
tomorrowish => REJ
TOMORROW => 2040-02-29
toMorrow => 2040-02-29
to morrow => REJ
tomorow => REJ
tomorrow. => 
tomorrow, => 2040-02-29
tomorrow! => REJ
yesterday 23:59:59 => 2040-02-27 23:59:59
yesterday at noon => 2040-02-27 12:00:00
yesterday week => 
""")
G(P,"relative","EP-OFFSET","Offsets from the clock in English",rows)
G(P,"relative","EP-RELDST","Offsets across clock changes in New York",T("""
2041-03-09 12:00:00 ¦ in 24 hours => 2041-03-10 13:00:00
2041-03-09 12:00:00 ¦ in 1 day => 2041-03-10 12:00:00
2041-03-10 01:30:00 ¦ in 1 hour => 2041-03-10 03:30:00
2041-03-10 03:30:00 ¦ 1 hour ago => 2041-03-10 01:30:00
2041-03-09 02:30:00 ¦ in 1 day => 
2041-03-11 02:30:00 ¦ 1 day ago => 
2041-03-09 02:30:00 ¦ tomorrow => 2041-03-10
2041-03-09 02:30:00 ¦ tomorrow 2:30 => REJ
2041-02-10 02:30:00 ¦ in 1 month => 
2041-11-02 12:00:00 ¦ in 24 hours => 2041-11-03 11:00:00
2041-11-02 12:00:00 ¦ in 1 day => 2041-11-03 12:00:00
2041-11-03 00:30:00 ¦ in 1 hour => 2041-11-03 01:30:00
2041-11-03 00:30:00 ¦ in 2 hours => 2041-11-03 01:30:00
2041-11-03 00:30:00 ¦ in 3 hours => 2041-11-03 02:30:00
2041-11-03 03:30:00 ¦ 2 hours ago => 2041-11-03 01:30:00
2041-11-03 12:00:00 ¦ 1 day ago => 2041-11-02 12:00:00
2041-11-03 12:00:00 ¦ 24 hours ago => 2041-11-02 13:00:00
"""),cols=("clock","text"),zone="America/New_York")
G(P,"relative","EP-RELBUS","Working-day offsets in English",T("""
2041-10-18 10:00:00 ¦ in 1 business day => 2041-10-21 10:00:00
2041-10-18 10:00:00 ¦ in 5 business days => 2041-10-25 10:00:00
2041-10-18 18:00:00 ¦ in 1 business day => 
2041-10-19 10:00:00 ¦ in 1 business day => 
2041-10-20 10:00:00 ¦ in 0 business days => 
2041-10-21 10:00:00 ¦ 1 business day ago => 2041-10-18 10:00:00
2041-10-21 07:00:00 ¦ 1 business day ago => 
2041-10-18 16:00:00 ¦ in 2 business hours => 2041-10-21 09:00:00
2041-10-18 17:00:00 ¦ in 1 business hour => 2041-10-21 09:00:00
2041-10-21 08:00:00 ¦ 1 business hour ago => 2041-10-18 16:00:00
2041-10-18 10:00:00 ¦ in 1 working day => 
2041-10-18 10:00:00 ¦ in 1 work day => 
2041-10-18 10:00:00 ¦ business in 1 day => 
2041-10-18 10:00:00 ¦ in 1 day business => 
2041-10-18 10:00:00 ¦ in 1 exact day => 
2041-10-18 10:00:00 ¦ exactly in 1 day => 
2041-10-18 10:00:00 ¦ in 1 business week => 
2041-10-18 10:00:00 ¦ in 1 business month => 
"""),cols=("clock","text"))
G(P,"relative","EP-EPOCH","Counted seconds since 1970 as text",[
 *[(f"epoch {n}",f"{D(1970,1,1)+TD(seconds=n)} / {D(1970,1,1)+TD(seconds=n)}") for n in (1,59,86399,86400,951827696,2147483647,2147483648,4294967295,4294967296,253402214400,253402300799)],
 *T("""
epoch -1 => 1969-12-31 23:59:59 / 1969-12-31 23:59:59
epoch -86400 => 1969-12-31 00:00:00 / 1969-12-31 00:00:00
epoch -2208988800 => 1900-01-01 00:00:00 / 1900-01-01 00:00:00
epoch 253402300800 => REJ
epoch 99999999999999999999 => REJ
epoch +1 => 
epoch 1.5 => 
epoch 1,000 => 
epoch => REJ
epoch x => REJ
epoch1 => 
Epoch 1 => 
EPOCH 1 => 
@1 => REJ
1 epoch => REJ
epoch 0 UTC => 1970-01-01 00:00:00 / 1970-01-01 00:00:00
epoch 0 Asia/Tokyo => 1970-01-01 09:00:00 / 1970-01-01 00:00:00
""")],then="universal")
