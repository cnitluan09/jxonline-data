Include("\\script\\missions\\citywar_city\\head.lua");
CityWarID = 221;--攻城战的地图ID
MSBegin = MS_TOOLBEGIN;
Count = g_nMaxToolCount;
NpcTempl = 527;
NpcLevel = 60;

function main()

--看当前位置是否处在攻城战地图上
W,X,Y = GetWorldPos();
nSubWorldID = SubWorldIdx2ID(SubWorld);

if (nSubWorldID ~= CityWarID) then 
	Msg2Player("Bạn không thể sử dụng Vân Kỳ Binh phù tại đây ")
	return 1;
end

if (GetCurCamp() ~= 1) then 
	Msg2Player("Chỉ có phe phòng thủ mới được sử dụng Vân Kỳ Binh phù tại đây ")
	return 1
end;


bAdd = 0
for i  = 1, Count do 
	if (GetMissionV(MSBegin + i - 1) == 0) then 
		ToolIndex = AddNpc(NpcTempl, NpcLevel, SubWorld, X * 32, Y * 32, 1, GetName().." Lính đánh thuê ", 1);
		if (ToolIndex > 0) then
			SetNpcCurCamp(ToolIndex, 1);
			SetNpcDeathScript(ToolIndex, "\\script\\missions\\citywar_city\\tooldeath.lua");
			SetMissionV(MSBegin + i - 1, ToolIndex); 
			Msg2MSAll(MISSIONID, GetName().."Phái đến một võ sĩ để kéo cờ, hỗ trợ chiến đấu ");
			WriteLog(GetLoop()..GetName().."Tăng thêm một yaoqi"..ToolIndex)
			bAdd = 1
			return 0
		end;
	end;
end

if (bAdd == 0) then 
	Msg2Player("Trước mắt số quân phái đến hỗ trợ đã đủ, tạm thời không thể phái thêm nữa ")
	return 1
end;

return 0;
end;
