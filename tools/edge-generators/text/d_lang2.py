from gen import *
from lang import L
from d_lang1 import CODE
import datetime as dt
NOMF="tammikuu helmikuu maaliskuu huhtikuu toukokuu kesäkuu heinäkuu elokuu syyskuu lokakuu marraskuu joulukuu"
P="edge-language"; C="2041-10-17 09:00:00"
def hx(b): return b.hex(" ").upper()
# text, expected
WORDS=[("Catalan","7 març 2041","2041-03-07","iso-8859-1 iso-8859-15 cp1252"),("Danish","søndag 20. oktober 2041","2041-10-20","iso-8859-1 cp1252 iso-8859-15"),
("Finnish","tänään","2041-10-17","iso-8859-1 iso-8859-15"),("French","31 août 2041","2041-08-31","iso-8859-1 iso-8859-15 cp1252 cp850"),("French","25 décembre 2041","2041-12-25","iso-8859-1 cp1252"),
("German","15 März 2041","2041-03-15","iso-8859-1 iso-8859-15 cp1252 cp850"),("German","übermorgen","2041-10-19","iso-8859-1 cp1252"),
("Italian","lunedì 14 ottobre 2041","2041-10-14","iso-8859-1 cp1252"),("Norwegian","lørdag 19 oktober 2041","2041-10-19","iso-8859-1 cp1252"),
("Polish","15 września 2041","2041-09-15","iso-8859-2 cp1250 iso-8859-16"),("Polish","środa 16 października 2041","2041-10-16","iso-8859-2 cp1250"),
("Portuguese","amanhã","2041-10-18","iso-8859-1 cp1252"),("Portuguese","15 março 2041","2041-03-15","iso-8859-1 cp1252"),
("Romanian","sâmbătă 19 octombrie 2041","2041-10-19","iso-8859-16 iso-8859-2 cp1250"),
("Russian","15 марта 2041","2041-03-15","iso-8859-5 koi8-r cp1251 cp866"),("Russian","завтра","2041-10-18","iso-8859-5 koi8-r cp1251 cp866"),("Russian","среда, 16 октября 2041","2041-10-16","iso-8859-5 koi8-r cp1251"),
("Spanish","mañana","2041-10-18","iso-8859-1 cp1252 iso-8859-15"),("Spanish","miércoles 16 octubre 2041","2041-10-16","iso-8859-1 cp1252"),
("Swedish","lördag 19 oktober 2041","2041-10-19","iso-8859-1 iso-8859-15"),
("Turkish","15 Ağustos 2041","2041-08-15","iso-8859-9 cp1254"),("Turkish","dün","2041-10-16","iso-8859-9 iso-8859-1")]
for enc_of,pid,title in ((lambda e:e,"EL-ENC-NAMED","Bytes read under the encoding that was named"),(lambda e:"{nothing}","EL-ENC-AUTO","Bytes read with the encodings a language tries by itself")):
    rows=[]
    for lg,t,e,encs in WORDS:
        for enc in ["utf-8",*encs.split()]:
            try: b=t.encode(enc)
            except UnicodeEncodeError: continue
            r=(lg,enc_of(enc),hx(b),e)
            if r not in rows: rows.append(r)
    G(P,"encodings",pid,title,rows,verb="read-bytes",cols=("language","encoding","bytes"),settings=[("Language","<language>"),("Encoding","<encoding>"),("DateFormat","non-US")],clock=C)
