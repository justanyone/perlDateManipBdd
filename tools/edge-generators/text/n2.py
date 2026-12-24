from n import go, L1
import sys
print("=======")
S="shift"; b1="0:0:0:0:2:0:0 business"; d="2041-10-18 16:00:00"
go([],[["set","WorkDayEnd","7:00"],["get","WorkDayEnd"],["get","WorkDayBeg"]])
for n,v in (("WorkDayEnd","7:00"),("WorkDayBeg","18:00"),("WorkDayBeg","24:00"),("WorkWeekBeg","6"),("WorkWeekEnd","0"),("WorkDayEnd","later"),("WorkDayBeg","noon")):
    go([],[["set",n,v],["get",n],[S,d,b1]])
    go([],[["set",n,v],[S,d,"0:0:0:1:0:0:0 business"]])
go([],[["read","5.06.07"],["set","PeriodTimeSep","1"],["read","5.06.07"]])
go([],[["set","PeriodTimeSep","1"],["read","5.06.07"],["set","PeriodTimeSep","0"],["read","5.06.07"]])
go([],[["set","PeriodTimeSep","1"],["set","PeriodTimeSep","0"],["read","5.06.07"]])
go([],[["set","PeriodTimeSep","1"],["read","5.06.07"],["set","Defaults","1"],["read","5.06.07"]])
go([],[["read","Feb 2041"],["set","Format_MMMYYYY","first"],["read","Feb 2041"],["set","Format_MMMYYYY","last"],["read","Feb 2041"],["set","Format_MMMYYYY",""],["read","Feb 2041"]])
go([],[["set","Format_MMMYYYY","first"],["set","Format_MMMYYYY",""],["read","Feb 2041"]])
go([],[["set","Format_MMMYYYY","first"],["read","Feb 2041"],["set","Defaults","1"],["read","Feb 2041"]])
go([],[["load","*Holidays","1/2 = Sample Day"],["set","EraseHolidays","1"],["load","*Holidays","3/4 = Sample Day"],["read","Sample Day"]])
go([],[["load","*Holidays","1/2 = Sample Day"],["read","Sample Day"],["load","*Holidays","3/4 = Other Day"],["read","Other Day"],["set","EraseHolidays","1"],["load","*Holidays","5/6 = New Day"],["read","New Day"],["read","New Day 2041"],["working","2041-05-06","0"]])
go([],[["load","*Holidays","1/2 = Sample Day"],["set","EraseHolidays","1"],["load","*Holidays","5/6 = New Day"],["read","New Day"],["read","5/6/2041"]])
go([["DateFormat","non-US"]],[["read","rubbish"],["load","*Holidays","1/2 = Sample Day"],["read","Sample Day"]])
