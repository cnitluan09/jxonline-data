-- 车夫对话
CurStation = 1;
Include("\\script\\global\\station.lua")

function main(sel)
	
	local mapid = SubWorldIdx2ID(SubWorld);
	local tbOpp = {"Những nơi đã đi qua/WayPointFun", "Những thành thị đã đi qua/StationFun", };

	tinsert(tbOpp, "Không cần đâu/OnCancel");
	Say("Xa phu: Muốn đi đến nơi nào?", getn(tbOpp), tbOpp);
end;

function OnCancel()
end;

