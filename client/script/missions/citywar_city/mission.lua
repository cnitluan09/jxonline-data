Include("\\script\\missions\\citywar_city\\head.lua")
Include("\\script\\missions\\citywar_city\\camper.lua");

function InitMission()
	WriteLog(GetLoop()..":开战了")
	for i = 1, MS_SYMBOLCOUNT do  DelNpc(StonePos[i].Name);end;

	for i = 1, 100 do 
		SetMissionV(i , 0);
	end;
	
	for i = 1, 5 do 
		SetMissionS(i,"")
	end

	for i = 1, MS_SYMBOLCOUNT do 
		SetMissionV(MS_SYMBOLBEGIN + i - 1, 1);
	end

	NpcId1 = AddNpc(STONENPCID1, STONELEVEL1, SubWorld, StonePos[1].x, StonePos[1].y, 1, GetGamerName(1)..StonePos[1].Name, 1);
	NpcId2 = AddNpc(STONENPCID1, STONELEVEL1, SubWorld, StonePos[2].x, StonePos[2].y, 1, GetGamerName(1)..StonePos[2].Name, 1);
	NpcId3 = AddNpc(STONENPCID1, STONELEVEL1, SubWorld, StonePos[3].x, StonePos[3].y, 1, GetGamerName(1)..StonePos[3].Name, 1);

	WriteLog("增加石柱"..NpcId1);
	WriteLog("增加石柱"..NpcId2);
	WriteLog("增加石柱"..NpcId3);

	SetNpcCurCamp(NpcId1, 1) ;
	SetNpcCurCamp(NpcId2, 1) ;
	SetNpcCurCamp(NpcId3, 1) ;
	
	WriteLog("设置死亡脚本")
	SetNpcDeathScript(NpcId1, "\\script\\missions\\citywar_city\\symboldeath1.lua");
	SetNpcDeathScript(NpcId2, "\\script\\missions\\citywar_city\\symboldeath2.lua");
	SetNpcDeathScript(NpcId3, "\\script\\missions\\citywar_city\\symboldeath3.lua");
	
	
	DoorId1 = AddNpc(DOORNPCID, DOORLEVEL, SubWorld, DoorPos[1].x, DoorPos[1].y, 1,	DoorPos[1].Name, 1);
	DoorId2 = AddNpc(DOORNPCID, DOORLEVEL, SubWorld, DoorPos[2].x, DoorPos[2].y, 1, DoorPos[2].Name, 1);
	DoorId3 = AddNpc(DOORNPCID, DOORLEVEL, SubWorld, DoorPos[3].x, DoorPos[3].y, 1, DoorPos[3].Name, 1);

	WriteLog("增加城门"..DoorId1);
	WriteLog("增加城门"..DoorId2)
	WriteLog("增加城门"..DoorId3)
	
	SetNpcCurCamp(DoorId1, 1) ;
	SetNpcCurCamp(DoorId2, 1) ;
	SetNpcCurCamp(DoorId3, 1) ;

	SetMissionV(MS_DOORBEGIN, DoorId1);
	SetMissionV(MS_DOORBEGIN + 1, DoorId2);
	SetMissionV(MS_DOORBEGIN + 2, DoorId3);
	
	SetNpcDeathScript(DoorId1, "\\script\\missions\\citywar_city\\doordeath.lua");
	SetNpcDeathScript(DoorId2, "\\script\\missions\\citywar_city\\doordeath.lua");
	SetNpcDeathScript(DoorId3, "\\script\\missions\\citywar_city\\doordeath.lua");
	
	
	WriteLog("清除障碍");
	for i = 1, getn(ObstaclePos) do 
		CreateObstacle(ObstaclePos[i][1], ObstaclePos[i][2]);
	end;

	Tong2,Tong1 = GetCityWarBothSides(GetWarOfCity());
	SetMissionS(1, Tong1);
	SetMissionS(2, Tong2);

	logstr = format("%s: %s 城攻城战打开！攻守方为: %s %s", date("%m%d-%H:%M"), GetGameCity(), Tong2, Tong1);
	WriteLog(logstr);
	
	SetMissionV(MS_STATE, 1);--允许报名了
	StartMissionTimer(MISSIONID, 12, REPORTTIME);
	StartMissionTimer(MISSIONID, 13, GAMETIME);
	
end;

function RunMission()
	SetMissionV(MS_STATE, 2)
	str = GetGameCity().."<#26710>"..GetGamerName(1).."<#26711>"..GetGamerName(2).."<#26712>";
	AddGlobalNews(str);
end;

function EndMission()

	WriteLog(GetLoop()..date("%m%d-%H:%M")..":CloseMissionÊĂ");
	for i = 1, MS_SYMBOLCOUNT do  DelNpc(GetMissionS(1) .. StonePos[i].Name);end;
	for i = 1, MS_SYMBOLCOUNT do  DelNpc(GetMissionS(2) .. StonePos[i].Name);end;
	
	WriteLog("GameOver")
	GameOver()

	WriteLog("删除所有工具Npc")
	for i = 1, g_nMaxToolCount do 
		DelIndex = GetMissionV(MS_TOOLBEGIN + i - 1) ;
		if (DelIndex > 0) then 
			DelNpcSafe(DelIndex)
		end
	end;

	WriteLog("删除所有GCC")
	for i = 1, g_nMaxGccPerDoor * g_nDoorCount do 
		DelIndex = GetMissionV(MS_GCCBEGIN + i - 1) ;
		if (DelIndex > 0) then  	
			DelNpcSafe(DelIndex)
		end;
	end;
	
	WriteLog("删除所有TSC")

	for i = 1, g_nDoorCount * g_nMaxTscPerDoor do 
		DelIndex = GetMissionV(MS_TSCBEGIN + i - 1)
		if (DelIndex > 0) then 
			DelNpcSafe(DelIndex)
		end;
	end;
	
	WriteLog("删除所有门")
	for i = 1, g_nDoorCount do 
		DelIndex = GetMissionV(MS_DOORBEGIN + i - 1)
		if (DelIndex > 0) then 
			DelNpcSafe(DelIndex)
		end;
	end;

	for i = 1, g_nDoorCount do 
		ClearObstacle(ObstaclePos[i][1], ObstaclePos[i][2]);
	end;

	for i = 1, 100 do 
		SetMissionV(i , 0);
	end;

	StopMissionTimer(MISSIONID, 12);
	StopMissionTimer(MISSIONID, 13);
end;


function OnLeave(RoleIndex)
	PlayerIndex = RoleIndex;
	str2 = GetName().."<#26713>";
	SetLogoutRV(0);
	SetCreateTeam(1);
	SetDeathScript("");--设置死亡脚本为空
	SetPKFlag(0)--关闭PK开关
	ForbidChangePK(0);
--	Msg2MSAll(MISSIONID, str2);
	SetTaskTemp(200, 0);
end;

