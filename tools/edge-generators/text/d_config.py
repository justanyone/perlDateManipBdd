from gen import *
import datetime as dt, calendar as cal
P="edge-config"
def S(name,vals): return [(name,v,e) for v,e in vals]
rows=[]
def acc(name,good,bad):
    for x in good: rows.append((name,x,"OK"))
    for x in bad: rows.append((name,x,"REJ"))
acc("FirstDay",["1","7"],["0","8","-1","1.5","07","{nothing}"," 1".replace(" ","{U+0020}"),"1{U+0020}","one","１","1{U+000A}","99999999999999999999"])
acc("WorkWeekBeg",["1","4"],["0","5","6","8","{nothing}","Monday","02"])
acc("WorkWeekEnd",["2","7"],["1","0","8","{nothing}","Friday","7.0"])
acc("WorkDayBeg",["0","00:00","0:00","00:00:00","16:59:59","8:30","0830"],["17:00","17:00:01","24:00","-1","8am","{nothing}","8:60","8:30:60","8:5"])
acc("WorkDayEnd",["24:00","24:00:00","24","08:00:01","23:59:59"],["08:00","07:59:59","24:01","25","5pm","{nothing}","17:60"])
acc("WorkDay24Hr",["0","1"],[])
acc("YYtoYYYY",["0","1","99","100","c","C","c19","c0000","c9999","c99","c00"],["-1","{nothing}","c1","c123","c12345","x19","89.5","cc"])
acc("DefaultTime",["midnight","curr","MIDNIGHT","Curr"],["{nothing}","now","current","12:00","0"])
acc("Format_MMMYYYY",["first","last","First","{nothing}"],["1","middle","firstday"])
acc("RecurRange",["none","day","week","month","year","all"],["{nothing}","days","hour","decade"])
acc("MaxRecurAttempts",["1","1000000"],["0","-1","x","{nothing}","1.5"])
acc("Week1ofYear",["jan1","jan7","dow1","dow7","firstday"],["jan0","jan8","jan04","dow0","dow8","{nothing}","jan 4","4","{U+0020}jan4"])
acc("Language",["English","english","ENGLISH","en","EN_US","Norwegian","nb_NO","Nederlands","sv","tr_TR"],["{nothing}","Englisch","en-US","e","English{U+0020}","de_AT","no","zh","../english"])
acc("Encoding",["utf-8","UTF8","utf8","latin1","ISO-8859-15","cp1252","koi8-r","ascii","utf-16","shiftjis","{nothing}",",","utf-8,latin1"],["utf-9","none","utf-8;latin1","utf-8,latin1,ascii","{U+0020}bogus"])
acc("DateFormat",["US","non-US"],[])
acc("PeriodTimeSep",["0","1"],[]); acc("TomorrowFirst",["0","1"],[]); acc("Use_POSIX_Printf",["0","1"],[])
acc("Printable",["0","1","2"],["3","-1"])
acc("ForceDate",["2041-10-17-05:06:07","2041101705:06:07","2041-10-17-05:06:07,Asia/Tokyo","2040-02-29-00:00:00","2041-10-17-05:06:07,EST","now","now,Asia/Tokyo","zone,Asia/Tokyo"],
 ["2041-02-29-00:00:00","2041-10-17","2041-10-17 05:06:07","2041-10-17-24:00:00","2041-10-17-05:06","2041-13-01-00:00:00","{nothing}","today","2041-10-17-05:06:07,","2041-10-17-05:06:07,Mars/Base","2041-10-17T05:06:07","0000-01-01-00:00:00"])
