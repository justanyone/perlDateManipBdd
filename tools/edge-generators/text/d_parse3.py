from gen import *
import datetime as dt
from d_parse1 import MN,P
DN="Monday Tuesday Wednesday Thursday Friday Saturday Sunday".split()
def nth(y,m,wd,n):
    d=dt.date(y,m,1); d+=dt.timedelta((wd-d.weekday())%7+7*(n-1))
    return d if d.month==m else None
def lastwd(y,m,wd):
    d=(dt.date(y+(m==12),m%12+1,1)-dt.timedelta(1)); return d-dt.timedelta((d.weekday()-wd)%7)
OW="first second third fourth fifth sixth seventh eighth ninth tenth eleventh twelfth thirteenth fourteenth fifteenth sixteenth seventeenth eighteenth nineteenth twentieth twenty-first twenty-second twenty-third twenty-fourth twenty-fifth twenty-sixth twenty-seventh twenty-eighth twenty-ninth thirtieth thirty-first".split()
def suf(n): return "th" if 10<n%100<20 else {1:"st",2:"nd",3:"rd"}.get(n%10,"th")
rows=[(f"{OW[i]} October 2041" if i%2 else f"October {OW[i]} 2041",f"2041-10-{i+1:02d}") for i in range(31)]
rows+=[(f"{i}{suf(i)} October 2041",f"2041-10-{i:02d}") for i in (1,2,3,4,11,12,13,21,22,23,30,31)]
rows+=T("""
1th October 2041 => REJ
2st October 2041 => REJ
11st October 2041 => REJ
12nd October 2041 => REJ
23th October 2041 => REJ
31th October 2041 => REJ
32nd October 2041 => REJ
0th October 2041 => REJ
31st November 2041 => REJ
thirty-first November 2041 => REJ
thirty-second October 2041 => REJ
zeroth October 2041 => REJ
21 st October 2041 => 
21ST October 2041 => 2041-10-21
Twenty-First October 2041 => 2041-10-21
twenty first October 2041 => 
twentyfirst October 2041 => 
the 21st October 2041 => 
the 21st of October 2041 => 
21st of October 2041 => 2041-10-21
21st day of October 2041 => 
October the 21st 2041 => 
October the 21st, 2041 => 
21st of October, 2041 => 2041-10-21
one October 2041 => 
"""); 
G(P,"written-dates","EP-ORD","Ordinal days in a written date",rows)
rows=[]
for i,m in enumerate(MN):
    rows.append((f"{m[:3].upper()} 17 2041",f"2041-{i+1:02d}-17"))
    rows.append((f"17 {m.lower()} 2041",f"2041-{i+1:02d}-17"))
    rows.append((f"17-{m[:3]}-41",f"2041-{i+1:02d}-17"))
rows+=T("""
Sept 17 2041 => 2041-09-17
SEPT. 17 2041 => 
Oct. 17, 2041 => 2041-10-17
Octob 17 2041 => REJ
Ocotber 17 2041 => REJ
0ctober 17 2041 => REJ
Oct17 2041 => 
Oct17,2041 => 
17Oct2041 => 2041-10-17
17 Oct2041 => 
Oct 172041 => 
2041Oct17 => 2041-10-17
2041-Oct-17 => 2041-10-17
2041/Oct/17 => 2041-10-17
Oct/17/2041 => 2041-10-17
Oct-17-2041 => 2041-10-17
Oct 17 '41 => 
Oct 17 41 => 2041-10-17
Oct 7 41 => 2041-10-07
17 Oct 41 => 2041-10-17
41 Oct 17 => 
Oct 17 1 => REJ
Oct 17 104 => REJ
Oct 17 0041 => 0041-10-17
Oct 17 20410 => REJ
Oct 17 => 2040-10-17
17 Oct => 2040-10-17
Oct 41 => 
Oct 2041 => 
2041 Oct => REJ
October => REJ
17 => 
2041 17 Oct => 2041-10-17
2041 Oct 17 => 2041-10-17
17 2041 Oct => REJ
Oct 17 Nov 2041 => REJ
Oct 17 18 2041 => REJ
Oct  17   2041 => 2041-10-17
Oct 17 , 2041 => 2041-10-17
Oct 17,, 2041 => 
Oct 17,2041 => 
, Oct 17 2041 , => 
Oct 17 2041. => 
Oct.17.41 => 
{U+0020}{U+0020}Oct 17 2041 => 
Oct 17 2041{U+0020} => 
Oct{U+0009}17{U+0009}2041 => 2041-10-17
Oct{U+000A}17{U+000A}2041 => 
Oct{U+00A0}17{U+00A0}2041 => 
Oct 17 2041{U+000A} => 
Oct 17 2041 AD => REJ
Oct 17 2041 BC => REJ
October 17 in 2041 => 
Oct 17 of 2041 => 
"""); 
G(P,"written-dates","EP-FORM","Month names, order and punctuation of a written date",rows)
rows=[]
for k in range(7):
    d=dt.date(2041,10,14)+dt.timedelta(k); w=DN[d.weekday()]; wrong=DN[(d.weekday()+1)%7]
    rows.append((f"{w}, {d.day} October 2041",str(d)))
    rows.append((f"{wrong}, {d.day} October 2041","REJ"))
    rows.append((f"{w[:3]} Oct {d.day} 2041",str(d)))
    rows.append((f"{d} {w}",str(d)))
