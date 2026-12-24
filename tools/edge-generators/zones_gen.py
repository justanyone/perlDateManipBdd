from engine import Feature
import datetime as D, zoneinfo as Z
FAM="edge-zones"; U=D.timezone.utc
def zi(n): return Z.ZoneInfo(n)
def off(td,colon=True):
    s=int(td.total_seconds()); g="-" if s<0 else "+"; s=abs(s); t=f"{g}{s//3600:02d}:{s//60%60:02d}"
    return t+(f":{s%60:02d}" if s%60 else "")
def iso(t): return t.replace(tzinfo=None).isoformat(" ").rjust(19,"0")
def P(s): return D.datetime.fromisoformat(s)
def info(t,zone):  # aware utc -> (offset, abbr)
    l=t.astimezone(zi(zone)); return l,(l.utcoffset(),l.tzname(),bool(l.dst()))
def trans(zone,year):
    t=D.datetime(year,1,1,tzinfo=U); e=D.datetime(year+1,1,1,tzinfo=U); out=[]; p=info(t,zone)[1]
    while t<e:
        n=min(t+D.timedelta(hours=6),e); q=info(n,zone)[1]
        if q!=p:
            a,b=t,n
            while (b-a)>D.timedelta(seconds=1):
                m=a+D.timedelta(seconds=(b-a).total_seconds()//2)
                if info(m,zone)[1]==p: a=m
                else: b=m
            out.append((b,p,info(b,zone)[1])); p=info(b,zone)[1]; t=b
            continue
        t=n
    return out
LIST=[("America/Anchorage",1983),("America/Caracas",2007),("America/Caracas",2016),("America/Sao_Paulo",2018),("America/Santiago",2023),("America/Asuncion",2024),("America/Punta_Arenas",2016),("America/Mexico_City",2022),("America/Nuuk",2023),("America/Scoresbysund",2024),("America/Miquelon",1987),("America/Port-au-Prince",2016),("America/Adak",1983),("America/New_York",1942),("America/New_York",1945),("America/Los_Angeles",1974),("America/Phoenix",1944),("America/Indiana/Knox",2006),("America/Iqaluit",1999),("America/Vancouver",2026),
("Antarctica/Troll",2040),("Antarctica/Casey",2018),("Antarctica/Macquarie",2010),("Asia/Pyongyang",2015),("Asia/Pyongyang",2018),("Asia/Tehran",2022),("Asia/Amman",2022),("Asia/Damascus",2022),("Asia/Beirut",2023),("Asia/Gaza",2023),("Asia/Jerusalem",2040),("Asia/Dhaka",2009),("Asia/Colombo",2006),("Asia/Kolkata",1945),("Asia/Chita",2014),("Asia/Omsk",2016),("Asia/Hong_Kong",1941),("Asia/Singapore",1981),("Asia/Kabul",1945),("Asia/Almaty",2024),
("Africa/Cairo",2010),("Africa/Cairo",2023),("Africa/Casablanca",2026),("Africa/El_Aaiun",2024),("Africa/Juba",2021),("Africa/Khartoum",2017),("Africa/Sao_Tome",2018),("Africa/Sao_Tome",2019),("Africa/Windhoek",1994),("Africa/Windhoek",2017),("Africa/Monrovia",1972),("Africa/Johannesburg",1943),
("Atlantic/Azores",1983),("Atlantic/Stanley",2010),("Atlantic/Reykjavik",1968),
("Australia/Adelaide",2008),("Australia/Eucla",2009),("Australia/Lord_Howe",1985),("Australia/Perth",2006),
("Europe/London",1941),("Europe/London",1947),("Europe/London",1968),("Europe/London",1971),("Europe/Berlin",1945),("Europe/Berlin",1947),("Europe/Dublin",1916),("Europe/Lisbon",1992),("Europe/Lisbon",1996),("Europe/Moscow",1919),("Europe/Moscow",2011),("Europe/Moscow",2014),("Europe/Istanbul",2016),("Europe/Volgograd",2020),("Europe/Paris",1940),("Europe/Paris",1911),("Europe/Warsaw",1944),("Europe/Samara",2010),("Europe/Chisinau",2022),
("Pacific/Kwajalein",1993),("Pacific/Kiritimati",1994),("Pacific/Kiritimati",1995),("Pacific/Kanton",1994),("Pacific/Kanton",1995),("Pacific/Norfolk",2015),("Pacific/Norfolk",2040),("Pacific/Bougainville",2014),("Pacific/Tongatapu",2016),("Pacific/Fiji",2021),("Pacific/Apia",2021),("Pacific/Chatham",2040),("Pacific/Easter",2040),("Pacific/Marquesas",1912),("Pacific/Pitcairn",1998),("Pacific/Guam",1978),("Pacific/Noumea",1997),("Pacific/Honolulu",1947),
("America/Juneau",1867),("America/Juneau",1980),("Asia/Manila",1844),("America/Metlakatla",2015),("Asia/Tokyo",1948),("Asia/Shanghai",1988),("Asia/Riyadh",1947),("America/St_Johns",1988),("America/St_Johns",2011),("America/Havana",2012),("America/Argentina/San_Luis",2008),("Asia/Ulaanbaatar",2017),("Asia/Kathmandu",1920)]
F=[]
T=[]
for z,y in LIST:
    ts=trans(z,y)
    if not ts: print("no transitions",z,y)
    for x in ts: T.append((z,)+x)
print(len(T),"transitions")
f=Feature(FAM,"transition-instants","Universal instants on both sides of a rule change","""Each change is taken from the public record of one zone: permanent moves, war time,
half-hour and two-hour shifts, moves of the date line, daylight time below standard time.
The zone data release is tzdata2026c.""","ZON-INS")
rows=[]
for z,t,a,b in T: rows+=[(z,iso(t-D.timedelta(seconds=1))),(z,iso(t))]
def ins(r):
    l,(o,ab,dst)=info(P(r["universal"]).replace(tzinfo=U),r["zone"]); return f"{iso(l)} {ab} {off(o)}"
f.outline("The local clock one second before and at a change",['Then "<universal>" in "Etc/UTC" seen in "<zone>" ?local'],["zone","universal"],rows,ins,reason="The independent answer comes from the zone data of the test host, tzdata2026f. It keeps Atlantic/Reykjavik apart, where the reference data joins it to Africa/Abidjan.")
F.append(f)
f=Feature(FAM,"skipped-and-repeated-clocks","Local clocks that a change skips or repeats","""A skipped clock names no instant and is refused. A repeated clock names two; the
daylight or standard side is asked for.""","ZON-WALL")
gap=[];rep=[];amb=[]
for z,t,a,b in T:
    before=iso(t+a[0]); after=iso(t+b[0]); d=b[0]-a[0]
    if d>D.timedelta(0): 
        for w in (t+a[0],t+b[0]-D.timedelta(seconds=1)): gap.append((z,iso(w)))
    elif d<D.timedelta(0):
        w=iso(t+b[0]+(-d)/2 if (-d/2).microseconds==0 else t+b[0])
        for k in ("daylight","standard"): (rep if a[2]!=b[2] else amb).append((z,w[:19],k))
f.outline("The first and last second that a change skips",['When I read the date "<clock> <zone>"',"Then the request ?result"],["zone","clock"],gap,lambda r:"refused")
def side(r):
    z=zi(r["zone"]); w=P(r["clock"]); c=[]
    for fold in (0,1):
        t=w.replace(tzinfo=z,fold=fold); c.append((bool(t.dst()),t.tzname(),t.utcoffset()))
    want=r["side"]=="daylight"
    m=[x for x in c if x[0]==want]
    if len(m)!=1: return None
    return f"{m[0][1]} {off(m[0][2])} daylight {'yes' if want else 'no'}"
f.outline("The two readings of a clock that daylight saving repeats",['Then the rule in "<zone>" at wall time "<clock>" counted as <side> time ?rule'],["zone","clock","side"],rep,side,reason="The independent answer marks each side by its daylight flag in the zone data of the test host.")
f.outline("A clock repeated by a change that is not daylight saving",['Then the rule in "<zone>" at wall time "<clock>" counted as <side> time ?rule'],["zone","clock","side"],amb,None,note="Both periods have the same daylight flag. The standard side gives the earlier period and the daylight side the later one, as observed.")
F.append(f)
# --- date-values
f=Feature(FAM,"zone-changes-of-dates","Carry a date value from one zone to another","The instant stays the same; only the local reading changes.","ZON-CNV")
CV=[("2040-01-01 00:00:00","Pacific/Kiritimati","Pacific/Pago_Pago"),("2039-12-31 23:59:59","Pacific/Pago_Pago","Pacific/Kiritimati"),("2040-02-29 00:15:00","Asia/Kathmandu","America/St_Johns"),("2040-03-01 00:00:00","Asia/Tokyo","America/Los_Angeles"),("2039-03-01 00:00:00","Asia/Tokyo","America/Los_Angeles"),("2100-03-01 05:00:00","Asia/Tokyo","America/New_York"),("2040-03-11 01:59:59","America/New_York","Europe/London"),("2040-03-11 03:00:00","America/New_York","Europe/London"),("2040-03-25 00:59:59","Europe/London","America/New_York"),("2040-03-25 02:00:00","Europe/London","America/New_York"),("2040-10-28 02:00:00","Europe/London","America/New_York"),("2040-11-04 00:59:59","America/New_York","Europe/Paris"),("2040-11-04 02:00:00","America/New_York","Europe/Paris"),("2040-06-15 12:00:00","Australia/Eucla","Pacific/Chatham"),("2040-06-15 12:00:00","Pacific/Marquesas","Australia/Lord_Howe"),("2011-12-31 00:00:00","Pacific/Apia","Pacific/Pago_Pago"),("2011-12-29 23:59:59","Pacific/Apia","Pacific/Auckland"),("1970-01-01 00:00:00","Europe/London","Etc/UTC"),("1969-12-31 19:00:00","America/New_York","Europe/London"),("1883-11-18 12:00:00","America/New_York","Europe/London"),("1900-01-01 00:00:00","Asia/Kolkata","Etc/UTC"),("1972-01-06 23:59:59","Africa/Monrovia","Etc/UTC"),("0001-01-03 00:00:00","Asia/Tokyo","America/New_York"),("9998-07-01 06:00:00","America/Los_Angeles","Asia/Tokyo"),("2040-07-01 00:00:00","Etc/GMT+12","Etc/GMT-14"),("2040-07-01 00:00:00","Etc/GMT-14","Etc/GMT+12"),("2040-07-15 12:00:00","Europe/Dublin","Etc/UTC"),("2040-01-15 12:00:00","Europe/Dublin","Etc/UTC"),("2040-03-25 00:30:00","Antarctica/Troll","Etc/UTC"),("2040-03-25 03:00:00","Antarctica/Troll","Etc/UTC"),("2040-06-01 12:00:00","Asia/Pyongyang","Asia/Seoul"),("2016-06-01 12:00:00","Asia/Pyongyang","Asia/Seoul"),("1941-07-01 12:00:00","Europe/London","Etc/UTC"),("1970-07-01 12:00:00","Europe/London","Etc/UTC"),("2038-01-19 03:14:07","Etc/UTC","Asia/Kolkata"),("2038-01-19 03:14:08","Etc/UTC","America/St_Johns"),("2037-12-31 23:59:59","America/New_York","Australia/Sydney"),("2500-07-01 00:00:00","Australia/Sydney","America/New_York"),("2500-01-01 00:00:00","Australia/Sydney","America/New_York")]
def cnv(r):
    t=P(r["date"]).replace(tzinfo=zi(r["from"])).astimezone(zi(r["to"])); o=off(t.utcoffset()).replace(":","")
    return f"{iso(t)} {t.tzname()} {o}"
f.outline("The local reading in another zone",['Given the date "<date> <from>"','When I convert the date to "<to>"',"Then the date with its zone ?reading"],["date","from","to"],CV,cnv)
f.outline("There and back again",['Given the date "<date> <from>"','When I convert the date to "<to>"','When I convert the date to "<from>"',"Then the date with its zone ?reading"],["date","from","to"],CV[:32:2]+[("2040-11-04 01:30:00","America/New_York","Etc/UTC"),("2040-10-28 01:30:00","Europe/London","Asia/Tokyo"),("2040-04-01 01:45:00","Australia/Lord_Howe","Etc/UTC")],
  lambda r:(lambda t:f"{r['date']} {t.tzname()} {off(t.utcoffset()).replace(':','')}")(P(r["date"]).replace(tzinfo=zi(r["from"]),fold=1)),note="A repeated clock is read as standard time.")
rows=[("2040-11-04 05:30:00","America/New_York"),("2040-11-04 06:30:00","America/New_York"),("2040-10-28 00:30:00","Europe/London"),("2040-10-28 01:30:00","Europe/London"),("2040-03-31 14:45:00","Australia/Lord_Howe"),("2040-03-31 15:15:00","Australia/Lord_Howe"),("2011-12-30 09:59:59","Pacific/Apia"),("2011-12-30 10:00:00","Pacific/Apia"),("2014-10-25 21:30:00","Europe/Moscow"),("2014-10-25 22:30:00","Europe/Moscow")]
f.outline("Universal time through a repeated hour and back",['Given the date "<date> Etc/UTC"','When I convert the date to "<zone>"',"Then the date with its zone ?reading",'Then the date in universal time ?universal'],["date","zone"],rows,
 lambda r:(lambda t:{"reading":f"{iso(t)} {t.tzname()} {off(t.utcoffset()).replace(':','')}","universal":r["date"]})(P(r["date"]).replace(tzinfo=U).astimezone(zi(r["zone"]))))
rows=[("2040-07-01 12:00:00 EDT","2040-07-01 16:00:00"),("2040-01-01 12:00:00 EST","2040-01-01 17:00:00"),("2040-07-01 12:00:00 EST",None),("2040-01-01 12:00:00 EDT",None),("2040-11-04 01:30:00 EDT","2040-11-04 05:30:00"),("2040-11-04 01:30:00 EST","2040-11-04 06:30:00"),("2040-03-11 02:30:00 EST",None),("2040-03-11 02:30:00 EDT",None),("2040-07-01 12:00:00 BST","2040-07-01 11:00:00"),("2040-01-01 12:00:00 BST",None),("2040-07-01 12:00:00 CEST","2040-07-01 10:00:00"),("2040-01-01 12:00:00 CET","2040-01-01 11:00:00"),("2040-01-01 12:00:00 Z","2040-01-01 12:00:00"),("2040-01-01 12:00:00 GMT","2040-01-01 12:00:00"),("2040-01-01 12:00:00 +0530","2040-01-01 06:30:00"),("2040-01-01 12:00:00 +05:45","2040-01-01 06:15:00"),("2040-01-01 12:00:00 -0330","2040-01-01 15:30:00"),("2040-01-01 12:00:00 -00:30",None),("2040-01-01 12:00:00 +14:00","2039-12-31 22:00:00"),("2040-12-31 12:00:00 -12:00","2041-01-01 00:00:00"),("2040-02-29 23:00:00 -0100","2040-03-01 00:00:00"),("2040-01-01 12:00:00 +15:00",None),("2040-01-01 12:00:00 +24:00","refused"),("2040-01-01 12:00:00 +05:60","refused"),("2040-01-01 12:00:00 +0000","2040-01-01 12:00:00"),("2040-01-01 12:00:00 -0000","2040-01-01 12:00:00"),("2040-01-01 12:00:00 Etc/GMT+5","2040-01-01 17:00:00"),("2040-01-01 12:00:00 Etc/GMT-5","2040-01-01 07:00:00"),("2040-01-01 12:00:00 UTC","2040-01-01 12:00:00"),("2040-01-01 12:00:00 NST","2040-01-01 15:30:00"),("2040-01-01 12:00:00 JST","2040-01-01 03:00:00"),("2040-01-01 12:00:00 IST",None),("2040-07-01 12:00:00 IST",None),("2040-01-01 12:00:00 CST",None),("2040-01-01 12:00:00 america/new_york","2040-01-01 17:00:00"),("2040-01-01 12:00:00 XYZ","refused"),("2040-01-01 12:00:00 America/Nowhere","refused"),("2040-01-01 12:00:00 -0500 EST","2040-01-01 17:00:00"),("2040-01-01 12:00:00 -0500 (EST)","2040-01-01 17:00:00"),("2040-01-01 12:00:00 -0600 EST","refused"),("2040-07-01 12:00:00 -0500 EST",None),("2040-06-15 12:00:00 +10:30","2040-06-15 01:30:00"),("2040-06-15 12:00:00 +12:45","2040-06-14 23:15:00"),("2040-06-15 12:00:00 -09:30","2040-06-15 21:30:00")]
EX={a:b for a,b in rows}
f.outline("A local clock within a day of the supported range",['When I read the date "<date> <zone>"',"Then the request ?result"],["date","zone"],[(a,b) for a in ("0001-01-01 00:00:00","0001-01-01 23:59:59","0001-01-02 00:00:00","0001-01-02 12:00:00","9999-12-30 23:59:59","9999-12-31 00:00:00","9999-12-31 00:00:01","9999-12-31 23:59:59") for b in ("Etc/UTC","Asia/Tokyo","America/Los_Angeles")],None,note="Every zone is certain to work from 0001-01-02 through 9999-12-30; outside that the answer depends on the offset.")
f.outline("A zone abbreviation or offset fixes the instant",['When I read the date "<text>"',"Then the request ?clock","Then the date in universal time ?instant"],["text"],[(a,) for a,b in rows if b!="refused"],lambda r:{"instant":EX[r["text"]]},reason="In the tz database Etc/GMT+5 lies five hours west of Greenwich.")
f.outline("A zone ending that names no zone at that date",['When I read the date "<text>"',"Then the request ?instant"],["text"],[(a,) for a,b in rows if b=="refused"],lambda r:EX[r["text"]])
f.outline("The last supported year in zones with and without daylight time",['When I read the date "<date> <zone>"',"Then the request ?result"],["date","zone"],[(t,z) for z in ("America/New_York","Europe/London","Australia/Sydney","Asia/Tokyo","America/Phoenix") for t in ("9998-07-01 06:00:00","9998-12-31 12:00:00","9999-01-15 06:00:00","9999-07-01 06:00:00","9999-12-29 06:00:00")],lambda r:r["date"],note="The manual promises every date up to December 30, 9999.",reason="The reference refuses the whole year in a zone that keeps changing its clock.")
f.script("Setting a zone keeps the clock and converting keeps the instant",['Given the date "2040-07-01 12:00:00 America/New_York"','When I set the zone to "Europe/London"',"Then the date with its zone ?","Then the date in universal time ?",'When I convert the date to "America/New_York"',"Then the date with its zone ?","Then the date in universal time ?"])
f.script("Setting a zone on a clock which that zone skips",['Given the date "2040-03-11 02:30:00 Etc/UTC"','When I set the zone to "America/New_York"',"Then the request ?","Then the date ?"])
f.script("Setting a zone on a clock which that zone repeats",['Given the date "2040-11-04 01:30:00 Etc/UTC"','When I set the zone to "America/New_York" in daylight time',"Then the date with its zone ?","Then the date in universal time ?",'When I set the zone to "America/Chicago" in standard time',"Then the date with its zone ?","Then the date in universal time ?"])
f.script("A conversion to an unknown zone blocks the date until it is read again",['Given the date "2040-07-01 12:00:00 America/New_York"','When I convert the date to "Mars/Base"',"Then the request ?","Then the date ?",'When I convert the date to "Asia/Tokyo"',"Then the request ?",'When I read the date "2040-07-01 12:00:00 America/New_York"','When I convert the date to "Asia/Tokyo"',"Then the date ?"])
f.script("Two clocks that show the same reading in different zones",['Given the date "2040-07-01 12:00:00 America/New_York"','Given the second date "2040-07-01 12:00:00 Europe/London"',"Then the date compared with the second date ?","Then the exact difference from the date to the second date ?"])
f.script("Equal instants compare as equal over the date line",['Given the date "2040-01-01 01:00:00 Pacific/Kiritimati"','Given the second date "2039-12-31 00:00:00 Pacific/Pago_Pago"',"Then the date compared with the second date ?","Then the exact difference from the date to the second date ?"])
f.script("The two readings of a repeated clock are an hour apart",['Given the date "2040-11-04 01:30:00 EDT"','Given the second date "2040-11-04 01:30:00 EST"',"Then the date compared with the second date ?","Then the exact difference from the date to the second date ?","Then the semi difference from the date to the second date ?"],tags="@suspected-bug",note="The comparison looks only at the clock reading when both dates have one zone.")
F.append(f)
# --- epoch
f=Feature(FAM,"epoch-seconds","Seconds since 1970 in many zones","The count starts at 1970-01-01 00:00:00 universal time and has no leap seconds.","ZON-EPO")
rows=[("1970-01-01 00:00:00","Etc/UTC"),("1969-12-31 23:59:59","Etc/UTC"),("1970-01-01 00:00:00","Europe/London"),("1970-01-01 05:30:00","Asia/Kolkata"),("1969-12-31 19:00:00","America/New_York"),("1901-12-13 20:45:52","Etc/UTC"),("1901-12-13 20:45:51","Etc/UTC"),("2038-01-19 03:14:07","Etc/UTC"),("2038-01-19 03:14:08","Etc/UTC"),("2106-02-07 06:28:15","Etc/UTC"),("2106-02-07 06:28:16","Etc/UTC"),("2016-12-31 23:59:59","Etc/UTC"),("2017-01-01 00:00:00","Etc/UTC"),("2000-02-29 12:00:00","Pacific/Auckland"),("2040-03-11 01:59:59","America/New_York"),("2040-03-11 03:00:00","America/New_York"),("2040-11-04 01:30:00","America/New_York"),("2040-11-04 02:00:00","America/New_York"),("1883-11-18 12:04:00","America/New_York"),("1900-01-01 00:00:00","Asia/Kolkata"),("0001-01-02 00:00:00","Etc/UTC"),("9999-12-31 00:00:00","Etc/UTC"),("2011-12-31 00:00:00","Pacific/Apia"),("1582-10-10 00:00:00","Etc/UTC")]
f.outline("The epoch second of a local clock",['Given the date "<date> <zone>"',"Then the epoch second of the date ?seconds"],["date","zone"],rows,lambda r:int((P(r["date"]).replace(tzinfo=zi(r["zone"]),fold=1)-D.datetime(1970,1,1,tzinfo=U)).total_seconds()))
rows=[(n,z) for z in ("Etc/UTC","America/New_York","Asia/Kolkata","Pacific/Apia") for n in (0,-1,2147483647,2147483648,-2147483649,4294967296)]+[(2235619800,"America/New_York"),(2235621599,"America/New_York"),(2235621600,"America/New_York"),(2235623400,"America/New_York"),(2215061999,"America/New_York"),(2215062000,"America/New_York"),(1325239199,"Pacific/Apia"),(1325239200,"Pacific/Apia"),(253402214400,"Etc/UTC"),(-62135510400,"Etc/UTC")]
for z,t,a,b in T:
    if z in("America/Sao_Paulo","Asia/Pyongyang","Antarctica/Troll"): rows+=[(int(t.timestamp())-1,z),(int(t.timestamp()),z)]
def fe(r):
    t=(D.datetime(1970,1,1,tzinfo=U)+D.timedelta(seconds=int(r["seconds"]))).astimezone(zi(r["zone"])); return {"date":iso(t),"again":r["seconds"]}
f.outline("The local clock at an epoch second",['Given the clock is "2040-02-28 10:20:30 <zone>"','When the date is made from <seconds> epoch seconds',"Then the date ?date","Then the epoch second of the date ?again"],["seconds","zone"],rows,fe)
F.append(f)
# --- names
f=Feature(FAM,"zone-names-and-lists","Zone names, offsets and yearly change lists","Offsets east of Greenwich are positive; names of the form Etc/GMT+5 count the other way.","ZON-NAM")
f.outline("Find a zone from a name, an abbreviation or an offset",['Then the zone named by "<hints>" ?zone'],["hints"],[(x,) for x in ("America/New_York","america/new_york","US/Eastern","GB","Zulu","Z","UTC","GMT","GMT+5","Etc/GMT+5","Etc/GMT-14","EST","EDT","EST5EDT","CST","CDT","IST","BST","MSK","AEST","AEDT","ACST","NZST","NZDT","HST","AKST","+0530","+05:45","-0330","+1400","-1200","+1245","-09:30","+0845","+1030","+0000","-0000","+05:30:00","Asia/Calcutta","Asia/Katmandu","Asia/Saigon","Europe/Kiev","Europe/Kyiv","Turkey","Eire","PRC","Navajo","America/Godthab","Pacific/Enderbury")])
f.outline("A hint about daylight time or the date changes the zone found",['Then the zone named by "<hints>" ?zone'],["hints"],[(x,) for x in ("EST, stdonly","EST, dstonly","EDT, stdonly","EDT, dstonly","-0400, stdonly","-0400, dstonly","-0400, std","-0400, dst","+0100, stdonly","+0100, dstonly","+0200, dstonly","+1000, dstonly","+1100, dstonly","-0500, dstonly","IST, dstonly","IST, stdonly","BST, stdonly","BST, dstonly")])
def hint(r):
    got=r["_got"]["zone"]
    if got[0]!="V" or got[1] in("Z",): return None
    h=r["hints"].split(", "); t=P(h[1]).replace(tzinfo=zi(got[1])); ok=t.tzname()==h[0] or off(t.utcoffset()).replace(":","")==h[0]
    return got[1] if ok else "a zone with that label on that date"
f.outline("The zone found for a label on a date",['Then the zone named by "<hints>" ?zone'],["hints"],[(f"{a}, {b} 12:00:00",) for a,bs in (("EST",("2040-01-15","2040-07-15","1974-01-15")),("EDT",("2040-07-15","2040-01-15","1974-01-15")),("BST",("2040-07-15","2040-01-15","1970-01-15")),("GMT",("2040-01-15","2040-07-15")),("MSK",("2012-01-15","2020-01-15")),("WET",("2040-01-15",)),("CET",("1994-01-15","2040-01-15")),("IST",("2040-01-15","2040-07-15","1944-01-15")),("-0400",("2040-07-15","2040-01-15")),("+0530",("2040-01-15","1990-01-15")),("+0545",("1985-01-15","2040-01-15")),("+1245",("2040-06-15","2040-01-15")),("+1345",("2040-01-15","2040-06-15")),("HKT",("2040-01-15",)),("KST",("2040-01-15",)),("+0830",("2016-01-15","2040-01-15")),("-0430",("2010-01-15","2040-01-15"))) for b in bs],hint)
f.outline("A hint that no zone fits",['Then the zone named by "<hints>" ?zone'],["hints"],[(x,) for x in ("XST","America/Atlantis","+2500","+0560","+1430","-1300","+0010","5","+")])
f.outline("The sign of a zone name in the Etc area",['Then the rule in "<zone>" at universal time "2040-01-01 00:00:00" ?rule'],["zone"],[(x,) for x in ("Etc/GMT","Etc/GMT0","Etc/GMT+1","Etc/GMT-1","Etc/GMT+12","Etc/GMT-14")],lambda r:(lambda t:f"{r['_got']['rule'][1].split()[0]} {off(t.utcoffset())} daylight no")(D.datetime(2040,1,1,tzinfo=U).astimezone(zi(r["zone"]))),reason="In the tz database the names count hours west of Greenwich.")
def ch(r):
    return "; ".join(f"{iso(t)} {b[1]} {off(b[0])}" for t,a,b in trans(r["zone"],int(r["year"]))) or "none"
rows=[("Africa/Casablanca",2030),("Africa/Cairo",2010),("Africa/Cairo",2014),("Africa/Cairo",2024),("Asia/Gaza",2011),("Asia/Tokyo",2040),("Asia/Hong_Kong",1941),("Europe/London",1947),("Europe/London",1969),("Europe/Berlin",1945),("Europe/Moscow",1919),("Europe/Moscow",1981),("Antarctica/Troll",2039),("Antarctica/Troll",2005),("America/Argentina/San_Luis",2008),("America/Sao_Paulo",2020),("Pacific/Fiji",2014),("Pacific/Kwajalein",1993),("Etc/GMT-14",2040),("Asia/Tehran",2021),("Asia/Tehran",2023),("America/Vancouver",2026),("America/Vancouver",2027),("Europe/Lisbon",1943),("America/New_York",2037),("America/New_York",2038),("America/New_York",2100),("Australia/Sydney",2100),("Asia/Jerusalem",2100),("Asia/Jerusalem",2039)]
f.outline("Every change of a zone during one year",['Then the list of changes in "<zone>" during <year> ?changes'],["zone","year"],rows,ch,reason="The independent answer comes from the zone data of the test host, tzdata2026f.")
F.append(f)
if __name__=="__main__":
    for f in F: f.build().emit().report(12,120)
