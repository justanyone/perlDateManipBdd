from gen import *
import datetime as dt, zoneinfo
P="edge-format"
MN="January February March April May June July August September October November December".split()
DN="Monday Tuesday Wednesday Thursday Friday Saturday Sunday".split()
D=dt.datetime
def suf(n): return "th" if 10<n%100<20 else {1:"st",2:"nd",3:"rd"}.get(n%10,"th")
def weekof(d,first,anchor=4):
    """first weekday 0=Mon; week one holds January `anchor`"""
    o=dt.date(d.year,d.month,d.day).toordinal()
    def start(y):
        a=dt.date(y,1,anchor) if y<=9999 else None
        a_=a.toordinal() if a else dt.date(9999,12,31).toordinal()+anchor
        return a_-((a_-1-first)%7)
    y=d.year
    if o>=start(y+1): y+=1
    elif o<start(y): y-=1
    return y,(o-start(y))//7+1
def f(c,d):
    I=(d.hour%12) or 12; p="AM" if d.hour<12 else "PM"; y4="%04d"%d.year
    z="UTC"
    def j(*cs): return "".join(f(x,d) if len(x)==1 and x.isalpha() else x for x in cs)
    return {"Y":y4,"y":y4[2:],"m":"%02d"%d.month,"f":"%2d"%d.month,"b":MN[d.month-1][:3],"h":MN[d.month-1][:3],"B":MN[d.month-1],
     "j":"%03d"%d.timetuple().tm_yday,"d":"%02d"%d.day,"e":"%2d"%d.day,"a":DN[d.weekday()][:3],"A":DN[d.weekday()],"w":str(d.isoweekday()),"E":f"{d.day}{suf(d.day)}",
     "H":"%02d"%d.hour,"k":"%2d"%d.hour,"i":"%2d"%I,"I":"%02d"%I,"p":p,"M":"%02d"%d.minute,"S":"%02d"%d.second,"Z":z,"z":"+0000","N":"+00:00:00",
     "s":str(int((d-D(1970,1,1)).total_seconds())),"o":str(int((d-D(1970,1,1)).total_seconds())),
     "c":f"{DN[d.weekday()][:3]} {MN[d.month-1][:3]} {d.day:2d} {d:%H:%M:%S} {y4}","C":f"{DN[d.weekday()][:3]} {MN[d.month-1][:3]} {d.day:2d} {d:%H:%M:%S} UTC {y4}",
     "u":f"{DN[d.weekday()][:3]} {MN[d.month-1][:3]} {d.day:2d} {d:%H:%M:%S} UTC {y4}","g":f"{DN[d.weekday()][:3]}, {d.day:02d} {MN[d.month-1][:3]} {y4} {d:%H:%M:%S} UTC",
     "D":f"{d:%m/%d}/{y4[2:]}","x":f"{d:%m/%d}/{y4[2:]}","r":"%02d:%s %s"%(I,f"{d:%M:%S}",p),"R":f"{d:%H:%M}","T":f"{d:%H:%M:%S}","X":f"{d:%H:%M:%S}",
     "V":f"{d:%m%d%H%M}{y4[2:]}","Q":f"{y4}{d:%m%d}","q":f"{y4}{d:%m%d%H%M%S}","P":f"{y4}{d:%m%d%H:%M:%S}","O":f"{y4}-{d:%m-%dT%H:%M:%S}",
     "F":f"{DN[d.weekday()]}, {MN[d.month-1]} {d.day:2d}, {y4}","K":f"{y4}-{d.timetuple().tm_yday:03d}",
     "G":"%04d"%weekof(d,0)[0],"W":"%02d"%weekof(d,0)[1],"L":"%04d"%weekof(d,6)[0],"U":"%02d"%weekof(d,6)[1],"J":"%04d-W%02d-%d"%(*weekof(d,0),d.isoweekday())}[c]