acc("ConfigFile",[],["/nonexistent.cnf","/","{nothing}"])
acc("EraseHolidays",["1","0"],[]); acc("NoSuchName",[],["1","{nothing}"]); acc("firstday",["7"],["9"])
rows += [("Jan1Week1","0","REJ"),("Jan1Week1","1","REJ"),("Jan1Week1","2","REJ"),("EraseEvents","1","OK"),("EraseEvents","0","OK"),("SetDate","garbage","REJ"),("SetDate","2041-02-29-00:00:00","REJ"),("TZ","UTC","REJ"),("TZ","Nowhere/City","REJ")]
G(P,"values","EC-VAL","Values at and beyond the limits of a setting",rows,verb="set",cols=("name","value"),then="setting")
# effect tables
G(P,"effects","EC-YY","The century rule at each edge of its window",[(f"2041-06-15 12:00:00",m,f"3/4/{y:02d}",(f"{e:04d}-03-04" if e else None)) for m,y,e in (("0",41,2041),("0",40,2140),("1",40,2040),("1",39,2139),("99",42,1942),("99",41,2041),("100",41,1941),("100",40,2040),("c0000",41,41),("c9999",99,9999),("c1941",40,2040),("c1941",41,1941),("c00",41,41),("c99",41,9941))],cols=("clock","rule","text"),settings=[("YYtoYYYY","<rule>")])
rows=[]
for t,(d) in (("October 17 2041","2041-10-17"),("10/17/2041","2041-10-17"),("Thursday October 17 2041","2041-10-17"),("tomorrow","2040-02-29"),("next week","2040-03-06"),("Friday","2040-03-02"),("last Friday in October 2041","2041-10-25"),("15th","2040-02-15")):
    rows+=[("midnight",t,d),("curr",t,d+" 10:20:30")]
for t,d in (("October 17 2041 noon","2041-10-17 12:00:00"),("tomorrow at 5pm","2040-02-29 17:00:00"),("2041-10-17","2041-10-17"),("20411017","2041-10-17"),("2041-290","2041-10-17"),("2041-W42-4","2041-10-17"),("in 1 day","2040-02-29 10:20:30")): rows+=[("curr",t,d)]
G(P,"effects","EC-DEF","The time given to a date that has none",rows,cols=("default","text"),settings=[("DefaultTime","<default>")])
rows=[]
for a,b in ((2,2040),(2,2041),(2,2100),(4,2041),(12,2041),(1,2042)):
    m=["","January","February","","April","","","","","","","","December"][a]
    rows+=[("first",f"{m} {b}",f"{b}-{a:02d}-01"),("last",f"{m} {b}",f"{b}-{a:02d}-{cal.monthrange(b,a)[1]} 23:59:59")]
rows+=T("""
first ¦ 2041 Feb => 2041-02-01
last ¦ 2041 Feb => 2041-02-28 23:59:59
first ¦ Feb 41 => 
first ¦ Feb 17 2041 => 2041-02-17
last ¦ Feb 2041 5pm => 
first ¦ Feb-2041 => 
first ¦ Feb/2041 => 2041-02-01
first ¦ 2/2041 => 
last ¦ FEBRUARY 2041 => 2041-02-28 23:59:59
{nothing} ¦ Feb 2041 => 
{nothing} ¦ Feb 3041 => 
{nothing} ¦ Feb 3141 => 
{nothing} ¦ 2041 Feb => REJ
first ¦ Feb 0099 => 0099-02-01
last ¦ Dec 9999 => 
""")
G(P,"effects","EC-MMM","A month and a year without a day",rows,cols=("mode","text"),settings=[("Format_MMMYYYY","<mode>")])
G(P,"effects","EC-PER","A period between hours and minutes",T("""
0 ¦ 2041-10-17 05.06.07 => REJ
1 ¦ 2041-10-17 05.06.07 => 2041-10-17 05:06:07
1 ¦ 2041-10-17 05.06 => 2041-10-17 05:06:00
0 ¦ 2041-10-17 05.06 => 
1 ¦ 2041-10-17 5.06 pm => 2041-10-17 17:06:00
1 ¦ 2041-10-17 05:06.07 => 
1 ¦ 2041-10-17 05.06:07 => 
1 ¦ 05.06.07 => 2040-02-28 05:06:07
0 ¦ 05.06.07 => 2007-05-06
1 ¦ 10.17.2041 => 
0 ¦ 10.17.2041 => 2041-10-17
1 ¦ 23.59.59 => 2040-02-28 23:59:59
1 ¦ 23.59.60 => 
1 ¦ 2041-10-17 05.06.07.5 => 
1 ¦ 2041-10-17T05.5 => 
1 ¦ October 17 2041 5.06.07 => 2041-10-17 05:06:07
"""),cols=("period","text"),settings=[("PeriodTimeSep","<period>")])
def sweek(d,first,rule):
    """rule: jan1..7, dow1..7 (week holding the first such weekday), firstday"""
    pass
def start(y,first,rule):
    if rule.startswith("jan"): a=dt.date(y,1,int(rule[3:]))
    else:
        w=(first if rule=="firstday" else int(rule[3:]))-1
        a=dt.date(y,1,1); a+=dt.timedelta((w-a.weekday())%7)
    return a-dt.timedelta((a.weekday()-(first-1))%7)
