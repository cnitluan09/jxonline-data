Include("\\script\\missions\\freshman_match\\match\\head.lua")
function InitMission()
	for i = 1, 100 do 
	SetMissionV(i , 0);
	end;
	SetMissionS(1, "")
	SetMissionS(2, "")
	StartMissionTimer(MISSIONID, TIMERID_SMALL_INNER, MATCH_TIMER_1);
	StartMissionTimer(MISSIONID, TIMERID_TOTAL_INNER, MATCH_TIMER_2);	
	SetMissionV(MS_STATE,1);--选手入场，准备时间1分钟
end;

function RunMission()
	local tbPlayer = {};
	idx = 0;
	for i = 1 , 500 do 
		idx, pidx = GetNextPlayer(MISSIONID,idx, 0);
		if (idx == 0) then 
	 		break
	 	end;
	 	tbPlayer[i] = pidx
	end 	
 	
 	for i= 1, getn(tbPlayer) do 
	 	PlayerIndex = tbPlayer[i];
		SetFightState(1);
	end
end;

function EndMission()
	StopMissionTimer(MISSIONID, TIMERID_SMALL_INNER);
	StopMissionTimer(MISSIONID ,TIMERID_TOTAL_INNER);
	GameOver();
	for i = 1, 100 do 
		SetMissionV(i , 0);
	end;
end;

function OnLeave(RoleIndex)
	oldindex = PlayerIndex
	PlayerIndex = RoleIndex;
	eny_camp = nt_gettask(CP_TASKID_ENEMY)
	idx = 0
	for i = 1 , 500 do 
		idx, pidx = GetNextPlayer(MISSIONID,idx, eny_camp);
		if (idx == 0) then 
	 		break
	 	end;
	 	eny_index = pidx
	end
	if not eny_index then
		return
	end
	if (nt_gettask(CP_TASKID_FLAG) == 1) then
		return
	end
	nt_settask(CP_TASKID_LOSE, nt_gettask(CP_TASKID_LOSE) + 1)
	AddAword(GetLevel(), 15)

	org_name = GetName()
	WriteLog("****************************************************************************")
	WriteLog("Người chơi ["..org_name.."] thành tích hiện tại là: thắng"..nt_gettask(CP_TASKID_WIN)..", thua"..nt_gettask(CP_TASKID_LOSE)..", hòa"..nt_gettask(CP_TASKID_TIE)..", chung cuộc"..nt_gettask(CP_TASKID_POINT))
	WL_clear_pl_state()

	PlayerIndex = eny_index
	eny_name = GetName()
	WL_clear_pl_state()
	nt_settask(CP_TASKID_POINT, nt_gettask(CP_TASKID_POINT) + 3)
	Ladder_NewLadder(checkmap(2), GetName(), nt_gettask(CP_TASKID_POINT), 1)
	nt_settask(CP_TASKID_WIN, nt_gettask(CP_TASKID_WIN) + 1)
	Msg2Player("Bạn đã thắng<color=green>"..org_name.."<color>, được 3 điểm thưởng")
	nt_settask(CP_TASKID_FLAG, 1)
	WriteLog("Người chơi ["..org_name.."] thành tích hiện tại là: thắng"..nt_gettask(CP_TASKID_WIN)..", thua"..nt_gettask(CP_TASKID_LOSE)..", hòa"..nt_gettask(CP_TASKID_TIE)..", chung cuộc"..nt_gettask(CP_TASKID_POINT))
	AddAword(GetLevel(), 60)
	tryout_mapid = SubWorldIdx2ID(SubWorld) - 1
	DelMSPlayer(MISSIONID, eny_index, eny_camp)
	SetLogoutRV(0);
	NewWorld(tryout_mapid, CP_MAPPOS_IN[1], CP_MAPPOS_IN[2])
	PlayerIndex = oldindex
	Msg2SubWorld("tuyển thủ <color=cyan>"..eny_name.."<color> chiến thắng <color=green>"..org_name.."<color> giành được  thắng lợi")
	WriteLog("tuyển thủ <color=cyan>"..eny_name.."<color> chiến thắng <color=green>"..org_name.."<color> giành được  thắng lợi")
	WriteLog("****************************************************************************")
end;
