Include("\\script\\missions\\freshman_match\\tryout\\head.lua")

function InitMission()
	for i = 1, 100 do 
	SetMissionV( i , 0 );
	end;
	SetMissionS( 1, "" )
	SetMissionS( 2, "" )
	StartMissionTimer( MISSIONID, TIMERID_SMALL_OUTER, TRYOUT_TIMER_1 );
	StartMissionTimer( MISSIONID, TIMERID_TOTAL_OUTER, TRYOUT_TIMER_2 );
	
	SetMissionV( MS_STATE,1 );--允许报名了
	RunMission( MISSIONID )
end;

function RunMission()
end;

function EndMission()
	StopMissionTimer( MISSIONID, TIMERID_SMALL_OUTER) ;
	StopMissionTimer( MISSIONID, TIMERID_TOTAL_OUTER );
	GameOver();
	for i = 1, 100 do 
		SetMissionV( i , 0 );
	end;
	if(tonumber(date("%y%m%d%H")) >= CP_END_TRYOUT) then
		resultstr = "Thi đấu Võ lâm kiệt xuất đã kết thúc, xin các tuyển thủ đến Lâm An gặp Sứ giả kiệt xuất (203, 202) xem danh sách kiệt xuất. 5 người đầu có thể đến gặp Sứ giả kiệt xuất (203, 202) để lãnh thưởng."
	else
		resultstr = "Ngày thi đấu Võ lâm kiệt xuất hôm nay đã kết thúc, tuyển thủ tham gia ngày mai tái chiến."
	end
	AddGlobalNews(resultstr) 
end;

function OnLeave(RoleIndex)
	PlayerIndex = RoleIndex;
	WL_clear_pl_state()
end;