Include("\\script\\missions\\citywar_city\\head.lua");
CityWarID = 221;--攻城战的地图ID
MSBegin = MS_TSCBEGIN;
Count = g_nMaxTscPerDoor * g_nDoorCount;
NpcTempl = 525;
NpcLevel = 60;

function main()

--看当前位置是否处在攻城战地图上
W,X,Y = GetWorldPos();
nSubWorldID = SubWorldIdx2ID();

if (nSubWorldID ~= CityWarID) then 
	Msg2Player("Bạn không thể sử dụng Hỗn Thạch Liệt tại đây ")
	return 1;
end

if (GetCurCamp() ~= 2) then 
	Msg2Player("Chỉ có phe Công Thành mới được sử dụng Hỗn Thạch Liệt ")
	return 1
end;

PosId = GetNearstPos(X*32,Y*32, TscPos);

if (PosId == 0) then 
	Say("Bạn đứng cách Hỗn Thạch Liệt quá xa, không thể sử dụng! ",0)
	return 1
end;

DoorId = floor( (PosId - 1) / g_nMaxTscPerDoor ) + 1;

if (GetMissionV(MS_DOORBEGIN + DoorId - 1)  ~= 0 and (mod(PosId, 3) == 2) ) then 
	Msg2Player("Thành môn ngay phía trước măt ngươi vẫn chưa bị công phá, vị trí này đương nhiên là không thể dùng được Hỗn Thạch Liệt ")
	return 1
end;

if (GetMissionV(MSBegin + PosId - 1) == 0) then 
	ToolIndex = AddNpc(NpcTempl, NpcLevel, SubWorld, TscPos[PosId][1], TscPos[PosId][2], 1, "", 1);
	if (ToolIndex > 0) then
		SetNpcCurCamp(ToolIndex, 2);
		SetNpcDeathScript(ToolIndex, "\\script\\missions\\citywar_city\\tooldeath.lua");
		SetMissionV(MSBegin + PosId -1, ToolIndex); 
		Msg2MSAll(MISSIONID, GetName().."Bố trí thêm một cái Hỗn Thạch Liệt, hỗ trợ Công Thành ");
		SetMangonelParam(ToolIndex, TscPos[PosId][3], TscPos[PosId][4], 200);
		WriteLog(GetLoop()..GetName()..":AddHSL"..ToolIndex)
		return 0
	end;
else
	Msg2Player("Đối diện với bạn đã được bố trí một cái Hỗn Thạch Liệt, tạm thời không thể bố trí thêm nữa ");
	return 1
end;

return 0;
end;