A=D(1,1,2,0,0,0);B_=D(99,12,31,23,59,59);C_=D(100,1,1,0,0,0);E1=D(999,12,31,12,0,0);F1=D(1000,1,1,0,30,0);G1=D(1899,12,31,11,59,59);H1=D(1900,3,1,1,0,0);I1=D(1969,12,31,23,59,59);J1=D(1970,1,1);K1=D(1999,12,31,13,0,0);L1=D(2000,2,29,12,0,1);M1=D(2000,12,31,0,59,59);N1=D(2038,1,19,3,14,8);O1=D(2100,2,28,12,59,59);Q1=D(2100,3,1,9,9,9);R1=D(2399,12,31,22,0,0);S1=D(9999,12,30,23,59,59);T1=D(2041,9,9,9,9,9);U1=D(2041,10,10,10,10,10);X1=D(9999,12,31)
SETS={"Y":[A,B_,C_,E1,F1,X1],"y":[A,B_,C_,K1,L1,X1],"m":[A,T1,U1,X1],"f":[A,T1,U1,X1],"b":[J1,L1,T1,I1],"h":[J1,I1],"B":[J1,L1,T1,I1],
"j":[J1,L1,M1,K1,H1,O1,Q1,X1],"d":[J1,T1,U1,K1],"e":[J1,T1,U1,K1],"a":[A,H1,I1,L1,X1],"A":[A,H1,I1,L1,X1],"w":[L1,D(2041,9,8),D(2041,9,9),X1],"E":[J1,D(2041,1,2),D(2041,1,3),D(2041,1,11),D(2041,1,12),D(2041,1,13),D(2041,1,31)],
"H":[J1,T1,L1,B_],"k":[J1,T1,L1,B_],"i":[J1,M1,H1,U1,L1,K1,B_],"I":[J1,M1,H1,U1,L1,K1,B_],"p":[J1,G1,L1,B_],"M":[J1,T1,K1,B_],"S":[J1,T1,B_,L1],
"Z":[J1],"z":[J1],"N":[J1],"s":[A,G1,I1,J1,D(1970,1,1,0,0,1),D(2001,9,9,1,46,40),D(2038,1,19,3,14,7),N1,D(2106,2,7,6,28,16),S1],"o":[I1,J1,N1,S1],
"c":[A,T1,X1],"C":[A,T1,X1],"u":[T1,L1],"g":[A,T1,X1],"D":[A,T1,X1,K1],"x":[B_,T1,X1],"r":[J1,M1,L1,K1,B_],"R":[J1,T1,B_],"T":[J1,T1,B_],"X":[T1],"V":[A,T1,K1],"Q":[A,T1,X1],"q":[A,T1,S1],"P":[A,T1,S1],"O":[A,T1,S1],"F":[A,T1,X1],"K":[A,M1,K1,X1],"J":[A,B_,I1,M1,X1]}
rows=[(str(d) if d.year>999 else "%04d%s"%(d.year,str(d)[4:]),"%"+c,f(c,d)) for c,ds in SETS.items() for d in ds]
G(P,"directives","EF-DIR","Every directive at the limits of its field",[(a,b,disp(c)) for a,b,c in rows],verb="write",cols=("date","pattern"))
rows=[]
seen=set()
for y in list(range(2016,2060)):
    k=(dt.date(y,1,1).weekday(),y%4==0)
    if k in seen: continue
    seen.add(k)
    for d in (D(y,1,1),D(y,1,7),D(y,12,29),D(y,12,31)):
        if d.day==7 and k[0]%2: continue
        if d.day==29 and not k[0]%2: continue
        rows.append((str(d)[:10],"%G %W / %L %U / %J",f"{f('G',d)} {f('W',d)} / {f('L',d)} {f('U',d)} / {f('J',d)}"))
G(P,"week-fields","EF-WK","Week fields at both ends of each of the fourteen kinds of year",rows,verb="write",cols=("date","pattern"))
def px(c,d):
    y4="%04d"%d.year
    if c in "UW": return d.strftime("%"+c)
    return {"C":y4[:2],"y":y4[2:],"F":f"{y4}-{d:%m-%d}","l":"%2d"%((d.hour%12) or 12),"P":"am" if d.hour<12 else "pm","g":y4[:0]+("%04d"%d.isocalendar()[0])[2:],"G":"%04d"%d.isocalendar()[0],"V":"%02d"%d.isocalendar()[1],"e":"%2d"%d.day,"k":"%2d"%d.hour,"u":str(d.isoweekday()),"w":str(d.isoweekday()%7),"D":f"{d:%m/%d}/{y4[2:]}","R":f"{d:%H:%M}"}[c]
