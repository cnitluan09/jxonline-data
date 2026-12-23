Include("\\script\\missions\\citywar_city\\head.lua");
CityWarID = 221;--攻城战的地图ID
MSBegin = MS_GCCBEGIN;
Count = g_nMaxGccPerDoor * g_nDoorCount;
NpcTempl = 524;
NpcLevel = 60;

function main()
--看当前位置是否处在攻城战地图上
W,X,Y = GetWorldPos();
nSubWorldID = SubWorldIdx2ID();

if (nSubWorldID ~= CityWarID) then 
	Msg2Player("Bạn không thể sử dụng Nghiệt Long Xung Xa tại đây! ")
	return 1;
end

if (GetCurCamp() ~= 2) then
	Msg2Player("Chỉ có phe Công Thành mới có thể sử dụng Nghiệt Long Xung Xa! ")
	return 1;
end

PosId = GetNearstPos(X*32,Y*32, GccPos);
if (PosId == 0) then 
	Say("Bạn đứng cách Nghiệt Long Xung Xa quá xa, không thể sử dụng! ",0)
	return 1
end;



if (GetMissionV(MS_DOORBEGIN + PosId - 1)  == 0 ) then 
	Msg2Player("Thành môn phía trước mặt ngươi đang đứng đã bị công phá, không thể sử dụng Nghiệt Long Xung Xa ");
	return 1
end;

if (GetMissionV(MSBegin + PosId - 1) == 0) then 
	ToolIndex = AddNpc(NpcTempl, NpcLevel, SubWorld, GccPos[PosId][1], GccPos[PosId][2], 1, "", 1);
	if (ToolIndex > 0) then
		SetNpcCurCamp(ToolIndex, 2);
		SetNpcDeathScript(ToolIndex, "\\script\\missions\\citywar_city\\tooldeath.lua");
		SetMissionV(MSBegin + PosId -1, ToolIndex); 
		SetSiegeVoitureParam(ToolIndex, GetMissionV(MS_DOORBEGIN + PosId - 1))
		Msg2MSAll(MISSIONID, GetName().."Sắp đặt thêm một chiếc Nghiệt Long Xung Xa, hỗ trợ Công Thành. ");
		WriteLog(GetLoop()..GetName()..":AddCC"..ToolIndex)
		return 0
	end;
else
	Msg2Player("Nghiệt Long Xung Xa mà bạn bố trí trước đây hiện vẫn còn, tạm thời không thể bố trí thêm nữa ");
	return 1
end;

return 0;
end;
