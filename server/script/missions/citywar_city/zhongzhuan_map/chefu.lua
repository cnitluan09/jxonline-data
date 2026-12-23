--攻城战 车夫对话
CurStation = 1;
Include("\\script\\global\\station.lua")

function main(sel)
	SetCurCamp(GetCamp())
	SetFightState(0)
	BT_LeaveBattle()
	Say("Những người xa phu chiến trường chúng tôi vào sinh ra tử, kiếm tiền bằng sinh mạng mình! Xin giúp cho vài lượng bạc!", 5, "Những nơi đã đi qua/WayPointFun", "Những thành thị đã đi qua/StationFun", "Quay lại địa điểm cũ /TownPortalFun","Rời khỏi đấu trường /LeaveChefu","Không cần đâu/OnCancel");
end;

function OnCancel()
end;

function LeaveChefu()
	w,x,y = RevID2WXY(GetPlayerRev());
	NewWorld(w,x/32, y/32);
end;