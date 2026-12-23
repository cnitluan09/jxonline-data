Include("\\script\\missions\\championship\\head.lua")
--会场侍卫
RUN_A_TIME = 5
UP_A_TIME = 15
function main()
	local mm = RUN_A_TIME - GetMissionV(5)
	if (mm < 0) then
		local mm = UP_A_TIME - GetMissionV(5)
		Say("<#> Thị vệ hội trường: Vòng thi đấu này còn"..mm.."<#> phút, ngươi còn việc gì không?", 3,"Hỗ trợ thi đấu dự tuyển Môn phái/help_tryout","Ta muốn rời khỏi đây!/out_trap","Không cần!/OnCancel")
		return
	end
	Say("<#> Thị vệ hội trường: Vòng thi đấu này còn"..mm.."<#> phút sẽ bắt đầu, ngươi còn việc gì không?", 3,"Hỗ trợ thi đấu dự tuyển Môn phái/help_tryout","Ta muốn rời khỏi đây!/out_trap","Không cần!/OnCancel")
end

function out_trap()
	local mm = RUN_A_TIME - GetMissionV(5)
	if(mm < 0) then
		Say("<#> Thị vệ hội trường: Bây giờ rời khỏi thì phải chờ đến đợt, bạn xác nhận muốn rời khỏi đây ư? ", 2, "Ta muốn rời khỏi!/sure_trap", "Không cần!/OnCancel")
		return
	end
	Say("Trận đấu vòng này lập tức bắt đầu, bạn còn muốn bỏ đi sao?", 2, "Ta muốn rời khỏi!/sure_trap", "Không cần!/OnCancel")
end;

function sure_trap()
	if (nt_gettask(CP_TASKID_ENEMY) > 0) then
		return
	end
	camp = GetCamp();
	SetCurCamp(camp);
	SetLogoutRV(0);
	SetCreateTeam(1);
	SetFightState(0)
	SetPunish(1)
	ForbidChangePK(0);
	SetPKFlag(0)
	tryout_mapid = SubWorldIdx2ID(SubWorld)
	Msg2Player("Bạn đã rời khỏi trận dự tuyển")
	DelMSPlayer(18, PlayerIndex, 1)
	NewWorld(tryout_mapid, CP_MAPPOS_IN[1], CP_MAPPOS_IN[2])
end
