-- 车夫对话
CurStation = 1;
Include("\\script\\global\\station.lua")
IncludeLib("BATTLE");

function main(sel)
	BT_LeaveBattle()
	SetCurCamp(GetCamp())
	SetFightState(0)
	local mapid = SubWorldIdx2ID(SubWorld);
	local tbOpp = {"Những nơi đã đi qua/WayPointFun", 
					"Những thành thị đã đi qua/StationFun", 
					"Trở lại chỗ lúc nãy/TownPortalFun"};
--	if (mapid == 325) then
		tinsert(tbOpp, format("Đến điểm báo danh phe Vàng (T)/#battle_transprot(1,%d)", mapid));
--	end;
	tinsert(tbOpp, "Không cần đâu/OnCancel");
	Say("Những người xa phu chiến trường chúng tôi vào sinh ra tử, kiếm tiền bằng sinh mạng mình! Xin giúp cho vài lượng bạc!", getn(tbOpp), tbOpp);
end;

function OnCancel()
end;
function battle_transprot(nSel, mapid)
	local tbsongjin_pos = {1541, 3178};	--宋方坐标点
	local szstr = "phe Vàng (T)";
	if (nSel == 2) then
		tbsongjin_pos = {1570, 3085};
		szstr = "phe Tím (K)";
	end;
	if (mapid >= 323 and mapid <= 325) then
		NewWorld( mapid, tbsongjin_pos[1], tbsongjin_pos[2]);
		Msg2Player( "Đã vào điểm báo danh" );
	end
end;
