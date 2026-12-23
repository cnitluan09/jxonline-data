Include("\\script\\missions\\championship\\tryout\\head.lua")
function InitMission()
	for i = 1, 100 do 
	SetMissionV(i , 0);
	end;
	SetMissionS(1, "")
	SetMissionS(2, "")
	StartMissionTimer(MISSIONID, 34, TRYOUT_TIMER_2);
	StartMissionTimer(MISSIONID, 33, TRYOUT_TIMER_1);
	
	SetMissionV(MS_STATE,1);--允许报名了
	RunMission(MISSIONID)
end;

function RunMission()
end;

function EndMission()
	StopMissionTimer(MISSIONID, 33);
	StopMissionTimer(MISSIONID, 34);
	GameOver();
	for i = 1, 100 do 
		SetMissionV(i , 0);
	end;
	if(tonumber(date("%y%m%d%H")) >= CP_END_TRYOUT) then
		resultstr = "Thi đấu dự tuyển Đại hội Võ lâm môn phái đã kết thúc, mời các vị đến Lâm An gặp Viên quan đại hội Võ Lâm (182, 203) để xem danh sách. Người chơi nằm trong danh sách hãy đến gặp Viên quan đại hội Võ Lâm (182, 203) lãnh danh hiệu."
	else
		resultstr = "Thi đấu dự tuyển Đại hội Võ lâm của hôm nay đã kết thúc, hẹn gặp lại các tuyển thủ vào ngày mai."
	end
	AddGlobalNews(resultstr) 
end;

function OnLeave(RoleIndex)
	PlayerIndex = RoleIndex;
	-- SetLogoutRV(0);  玩家掉线也会从Mission中OnLeave，因此不能在此调用SetLogoutRV(0)，必须在把玩家NewWorld出Mission地图的地方调用 Fanghao_Wu 2006-3-21
	ForbidChangePK(0);
	SetCreateTeam(1);
	DisabledStall(0)	--允许摆摊
	SetTaskTemp(200, 0)
	SetDeathScript("");--设置死亡脚本为空
	SetPKFlag(0)--关闭PK开关
	ForbidChangePK(0);
	ForbitTrade(0);
	RestoreOwnFeature();
end;