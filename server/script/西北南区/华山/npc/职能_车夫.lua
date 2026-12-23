--华山　职能　车夫
-- byÊºDan_Deng(2003-09-16)

CurStation = 7
Include("\\script\\global\\station.lua")

function main(sel)
	Say("Thi đấu xong rồi ư? Có cần ta đưa về không?", 4, "Những nơi đã đi qua/WayPointFun", "Những thành thị đã đi qua/StationFun","Trở lại địa điểm cũ /TownPortalFun", "Không cần đâu/OnCancel")
end;

function  OnCancel()
   Talk(1,"","Có tiền thì hãy quay lại nhé! ")
end;
