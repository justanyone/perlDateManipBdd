from gen import *
from lang import L
import datetime as dt, unicodedata
P="edge-language"; C="2041-10-17 09:00:00"
def plain(s):
    s=s.translate(str.maketrans({"ø":"o","ł":"l","ı":"i","Ø":"O","Ł":"L"}))
    return "".join(c for c in unicodedata.normalize("NFD",s) if not unicodedata.combining(c))
CODE=dict(Catalan="CA",Danish="DA",Dutch="NL",English="EN",Finnish="FI",French="FR",German="DE",Italian="IT",Norwegian="NO",Polish="PL",Portuguese="PT",Romanian="RO",Russian="RU",Spanish="ES",Swedish="SV",Turkish="TR")
for name,l in L.items():
    c=CODE[name]; S=[("Language",name),("DateFormat","non-US")]; F=name.lower()
    ms,mm=l["ms"].split(),l["m"].split(); ds,dd=l["ds"].split(),l["d"].split()
    dates=l["date"].split("|"); dows=l["dow"].split("|")
    rows=[]
    for i in range(12):
        f=dates[i%len(dates)]; d=[31,28,31,30,31,30,31,31,30,31,30,31][i]
        rows.append((f.format(d=d,m=mm[i],y=2041),f"2041-{i+1:02d}-{d:02d}"))
        if ms[i]!=mm[i]: rows.append((f"{d} {ms[i]} 2041",f"2041-{i+1:02d}-{d:02d}"))
        if i in(1,9): rows.append((f"{d} {mm[i].upper()} 2041",f"2041-{i+1:02d}-{d:02d}"))
        if plain(mm[i])!=mm[i] and name!="Russian": rows.append((f"{d} {plain(mm[i])} 2041",f"2041-{i+1:02d}-{d:02d}"))
        if unicodedata.normalize("NFD",mm[i])!=mm[i]: rows.append((disp(f"{d} {unicodedata.normalize('NFD',mm[i])} 2041"),f"2041-{i+1:02d}-{d:02d}"))
    rows.append((dates[0].format(d=29,m=mm[1],y=2041),"REJ")); rows.append((dates[0].format(d=31,m=mm[3],y=2041),"REJ")); rows.append((dates[0].format(d=32,m=mm[9],y=2041),"REJ"))
    for i,t in enumerate(l["ord"].split("|")): rows.append((t,f"2041-10-{i+1:02d}"))
    rows=list(dict.fromkeys(rows))
    G(P,F,f"EL-{c}-DATE",f"{name} dates: every month, short names, accents and impossible days",rows,settings=S,clock=C)
    rows=[]
    for i in range(7):
        d=14+i; f=dows[i%len(dows)]
        rows.append((f.format(w=dd[i],d=d,m=mm[9],y=2041),f"2041-10-{d}"))
        rows.append((f"{ds[i]} {d} {mm[9]} 2041",f"2041-10-{d}"))
        if i in(2,6): rows.append((dows[0].format(w=dd[(i+3)%7],d=d,m=mm[9],y=2041),"REJ"))
        rows.append((dd[i],f"2041-10-{d}"))
        if plain(dd[i])!=dd[i] and name!="Russian": rows.append((f"{plain(dd[i])} {d} {mm[9]} 2041",f"2041-10-{d}"))
    rows.append((l["nth"].split("|")[0],"2041-10-07")); rows+= [(x,"2041-10-07") for x in l["nth"].split("|")[1:]]
    rows+=[(x,"2041-10-28") for x in l["lastn"].split("|")]
    G(P,F,f"EL-{c}-DAY",f"{name} weekdays: agreement with the date, short names and counted weekdays",list(dict.fromkeys(rows)),settings=S,clock=C)
    R=dict(today="2041-10-17",tom="2041-10-18",yes="2041-10-16",dat="2041-10-19",dby="2041-10-15",now=C,in3d="2041-10-20 09:00:00",ago3d="2041-10-14 09:00:00",in2w="2041-10-31 09:00:00",ago5h="2041-10-17 04:00:00",in5h="2041-10-17 14:00:00",in6mo="2042-04-17 09:00:00",ago1y="2040-10-17 09:00:00",nextmon="2041-10-21",lastmon="2041-10-14",nextwk="2041-10-24",lastmo="2041-09-17",nexty="2042-10-17")
    rows=[]
    for k,e in R.items():
        for x in l[k].split("|"):
            rows.append((x,e))
        if k in("today","tom","yes"): 
            x=l[k].split("|")[0]; rows.append((x[0].upper()+x[1:],e)); 
            if name!="Turkish": rows.append((x.upper(),e))
            if plain(x)!=x and name!="Russian": rows.append((plain(x),e))
    G(P,F,f"EL-{c}-REL",f"{name} relative days, offsets, next and last",list(dict.fromkeys(rows)),settings=S,clock=C)
    B="2041-10-17 01:02:03"; D="2041-10-17 "
    rows=[]
    for x in l["noon"].split("|"): rows.append((x,B,D+"12:00:00"))
    for x in l["mid"].split("|"): rows.append((x,B,D+"00:00:00"))
    for a in l["at"].split("|"):
        rows.append((a.format(t="5:06"),B,D+"05:06:00")); rows.append((a.format(t="23:59:59"),B,D+"23:59:59")); rows.append((a.format(t="25:00"),B,"REJ"))
    for x in l["am"].split("|"): rows.append((x,B,D+"05:06:00"))
    for x in l["pm"].split("|"): rows.append((x,B,D+"17:06:00"))
    for x in l["hm"].split("|"): rows.append((x,B,D+("17:06:00" if "06" in x else "17:00:00")))
    rows+=[("17:06",B,D+"17:06:00"),("5:06 pm",B,D+"17:06:00" if name=="English" else None),("5:06 am",B,D+"05:06:00" if name=="English" else None),("24:00",B,D+"00:00:00")]
    G(P,F,f"EL-{c}-TIME",f"{name} times of day",list(dict.fromkeys(rows)),verb="read-time",cols=("text","base"),settings=S,clock=C)
    a=l["at"].split("|")[0].format(t="5:06"); dstr=dates[0].format(d=17,m=mm[9],y=2041)
    rows=[(f"{dstr} {a}",D+"05:06:00"),(f"{a} {dstr}",D+"05:06:00"),(f"{dstr} 17:06:07",D+"17:06:07"),(f"{dows[0].format(w=dd[3],d=17,m=mm[9],y=2041)} 17:06",D+"17:06:00"),
      (f"{l['tom'].split('|')[0]} {a}","2041-10-18 05:06:00"),(f"{l['tom'].split('|')[0]} {l['noon'].split('|')[0]}","2041-10-18 12:00:00"),(f"{l['yes'].split('|')[0]} {l['mid'].split('|')[0]}","2041-10-16"),
      (f"{dstr} {a} EST",D+"05:06:00"),(f"{ds[3]} {ms[9]} 17 17:06:07 UTC 2041",D+"17:06:07"),(f"2041-10-17T17:06:07",D+"17:06:07"),("17/10/2041 17:06",D+"17:06:00"),("17.10.2041","2041-10-17"),("17.10.2041 17:06",D+"17:06:00")]
    G(P,F,f"EL-{c}-JOIN",f"{name} dates and relative days joined with a time",list(dict.fromkeys(rows)),settings=S,clock=C)
    U=["%d:0:0:0:0:0:0","0:%d:0:0:0:0:0","0:0:%d:0:0:0:0","0:0:0:%d:0:0:0","0:0:0:0:%d:0:0","0:0:0:0:0:%d:0","0:0:0:0:0:0:%d"]
    rows=[(x,U[i]%(i+2)) for i,x in enumerate(l["dur"].split("|"))]+[(x,U[i]%1) for i,x in enumerate(l["dur1"].split("|"))]
    rows+=[(x,"0:0:0:2:3:0:0") for x in l["mix"].split("|")]+[(x,"0:0:0:5:0:0:0 b") for x in l["biz"].split("|")]
    rows+=[(l["ago3d"].split("|")[0],"0:0:0:-3:0:0:0"),(l["in3d"].split("|")[0],"0:0:0:3:0:0:0"),(l["dur"].split("|")[3].upper(),"0:0:0:5:0:0:0")]
    G(P,F,f"EL-{c}-DUR",f"{name} durations in every unit, singular and plural",list(dict.fromkeys(rows)),verb="duration",then="duration",settings=S,clock=C)
    rows=[(x,"2041-10-30","2041-11-02","2041-10-30, 2041-10-31, 2041-11-01, 2041-11-02") for x in l["every"].split("|")]
    rows+=[(x,"2041-10-28","2041-11-05","2041-10-28, 2041-10-31, 2041-11-03") for x in l["every3"].split("|")]
    rows+=[(l["lastday"],"2041-01-01","2041-04-30","2041-01-31, 2041-02-28, 2041-03-31, 2041-04-30")]
    G(P,F,f"EL-{c}-REP",f"{name} repetitions",rows,verb="repeat",cols=("text","from","to"),then="dates",settings=S,clock=C)