rows=[]
for y in (2039,2040,2041,2042):
    for first in (1,6,7):
        for rule in ("jan1","jan4","jan7","dow1","dow4","dow7","firstday"):
            if (y+first+len(rule)+ord(rule[3]))%2: continue
            w=1 if (first+y)%2 else 10; wd=(y+w+first)%7
            s=start(y,first,rule)+dt.timedelta(7*(w-1)); d=s+dt.timedelta((wd-s.weekday())%7)
            rows.append((str(first),rule,f"{'Monday Tuesday Wednesday Thursday Friday Saturday Sunday'.split()[wd]} week {w} in {y}",str(d)))
G(P,"effects","EC-WEEK","Which date a numbered week holds, for each start of the week and of the year",rows,cols=("first","rule","text"),settings=[("FirstDay","<first>"),("Week1ofYear","<rule>")])
G(P,"working-time","EC-WORK","Working days under other working hours",T("""
1 ¦ 5 ¦ 08:00 ¦ 17:00 ¦ 2041-10-18 16:59:59 ¦ 0:0:0:0:0:0:1 business => 2041-10-21 08:00:00
1 ¦ 5 ¦ 08:00 ¦ 17:00 ¦ 2041-10-18 16:59:58 ¦ 0:0:0:0:0:0:1 business => 2041-10-18 16:59:59
1 ¦ 5 ¦ 09:30 ¦ 16:45 ¦ 2041-10-17 16:00:00 ¦ 0:0:0:0:1:0:0 business => 2041-10-18 09:45:00
1 ¦ 6 ¦ 08:00 ¦ 17:00 ¦ 2041-10-18 10:00:00 ¦ 0:0:0:1:0:0:0 business => 2041-10-19 10:00:00
1 ¦ 7 ¦ 08:00 ¦ 17:00 ¦ 2041-10-19 10:00:00 ¦ 0:0:0:1:0:0:0 business => 2041-10-20 10:00:00
2 ¦ 6 ¦ 08:00 ¦ 17:00 ¦ 2041-10-19 10:00:00 ¦ 0:0:0:1:0:0:0 business => 2041-10-22 10:00:00
1 ¦ 2 ¦ 08:00 ¦ 17:00 ¦ 2041-10-22 10:00:00 ¦ 0:0:0:1:0:0:0 business => 2041-10-28 10:00:00
6 ¦ 7 ¦ 08:00 ¦ 17:00 ¦ 2041-10-20 10:00:00 ¦ 0:0:0:1:0:0:0 business => 2041-10-26 10:00:00
1 ¦ 5 ¦ 00:00 ¦ 24:00 ¦ 2041-10-18 23:00:00 ¦ 0:0:0:0:2:0:0 business => 2041-10-21 01:00:00
1 ¦ 5 ¦ 00:00 ¦ 24:00 ¦ 2041-10-18 23:59:59 ¦ 0:0:0:0:0:0:1 business => 2041-10-21
1 ¦ 5 ¦ 00:00 ¦ 24:00 ¦ 2041-10-21 00:00:00 ¦ 0:0:0:0:0:0:-1 business => 2041-10-18 23:59:59
1 ¦ 5 ¦ 12:00 ¦ 12:00:01 ¦ 2041-10-17 12:00:00 ¦ 0:0:0:0:0:0:1 business => 2041-10-18 12:00:00
1 ¦ 5 ¦ 12:00 ¦ 12:00:01 ¦ 2041-10-17 12:00:00 ¦ 0:0:0:0:0:0:3 business => 
1 ¦ 5 ¦ 08:00 ¦ 17:00 ¦ 2041-10-21 08:00:00 ¦ 0:0:0:0:0:0:-1 business => 2041-10-18 16:59:59
1 ¦ 5 ¦ 08:00 ¦ 17:00 ¦ 2041-10-19 12:00:00 ¦ 0:0:0:0:1:0:0 business => 2041-10-21 09:00:00
"""),verb="shift",cols=("first","last","open","close","date","amount"),settings=[("WorkWeekBeg","1"),("WorkWeekEnd","7"),("WorkWeekBeg","<first>"),("WorkWeekEnd","<last>"),("WorkDayBeg","00:00"),("WorkDayEnd","<close>"),("WorkDayBeg","<open>")])
FILE=[('Given a configuration file with the text "<file>"',lambda c:["load",c["file"]])]
def FL(block): return T(block)
G(P,"files","EC-FILE","Layout of the lines of a configuration file",FL("""
DateFormat=non-US ¦ 3/4/2041 => 2041-04-03
DateFormat = non-US ¦ 3/4/2041 => 2041-04-03
{U+0020}{U+0020}DateFormat = non-US{U+0020}{U+0020} ¦ 3/4/2041 => 2041-04-03
{U+0009}DateFormat{U+0009}={U+0009}non-US ¦ 3/4/2041 => 2041-04-03
dateformat=non-US ¦ 3/4/2041 => 2041-04-03
DATEFORMAT=non-US ¦ 3/4/2041 => 2041-04-03
DateFormat=NON-US ¦ 3/4/2041 => 
# DateFormat=non-US ¦ 3/4/2041 => 2041-03-04
#DateFormat=non-US ¦ 3/4/2041 => 2041-03-04
{U+0020}# DateFormat=non-US ¦ 3/4/2041 => 2041-03-04
DateFormat=non-US # trailing words ¦ 3/4/2041 => 
DateFormat=US # trailing words ¦ 3/4/2041 => 
DateFormat=non-US{U+000D} ¦ 3/4/2041 => 2041-04-03
DateFormat=US{U+000D} ¦ 3/4/2041 => 2041-03-04
{U+FEFF}DateFormat=non-US ¦ 3/4/2041 => 
{U+000A}{U+000A}DateFormat=non-US{U+000A}{U+000A} ¦ 3/4/2041 => 2041-04-03
DateFormat=non-US{U+000A}DateFormat=US ¦ 3/4/2041 => 2041-03-04
DateFormat=US{U+000A}DateFormat=non-US ¦ 3/4/2041 => 2041-04-03
DateFormat ¦ 3/4/2041 => 2041-03-04
DateFormat: non-US ¦ 3/4/2041 => 2041-03-04
DateFormat non-US ¦ 3/4/2041 => 2041-03-04
nonsense{U+000A}DateFormat=non-US ¦ 3/4/2041 => 
NoSuchName=1{U+000A}DateFormat=non-US ¦ 3/4/2041 => 2041-04-03
FirstDay=9{U+000A}DateFormat=non-US ¦ 3/4/2041 => 2041-04-03
*Conf{U+000A}DateFormat=non-US ¦ 3/4/2041 => 2041-04-03
*CONF{U+000A}DateFormat=non-US ¦ 3/4/2041 => 2041-04-03
*NoSuchSection{U+000A}DateFormat=non-US ¦ 3/4/2041 => 2041-03-04
*Holidays{U+000A}DateFormat=non-US ¦ 3/4/2041 => 2041-03-04
*Holidays{U+000A}1/2 = Sample Day{U+000A}*Conf{U+000A}DateFormat=non-US ¦ 3/4/2041 => 2041-04-03
Defaults=1{U+000A}DateFormat=non-US ¦ 3/4/2041 => 2041-04-03
DateFormat=non-US{U+000A}Defaults=1 ¦ 3/4/2041 => 2041-03-04
Language=French ¦ 3 août 2041 => 2041-08-03
Language=French{U+000A}Encoding=iso-8859-1 ¦ 3 mars 2041 => 2041-03-03
Language=French{U+000A}Language=English ¦ 3 March 2041 => 2041-03-03
{nothing} ¦ 3/4/2041 => 2041-03-04
{2000 x # note{U+000A}}DateFormat=non-US ¦ 3/4/2041 => 2041-04-03
DateFormat{3000 x SPACE}= non-US ¦ 3/4/2041 => 2041-04-03
""".replace("{2000 x # note{U+000A}}","{U+0023}{U+0020}{9000 x n}{U+000A}")),cols=("file","text"),pre=FILE)
G(P,"files","EC-HOL","Holiday lines read back by name",FL("""
*Holidays{U+000A}1/2 = Sample Day ¦ Sample Day => 2040-01-02
*Holidays{U+000A}1/2 = Sample Day ¦ sample day => 
*Holidays{U+000A}1/2 = Sample Day ¦ SAMPLE DAY 2041 => 
*Holidays{U+000A}1/2 = Sample Day ¦ Sample Day 2041 => 2041-01-02
*Holidays{U+000A}1/2 = Sample Day ¦ 2041 Sample Day => 2041-01-02
*Holidays{U+000A}1/2 = Sample Day ¦ Sample Day 2041 noon => 2041-01-02 12:00:00
*Holidays{U+000A}1/2 = Sample Day ¦ Sample Day 41 => 
*Holidays{U+000A}2/29 = Leap Day ¦ Leap Day => 2040-02-29
*Holidays{U+000A}2/29 = Leap Day ¦ Leap Day 2041 => REJ
*Holidays{U+000A}2/29 = Leap Day ¦ Leap Day 2044 => 2044-02-29
*Holidays{U+000A}last Monday in May = Late May ¦ Late May 2041 => 2041-05-27
*Holidays{U+000A}4th Thursday in November = Fourth ¦ Fourth 2041 => 2041-11-28
*Holidays{U+000A}1*0:0:0:0:0:0*EASTER = Spring Feast ¦ Spring Feast 2041 => 2041-04-21
*Holidays{U+000A}1*0:0:0:0:0:0*EASTER,BD2 = Good Day ¦ Good Day 2041 => 
*Holidays{U+000A}1/2 = Fête d'été ¦ Fête d'été 2041 => 2041-01-02
*Holidays{U+000A}1/2 = 元日 ¦ 元日 2041 => 2041-01-02
*Holidays{U+000A}1/2 = Friday ¦ Friday => 2040-03-02
*Holidays{U+000A}1/2 = now ¦ now => 2040-02-28 10:20:30
*Holidays{U+000A}1/2 = A.B(C)+ ¦ A.B(C)+ 2041 => 2041-01-02
*Holidays{U+000A}1/2 = Day 7 ¦ Day 7 2041 => 2041-01-02
*Holidays{U+000A}1/2 = Same{U+000A}3/4 = Same ¦ Same => 2040-01-02
*Holidays{U+000A}4th Thursday in November = Harvest ¦ Harvest 2041 => 2041-11-28
*Holidays{U+000A}1/2 = Alpha{U+000A}1/2 = Beta ¦ Alpha 2041 => 2041-01-02
*Holidays{U+000A}1/2 = Alpha{U+000A}1/2 = Beta ¦ Beta 2041 => 2041-01-02
*Holidays{U+000A}1/2 = Alpha{U+000A}3/4 = Beta ¦ Beta 2041 => 2041-03-04
*Holidays{U+000A}2/30 = Never ¦ Never => REJ
*Holidays{U+000A}2041-07-09 = Once ¦ Once 2041 => 2041-07-09
*Holidays{U+000A}2041-07-09 = Once ¦ Once => 
"""),cols=("file","text"),pre=FILE)
G(P,"interactions","EC-MIX","Settings that act together",T("""
French ¦ US ¦ 3/4/2041 => 2041-03-04
French ¦ non-US ¦ 3/4/2041 => 2041-04-03
German ¦ US ¦ 3.4.2041 => 2041-03-04
German ¦ non-US ¦ 3.4.2041 => 2041-04-03
Russian ¦ non-US ¦ 31.12.2041 => 2041-12-31
Russian ¦ US ¦ 31.12.2041 => REJ
Turkish ¦ non-US ¦ 31.12.2041 => 2041-12-31
Polish ¦ non-US ¦ 31-12-2041 => 2041-12-31
French ¦ non-US ¦ tomorrow => REJ
French ¦ non-US ¦ 3 March 2041 => REJ
French ¦ non-US ¦ noon => REJ
French ¦ non-US ¦ 2041-04-03 => 2041-04-03
French ¦ non-US ¦ now => REJ
German ¦ non-US ¦ now => REJ
Spanish ¦ non-US ¦ epoch 1 => REJ
Dutch ¦ non-US ¦ 1st maart 2041 => REJ
Dutch ¦ non-US ¦ 5 pm => 
"""),cols=("language","order","text"),settings=[("Language","<language>"),("DateFormat","<order>")])
G(P,"interactions","EC-CLOCK","The fixed moment and zone decide words and missing fields",T("""
2041-12-31 23:59:59 ¦ Pacific/Kiritimati ¦ tomorrow => 2042-01-01
2041-12-31 23:59:59 ¦ Pacific/Kiritimati ¦ now UTC => 2041-12-31 09:59:59
2041-12-31 23:59:59 ¦ America/New_York ¦ now Asia/Tokyo => 2042-01-01 13:59:59
2041-12-31 23:59:59 ¦ America/New_York ¦ today Asia/Tokyo => 
2041-12-31 23:59:59 ¦ America/New_York ¦ Jan 1 => 2041-01-01
2041-12-31 23:59:59 ¦ America/New_York ¦ 5:00 => 2041-12-31 05:00:00
2041-12-31 23:59:59 ¦ America/New_York ¦ 5:00 Asia/Tokyo => 
2041-03-10 03:00:00 ¦ America/New_York ¦ 2:30 => REJ
2041-03-10 03:00:00 ¦ America/New_York ¦ in 1 day => 2041-03-11 03:00:00
2041-11-03 01:30:00 ¦ America/New_York ¦ now UTC => 
0001-01-02 00:00:00 ¦ Etc/UTC ¦ yesterday => REJ
0001-01-02 00:00:00 ¦ Etc/UTC ¦ tomorrow => 0001-01-03
9999-12-30 12:00:00 ¦ Etc/UTC ¦ tomorrow => 9999-12-31
9999-12-31 00:00:00 ¦ Etc/UTC ¦ tomorrow => REJ
9999-12-30 12:00:00 ¦ Etc/UTC ¦ next year => REJ
"""),cols=("clock","zone","text"))