rows=[]
for c,ds in {"C":[A,C_,K1,L1,X1],"F":[A,T1,X1],"l":[J1,M1,H1,L1,K1,B_],"P":[J1,G1,L1,B_],"g":[A,K1,D(2039,1,1),D(2040,12,31),X1],"y":[A,F1,L1],"G":[K1,D(2039,1,1),D(2040,12,31)],"U":[D(2041,1,1),D(2041,1,6),D(2039,1,1),D(2039,1,2),D(2040,12,31),D(2000,12,31),K1],"W":[D(2041,1,1),D(2041,1,7),D(2040,1,1),D(2040,1,2),D(2040,12,31),D(2000,12,31),K1],"V":[D(2041,1,1),D(2039,1,1)],"u":[D(2041,1,1),D(2041,1,6)],"w":[D(2041,1,1),D(2041,1,6)]}.items():
    for d in ds: rows.append((str(d) if d.year>999 else "%04d%s"%(d.year,str(d)[4:]),"%"+c,px(c,d)))
G(P,"posix","EF-POSIX","The common Unix meaning of a directive at its limits",rows,verb="write",cols=("date","pattern"),settings=[("Use_POSIX_Printf","1")],limit=10)
Zr=[]
for z,d,off,ab in (("America/St_Johns","2041-01-15 12:00:00",-3.5,"NST"),("America/St_Johns","2041-07-15 12:00:00",-2.5,"NDT"),("Asia/Kathmandu","2041-07-15 12:00:00",5.75,"+0545"),("Pacific/Kiritimati","2041-07-15 00:00:00",14,"+14"),("Pacific/Pago_Pago","2041-07-15 23:59:59",-11,"SST"),("Pacific/Chatham","2041-07-15 12:00:00",12.75,"+1245"),("Pacific/Chatham","2041-01-15 12:00:00",13.75,"+1345"),("Europe/Dublin","2041-07-15 12:00:00",1,"IST"),("Africa/Casablanca","2019-07-15 12:00:00",1,"+01"),("Etc/GMT+12","2041-07-15 12:00:00",-12,"-12"),("Etc/GMT-14","2041-07-15 12:00:00",14,"+14"),("Asia/Kolkata","2041-07-15 00:00:00",5.5,"IST"),("America/New_York","2041-03-10 01:59:59",-5,"EST"),("America/New_York","2041-03-10 03:00:00",-4,"EDT")):
    s="-" if off<0 else "+"; m=round(abs(off)*60); h,mi=divmod(m,60); e=int((D.fromisoformat(d)-D(1970,1,1)).total_seconds())
    Zr.append((z,d,"%z %Z",f"{s}{h:02d}{mi:02d} {ab}")); Zr.append((z,d,"%N",f"{s}{h:02d}:{mi:02d}:00")); u=e-int(off*3600); o0=int(D(1970,1,1,tzinfo=zoneinfo.ZoneInfo(z)).timestamp()); Zr.append((z,d,"%s %o",f"{u} {u-o0}"))
