from obs import run
A=['an undefined value','the number 20411017','the number 2041.5','the number 0','an array reference','an object that reads as 2041-10-17']
E=['a character string','a character string with the wide flag','UTF-8 bytes','UTF-8 bytes with the wide flag']
q=[{"op":"native.read","argument":a} for a in A]+[{"op":"native.read","argument":a,"language":"French"} for a in E]+[{"op":"native.read","argument":'a wide character string',"language":"Russian"}]
q+=[{"op":"native.contexts","text":t} for t in("2041-10-17 05:06:07","2041-02-30")]+[{"op":"native.caller","text":t} for t in("Oct, 17 2041","31 février","17. Oct 2041")]
q+=[{"op":"native.error","text":t} for t in("","rubbish","2041-02-30","Friday 17 October 2041","in 99999 years","10:00 in 2 hours","in 2 days on Friday")]
for a,b in zip(q,run(q,"edge-native")): print({k:v for k,v in a.items() if k!="op"},b)