r=[]
for c,vals in (("2040-02-29 12:00:00",(("day","2040-02-29"),("week","2040-02-29"),("month","2040-02-29"),("none","NONE"))),("2041-12-31 12:00:00",(("day","2041-12-31"),("week","2041-12-31"),("month","2041-12-31"))),("2042-01-01 12:00:00",(("day","NONE"),("week","2041-12-31"),("month","2042-01-31")))):
    for w,e in vals: r.append((c,w,"last day of every month","","",e))
for c,y in (("2040-07-01 12:00:00",2040),("2041-07-01 12:00:00",2041)):
    r.append((c,"year","last day of every month","","",", ".join(str(dt.date(y,m,cal.monthrange(y,m)[1])) for m in range(1,13))))
G(P,"effects","EC-RANGE","The range given to a repetition that names none",[(a,b,c,f) for a,b,c,d,e,f in r],verb="repeat0",cols=("clock","range","text"),then="dates",settings=[("RecurRange","<range>")])
G(P,"effects","EC-TRIES","The attempt limit",T("""
1 ¦ last day of every month ¦ 2041-01-01 ¦ 2041-03-05 => 2041-01-31, 2041-02-28
0 ¦ last day of every month ¦ 2041-01-01 ¦ 2041-03-05 => 
-1 ¦ last day of every month ¦ 2041-01-01 ¦ 2041-03-05 => 
x ¦ last day of every month ¦ 2041-01-01 ¦ 2041-03-05 => 
"""),verb="repeat",cols=("limit","text","from","to"),then="dates",settings=[("MaxRecurAttempts","<limit>")])
G(P,"effects","EC-BADNOW","Reading words after an impossible fixed moment was given",[(f,t,e) for f in ("2041-02-29-00:00:00","2041-13-01-00:00:00","2041-10-17-24:00:00") for t,e in (("now","2040-02-28 10:20:30" if not f.startswith("2041-10") else "2041-10-18"),("tomorrow","2040-02-29" if not f.startswith("2041-10") else "2041-10-19"),("2041-10-17","2041-10-17"))],cols=("moment","text"),settings=[("ForceDate","<moment>")])
G(P,"working-time","EC-ZERO","A working day that ends when it begins",T("""
08:00 ¦ 2041-10-17 12:00:00 ¦ 0:0:0:1:0:0:0 business => REJ
08:00 ¦ 2041-10-17 08:00:00 ¦ 0:0:0:0:1:0:0 business => REJ
08:00 ¦ 2041-10-17 08:00:00 ¦ 0:0:0:0:0:0:-1 business => REJ
"""),verb="shift",cols=("close","date","amount"),settings=[("WorkDayEnd","<close>")])
G(P,"working-time","EC-NOWORK","Every day is a holiday",T("""
2041-10-17 12:00:00 ¦ 0:0:0:1:0:0:0 business => REJ
2041-10-17 12:00:00 ¦ 0:0:0:-1:0:0:0 business => REJ
2041-10-17 12:00:00 ¦ 0:0:0:0:1:0:0 business => REJ
"""),verb="shift",cols=("date","amount"),pre=[('Given a configuration file with the text "*Holidays{U+000A}0:0:0:1*0:0:0 = Always"',lambda c:["load","*Holidays\n0:0:0:1*0:0:0 = Always"])],limit=10)