rows=[("French","utf-16",hx("31 août 2041".encode("utf-16")),"2041-08-31"),("French","utf-16le",hx("31 août 2041".encode("utf-16-le")),"2041-08-31"),("French","utf-16be",hx("31 août 2041".encode("utf-16-be")),"2041-08-31"),
("English","utf-16",hx("17 October 2041".encode("utf-16")),"2041-10-17"),("English","utf-32",hx("17 October 2041".encode("utf-32")),"2041-10-17"),
("English","ascii",hx(b"17 October 2041"),"2041-10-17"),("English","utf-16",hx(b"17 October 2041"),"REJ"),
("French","iso-8859-1",hx("31 août 2041".encode()),"REJ"),("Russian","cp1251",hx("15 марта 2041".encode("koi8-r")),"REJ"),("Russian","koi8-r",hx("15 марта 2041".encode("cp1251")),"REJ"),
("French","utf-8",hx("31 août 2041".encode("latin1")),"REJ"),("French","utf-8",hx("31 août 2041".encode())[:-3*7]+"","REJ"),
("French","utf-8","33 31 20 61 6F C3 74 20 32 30 34 31","REJ"),("French","utf-8","33 31 20 61 6F C0 AF 74 20 32 30 34 31","REJ"),
("English","utf-8","EF BB BF "+hx(b"17 October 2041"),"REJ"),("English","utf-8",hx(b"17 October 2041")+" FF","REJ"),("English","utf-8",hx(b"17")+" 80 "+hx(b"October 2041"),"REJ"),
("English","utf-8","ED A0 80 "+hx(b" 2041-10-17"),"REJ"),("English","ascii",hx(b"17 October 2041")+" E9","REJ"),("English","iso-8859-1",hx(b"17\xa0October\xa02041"),None),
("English","{nothing}",hx("17\u00a0October\u00a02041".encode()),None),("English","{nothing}",hx(b"17\xa0October\xa02041"),None),
("Russian","{nothing}","FF FE FD","REJ"),("English","cp037",hx("17 October 2041".encode("cp037")),"2041-10-17"),("English","shiftjis",hx(b"17 October 2041"),"2041-10-17")]
rows=[(a,b,c.strip(),d) for a,b,c,d in rows]
G(P,"encodings","EL-ENC-ODD","Wide, wrong, broken and marked bytes",rows,verb="read-bytes",cols=("language","encoding","bytes"),settings=[("Language","<language>"),("Encoding","<encoding>"),("DateFormat","non-US")],clock=C)
OUTW=[("French","2041-08-15","%B","août"),("French","2041-02-15","%B","février"),("German","2041-03-15","%B","März"),("Spanish","2041-10-16","%A","Miércoles"),("Danish","2041-10-20","%A","Søndag"),("Swedish","2041-10-19","%A","Lördag"),("English","2041-10-17","%A %B","Thursday October")]
rows=[]
for lg,d,p,t in OUTW:
    for enc in ("{nothing}","utf-8","iso-8859-1",",iso-8859-1","iso-8859-1,","utf-8,iso-8859-1",",utf-16le"):
        out="utf-8" if enc in("{nothing}","iso-8859-1,") else enc.split(",")[-1]
        rows.append((lg,enc,d,p,t.encode(out).hex().upper()))
for enc,out in (("{nothing}","utf-8"),("koi8-r","koi8-r"),("cp1251","cp1251"),(",cp1251","cp1251"),("koi8-r,","utf-8")):
    rows.append(("Russian",enc,"2041-03-15","%B","марта".encode(out).hex().upper()))
for enc,out in (("{nothing}","utf-8"),("iso-8859-2","iso-8859-2"),(",iso-8859-2","iso-8859-2")):
    rows.append(("Polish",enc,"2041-10-16","%A","środa".encode(out).hex().upper()))
G(P,"encodings","EL-ENC-OUT","Bytes written under each output encoding",rows,verb="write-bytes",cols=("language","encoding","date","pattern"),settings=[("Language","<language>"),("Encoding","<encoding>")],clock=C)
G(P,"encodings","EL-ENC-RESET","A change of language after the encoding was set",[],clock=C) if False else None
for name,l in L.items():
    c=CODE[name]; mm=(NOMF if name=="Finnish" else l["m"]).split(); dd=l["d"].split(); rows=[]
    for i in range(12):
        d=dt.date(2041,i+1,3*i+1 if 3*i+1<29 else 28); 
        rows.append((str(d),"%A %e %B",f"{dd[d.weekday()]} {d.day:2d} {mm[i]}"))
        rows.append((str(d),"%a %b",None))
    for d in (1,3,21,22,23,31): rows.append((f"2041-10-{d:02d}","%E",None))
    G(P,name.lower(),f"EL-{c}-OUT",f"{name} names and ordinals in written dates",rows,verb="write",cols=("date","pattern"),settings=[("Language",name)],clock=C)