G(P,"zones","EF-ZONE","Zone and counted-second fields in unusual zones",Zr,verb="write",cols=("zone","date","pattern"))
G(P,"zones","EF-TEXTZONE","Zone fields of a date whose text names another zone",[("2041-07-15 12:00:00 "+a,"%z %Z %s",b) for a,b in (("EST",f"-0500 EST {int((D(2041,7,15,17)-D(1970,1,1)).total_seconds())}"),("Asia/Tokyo",f"+0900 JST {int((D(2041,7,15,3)-D(1970,1,1)).total_seconds())}"),("+05:30",f"+0530 IST {int((D(2041,7,15,6,30)-D(1970,1,1)).total_seconds())}"),("Z",f"+0000 UTC {int((D(2041,7,15,12)-D(1970,1,1)).total_seconds())}"),("PDT",f"-0700 PDT {int((D(2041,7,15,19)-D(1970,1,1)).total_seconds())}"))],verb="write",cols=("date","pattern"))
LIT=T("""
%% => %
%%Y => %Y
%%%Y => %2041
%%%% => %%
%%%%Y => %%Y
100%% => 100%
%Y% => 2041
%Y%% => 2041%
% => {nothing}
% Y => 
%{U+00A0}Y => 
{U+0020} => {U+0020}
{U+0020}%Y{U+0020} => {U+0020}2041{U+0020}
%n => {U+000A}
%t => {U+0009}
%Y%n%m%t%d => 2041{U+000A}10{U+0009}17
%+ => +
%Y%+%m => 2041+10
no directive => no directive
Y => Y
1 => 1
%Y0 => 20410
%Y00 => 204100
0%Y => 02041
00 => 00
%d0 => 170
{nothing} => {nothing}
%5Y => 
%-d => 
%_d => 
%0e => 
%^a => 
%#Z => 
%Ey => 
%Od => 
%:z => 
%::z => 
%1 => 
%é => 
%日 => 
%Y年%m月%d日 => 2041年10月17日
%d/%m/%Y ☃ => 17/10/2041 ☃
%Y{U+000A}%m => 2041{U+000A}10
%Y{U+0000}%m => 2041{U+0000}10
%Y{U+005C}n%m => 2041{U+005C}n10
$Y @d %Y => $Y @d 2041
{U+0022}%Y{U+0022} => {U+0022}2041{U+0022}
%YY => 2041Y
%y%Y => 412041
%A%A => ThursdayThursday
%H%M%S%% => 050607%
{3 x %Y} => 204120412041
{2 x %%} => %%
%G-W%W-%w => 2041-W42-4
%{U+003C} => 
%{U+003C}A => 
%{U+003C}A={U+003E} => 
%{U+003C}A=0{U+003E} => 
%{U+003C}A=1{U+003E} => Monday
%{U+003C}A=7{U+003E} => Sunday
%{U+003C}A=8{U+003E} => 
%{U+003C}A=01{U+003E} => 
%{U+003C}A=-1{U+003E} => 
%{U+003C}A=1.5{U+003E} => 
%{U+003C}A= 1{U+003E} => 
%{U+003C}v=7{U+003E} => 
%{U+003C}B=01{U+003E} => January
%{U+003C}B=012{U+003E} => 
%{U+003C}B=13{U+003E} => 
%{U+003C}B=00{U+003E} => 
%{U+003C}b=9{U+003E} => Sep
%{U+003C}p=0{U+003E} => 
%{U+003C}p=3{U+003E} => 
%{U+003C}E=0{U+003E} => 
%{U+003C}E=11{U+003E} => 11th
%{U+003C}E=21{U+003E} => 21st
%{U+003C}E=54{U+003E} => 
%{U+003C}Y=1{U+003E} => 
%{U+003C}A=1{U+003E}%{U+003C}B=1{U+003E} => MondayJanuary
%%{U+003C}A=1{U+003E} => %{U+003C}A=1{U+003E}
%{U+003C}A=1 => 
%{U+003C}A=一{U+003E} => 
""")
LIT=[("2041-10-17 05:06:07",*r) for r in LIT]
G(P,"patterns","EF-LIT","Literal text and broken directives in a pattern",LIT,verb="write",cols=("date","pattern"))
G(P,"patterns","EF-LS","The recent-or-distant form around six months from the clock",T("""
2040-08-31 12:00:00 ¦ 2041-02-27 12:00:00 ¦ %l => 
2040-08-31 12:00:00 ¦ 2041-02-28 11:59:59 ¦ %l => Feb 28 11:59
2040-08-31 12:00:00 ¦ 2041-02-28 12:00:00 ¦ %l => Feb 28  2041
2040-08-31 12:00:00 ¦ 2040-02-29 12:00:00 ¦ %l => Feb 29 12:00
2040-08-31 12:00:00 ¦ 2040-02-29 11:59:59 ¦ %l => Feb 29  2040
2041-03-31 00:00:00 ¦ 2040-09-30 00:00:00 ¦ %l => Sep 30 00:00
2041-03-31 00:00:00 ¦ 2040-09-29 23:59:59 ¦ %l => Sep 29  2040
2041-01-01 00:00:00 ¦ 2040-12-31 23:59:59 ¦ %l => Dec 31 23:59
2041-01-01 00:00:00 ¦ 0999-01-05 00:00:00 ¦ %l => Jan  5  0999
2041-01-01 00:00:00 ¦ 9999-01-05 00:00:00 ¦ %l => Jan  5  9999
"""),verb="write",cols=("clock","date","pattern"))
G(P,"patterns","EF-ORDER","Numeric date order in the short forms",[(o,"2041-03-04 05:06:07",p,e) for o,p,e in (("US","%x","03/04/41"),("non-US","%x","04/03/41"),("non-US","%D","03/04/41"),("US","%D","03/04/41"),("anything","%x","04/03/41"))],verb="write",cols=("order","date","pattern"),settings=[("DateFormat","<order>")])
G(P,"durations","EF-DUR","Duration fields, padding and precision at the edges",T("""
0:0:0:0:0:0:0 ¦ %yv %Mv %wv %dv %hv %mv %sv => 0 0 0 0 0 0 0
0:0:0:0:0:0:0 ¦ %+sv => +0
0:0:0:0:0:0:-1 ¦ %sv => -1
0:0:0:0:0:0:59 ¦ %sv => 59
0:0:0:0:0:59:59 ¦ %shm => 
0:0:0:0:0:59:59 ¦ %sms => 3599
0:0:0:0:23:59:59 ¦ %shs => 86399
0:0:0:0:25:0:0 ¦ %hv => 25
0:0:0:6:23:59:59 ¦ %dv => 6
0:0:0:1:0:0:0 ¦ %hdh => 24
0:0:1:0:0:0:0 ¦ %dwd => 7
0:0:1:0:0:0:0 ¦ %swd => 604800
1:0:0:0:0:0:0 ¦ %Myy => 12
0:11:0:0:0:0:0 ¦ %.2yyM => 0.92
0:1:0:0:0:0:0 ¦ %.0yyM => 
0:6:0:0:0:0:0 ¦ %.0yyM => 
1:6:0:0:0:0:0 ¦ %.0yyM => 
0:0:0:0:1:30:0 ¦ %.1hhm => 1.5
0:0:0:0:1:30:0 ¦ %.0hhm => 2
0:0:0:0:2:30:0 ¦ %.0hhm => 
0:0:0:0:-1:30:0 ¦ %.1hhm => -1.5
0:0:0:0:-1:30:0 ¦ %.0hhm => -2
0:0:0:0:0:20:0 ¦ %.10hhm => 0.3333333333
0:0:0:0:0:20:0 ¦ %hhm => 
0:0:0:0:1:2:3 ¦ %5hv => {U+0020}{U+0020}{U+0020}{U+0020}1
0:0:0:0:1:2:3 ¦ %05hv => 00001
0:0:0:0:1:2:3 ¦ %+05hv => +0001
0:0:0:0:1:2:3 ¦ %{U+003C}5hv => {U+0020}{U+0020}{U+0020}{U+0020}1
0:0:0:0:1:2:3 ¦ %{U+003E}5hv => 1{U+0020}{U+0020}{U+0020}{U+0020}
0:0:0:0:-1:2:3 ¦ %05hv => -0001
0:0:0:0:123456:0:0 ¦ %3hv => 123456
0:0:0:0:1:2:3 ¦ %0hv => 
0:0:0:0:1:2:3 ¦ %100hv => 
0:0:0:0:1:2:3 ¦ %Dt => +0:0:+0:0:+1:2:3
0:0:0:0:1:2:3 ¦ %% => %
0:0:0:0:1:2:3 ¦ %%hv => %hv
0:0:0:0:1:2:3 ¦ % => 
0:0:0:0:1:2:3 ¦ %h => 
0:0:0:0:1:2:3 ¦ %hx => 
0:0:0:0:1:2:3 ¦ %xv => 
0:0:0:0:1:2:3 ¦ %msh => 
0:0:0:0:1:2:3 ¦ %{U+0020}hv => 
0:0:0:0:1:2:3 ¦ %hv{U+000A}%mv => 1{U+000A}2
0:0:0:0:1:2:3 ¦ %hv時%mv分 => 1時2分
0:0:0:0:1:2:3 ¦ plain => plain
99999:0:0:0:0:0:0 ¦ %yv => 99999
0:0:0:0:0:0:999999999 ¦ %.3dds => 
0:0:0:0:0:0:1 ¦ %.5hhs => 0.00028
0:0:0:0:0:0:1 ¦ %.5dds => 
0:0:0:1:0:0:0 business ¦ %hdh => 9
0:0:1:0:0:0:0 business ¦ %dwd => 5
0:0:0:1:0:0:0 business ¦ %.1wwd => 0.2
"""),verb="duration-write",cols=("duration","pattern"))
