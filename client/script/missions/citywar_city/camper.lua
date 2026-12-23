--如果玩家是交战两个帮会之一的话，则在人数没有达到上限的前提下，让他进入地图
--如果玩家不是交战两个帮会之一的话，如果身上有合法的票的话，让他进入地图
-------------------------------------------------------------------------
--玩家要求离开游戏
function LeaveGame()
	curcamp=	GetCurCamp();
	camp = GetCamp();--恢复原始阵营
	SetRevPos(GetPlayerRev())
	SetFightState(0)
	SetPunish(1)--设置PK惩罚
	SetPKFlag(0)--关闭PK开关
	SetTaskTemp(JOINSTATE, 0);
	ForbidChangePK(0);
	SetCurCamp(camp);
	SetLogoutRV(0);--设置重生点
	SetCreateTeam(1);
	SetDeathScript("");--设置死亡脚本为空
	NewWorld(OuterPos[curcamp][1], OuterPos[curcamp][2], OuterPos[curcamp][3])
end;

function GameOver()
	PTab = {};
	for i = 1, 1000 do 
		idx , pidx = GetNextPlayer(MISSIONID, idx, 0);
		if (idx == 0 ) then 
			break
		end
		PTab[i] = pidx;
	end
	
	PCount = getn(PTab);
	OldPlayer = PlayerIndex;
	for i  = 1, PCount do 
		PlayerIndex = PTab[i]
		LeaveGame()
		SetFightState(0)
	end;
	PlayerIndex = OldPlayer;
	
end;
-------------------------------------------------------------------------

function JoinCamp(Camp, Type)
--type == 1表示是正规军，2表示是非正规军即不是本帮会的成员
	LeaveTeam()
	if (Type == 1) then 
		if (Camp == 1) then 
			if (GetMSPlayerCount(MISSIONID,Camp) >= MAX_CAMP1COUNT) then
				Say("<#26734>", 0)
				return
			end;
		else 
			if (GetMSPlayerCount(MISSIONID, Camp) >= MAX_CAMP2COUNT) then
				Say("<#26735>", 0)
				return
			end
		end;
	else
		if (Camp == 1) then 
			if (GetMSPlayerCount(MISSIONID,Camp + 2 ) >= MAX_CAMP3COUNT) then
				Say("<#26736>", 0)
				return
			end;
		else 
			if (GetMSPlayerCount(MISSIONID, Camp + 2) >= MAX_CAMP4COUNT) then
				Say("<#26737>", 0)
				return
			end
		end;
	end;

	if (Type == 1) then 	
		AddMSPlayer(MISSIONID, Camp);
	else
		AddMSPlayer(MISSIONID, Camp + 2);
	end;
	
	SetTaskTemp(JOINSTATE, 1);
	SetCurCamp(Camp);
	
	--设置与帮会有关的变量，不允许在竞技场战改变某个帮会阵营的操作
	SetTaskTemp(200,1);
	
	--玩家退出时，保存RV并，在下次等入时用RV(城市重生点，非退出点)
	SetLogoutRV(1);
	
	--无死亡惩罚
	SetPunish(0);
	
	--关闭组队功能
	SetCreateTeam(0);
	
	--打开PK开关
	SetPKFlag(1)
	ForbidChangePK(1);
	
	--设置重生点，一般是选择进入该区的城市
	--SetRevPos(CS_RevId, CS_RevData);
	SetRevPos(GetPlayerRev())
	
	--设置当前玩家的死亡脚本
	--SetDeathScript("\\script\\missions\\hsbattle\\hsbattledeath.lua");
	
	--设置下次死亡的重生点
	if (Camp == 1) then
		SetTempRevPos(OuterPos[1][1], OuterPos[1][2] * 32, OuterPos[1][3] * 32);
		str = GetName().."<#26738>"..GetMissionS(1).."<#26739>"..(GetMSPlayerCount(MISSIONID, 1) + GetMSPlayerCount(MISSIONID, 3));
		SetFightState(0)
		NewWorld(CS_CampPos1[1], CS_CampPos1[2], CS_CampPos1[3])
	elseif (Camp == 2) then
		SetTempRevPos(OuterPos[2][1], OuterPos[2][2] * 32, OuterPos[2][3] * 32);
		str = GetName().."<#26740>"..GetMissionS(2).."<#26741>"..(GetMSPlayerCount(MISSIONID, 2) + GetMSPlayerCount(MISSIONID, 4));
		SetFightState(0)
		NewWorld(CS_CampPos2[1], CS_CampPos2[2], CS_CampPos2[3])
	else 
		return
	end;
		
--	Msg2MSAll(MISSIONID, str);
end;