rows+=T("""
Mon. Oct 14 2041 => 
Oct 14 2041 Monday => 2041-10-14
Oct 14 Monday 2041 => 
Oct 14 2041 (Mon) => REJ
Mon Mon Oct 14 2041 => REJ
Mon Tue Oct 14 2041 => REJ
Mond Oct 14 2041 => REJ
Weds Oct 16 2041 => 
Thur Oct 17 2041 => 
Thurs Oct 17 2041 => 2041-10-17
Tues Oct 15 2041 => 2041-10-15
M Oct 14 2041 => 
W Oct 16 2041 => 
on Monday, Oct 14 2041 => 
Monday 14:00 Oct 14 2041 => 2041-10-14 14:00:00
Monday the 14th October 2041 => 
Mon, 14 Oct 2041 13:14:15 +0000 => 2041-10-14 13:14:15
Mon, 14 Oct 2041 13:14:15 GMT => 2041-10-14 13:14:15
Mon Oct 14 13:14:15 2041 => 2041-10-14 13:14:15
Mon Oct 14 13:14:15 UTC 2041 => 2041-10-14 13:14:15
Monday, 14-Oct-41 13:14:15 GMT => 2041-10-14 13:14:15
14/Oct/2041:13:14:15 +0000 => 2041-10-14 13:14:15
2041-10-14T13:14:15Z Monday => 
Monday 2041-10-14T13:14:15 => 
Tuesday 2041-10-14 => REJ
Wednesday Feb 29 2040 => 2040-02-29
Thursday Feb 29 2040 => REJ
"""); 
G(P,"written-dates","EP-DOW","A weekday beside a written date must agree with it",rows)
rows=[]
y=2041
for wd in range(7):
    for n in range(1,6):
        m=(wd*5+n)%12+1; d=nth(y,m,wd,n)
        rows.append((f"{OW[n-1] if n%2 else str(n)+suf(n)} {DN[wd]} {'of' if wd%2 else 'in'} {MN[m-1]} {y}",str(d) if d else "REJ"))
    m=wd+3; rows.append((f"last {DN[wd]} in {MN[m-1]} {y}",str(lastwd(y,m,wd))))
    # nth weekday of the year
    d=dt.date(y,1,1); d+=dt.timedelta((wd-d.weekday())%7); k=52
    rows.append((f"52nd {DN[wd]} in {y}",str(d+dt.timedelta(7*51)))); k53=d+dt.timedelta(7*52)
    rows.append((f"53rd {DN[wd]} in {y}",str(k53) if k53.year==y else "REJ"))
    dd=dt.date(y,12,31); rows.append((f"last {DN[wd]} in {y}",str(dd-dt.timedelta((dd.weekday()-wd)%7))))
rows+=T("""
0th Monday in March 2041 => REJ
6th Monday in March 2041 => REJ
last Monday in Marchember 2041 => REJ
last day in February 2041 => 2041-02-28
last day in February 2044 => 2044-02-29
last day of December 2041 => 2041-12-31
last day in 2041 => 
first day of March 2041 => 
first day in March 2041 => 
last day => 
last Monday March 2041 => 2041-03-25
1st Monday March 2041 => 2041-03-04
last weekday in March 2041 => REJ
last Mon in Mar 2041 => 2041-03-25
LAST MONDAY IN MARCH 2041 => 2041-03-25
2nd to last Monday in March 2041 => REJ
last Monday in March 41 => 
last Monday in March => 2040-03-26
last Monday in March 2041 at 9:15 => 2041-03-25 09:15:00
9:15 last Monday in March 2041 => 2041-03-25 09:15:00
"""); 
G(P,"written-dates","EP-NTH","Numbered weekdays of a month and of a year",rows)
G(P,"written-dates","EP-WKTEXT","A weekday of a numbered week, in words",[
 *[(f"{DN[k]} week {w} in {yy}",str(dt.date.fromisocalendar(yy,w,k+1))) for k,(w,yy) in enumerate(((1,2041),(52,2041),(1,2043),(53,2043),(1,2037),(53,2037),(26,2041)))],
 *T("""
Sunday week 53 in 2041 => REJ
Sunday week 54 in 2043 => REJ
Sunday 22nd week in 2041 => 2041-06-02
Sunday twenty-second week in 2041 => 
22nd week Sunday 2041 => 
Sunday week 22 2041 => 2041-06-02
Sunday, week 22, 2041 => 2041-06-02
Sunday week 22 => 2040-06-03
week 22 in 2041 => 
week 22 Sunday in 2041 => 
""")])
# numeric slashes
G(P,"numeric-order","EP-SEP","Separators and widths in a common numeric date",T("""
US ¦ 3/4/2041 => 2041-03-04
non-US ¦ 3/4/2041 => 2041-04-03
US ¦ 03/04/2041 => 2041-03-04
non-US ¦ 03/04/2041 => 2041-04-03
US ¦ 3-4-2041 => 2041-03-04
non-US ¦ 3-4-2041 => 2041-04-03
US ¦ 3.4.2041 => 2041-03-04
non-US ¦ 3.4.2041 => 2041-04-03
US ¦ 3 4 2041 => 2041-03-04
non-US ¦ 3 4 2041 => 2041-04-03
US ¦ 3:4:2041 => 
US ¦ 3/4 => 2040-03-04
non-US ¦ 3/4 => 2040-04-03
US ¦ 3-4 => 
non-US ¦ 3.4 => 
US ¦ 2/29 => 2040-02-29
US ¦ 2/30 => REJ
non-US ¦ 29/2 => 2040-02-29
non-US ¦ 2/29 => REJ
US ¦ 12/31/2041 => 2041-12-31
non-US ¦ 31/12/2041 => 2041-12-31
US ¦ 31/12/2041 => REJ
non-US ¦ 12/31/2041 => REJ
US ¦ 13/1/2041 => REJ
US ¦ 0/4/2041 => REJ
US ¦ 3/0/2041 => REJ
US ¦ 003/4/2041 => REJ
US ¦ 3/4/2041/5 => REJ
US ¦ 3//4/2041 => REJ
US ¦ 3/4-2041 => 
US ¦ 3 / 4 / 2041 => 
US ¦ /3/4/2041 => REJ
US ¦ 3/4/2041/ => 
US ¦ 3\\4\\2041 => REJ
US ¦ 3/4/041 => REJ
US ¦ 3/4/20415 => REJ
US ¦ 2041/3/4 => 2041-03-04
non-US ¦ 2041/3/4 => 2041-03-04
US ¦ 2041/13/4 => REJ
non-US ¦ 2041/13/4 => REJ
US ¦ 3/4/2041 5pm => 2041-03-04 17:00:00
US ¦ 5pm 3/4/2041 => 2041-03-04 17:00:00
US ¦ Mon 3/4/2041 => 2041-03-04
US ¦ Tue 3/4/2041 => REJ
non-US ¦ Wed 3/4/2041 => 2041-04-03
"""),cols=("order","text"),settings=[("DateFormat","<order>")])
def yy(method,now,v):
    if method.isdigit():
        n=int(method); lo=now-n; c=lo-lo%100+v; return c if c>=lo else c+100
    m=method.lower()
    if m=="c": return now-now%100+v
    if len(m)==3: return int(m[1:])*100+v
    lo=int(m[1:]); c=lo-lo%100+v; return c if c>=lo else c+100
rows=[]
for now in (1999,2000,2040,2099,2100):
    for me in ("0","89","99","c","c19","c1999"):
        for v in ((0,50) if me in("c","c19") else (0,(now-int(me) if me.isdigit() else 1999)%100, ((now-int(me) if me.isdigit() else 1999)-1)%100)):
            r=(f"{now}-06-15 12:00:00",me,f"7/4/{v:02d}",f"{yy(me,now,v)}-07-04")
            if r not in rows: rows.append(r)
G(P,"numeric-order","EP-YY","The window of two-digit years at its edges, for several current years",rows,cols=("clock","window","text"),settings=[("YYtoYYYY","<window>")])
