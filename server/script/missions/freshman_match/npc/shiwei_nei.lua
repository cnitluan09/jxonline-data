Include("\\script\\missions\\freshman_match\\head.lua")
--会场侍卫
RUN_A_TIME = 5
UP_A_TIME = 20
function main()
	local mm = RUN_A_TIME - GetMissionV( 5 )
	if ( mm < 0 ) then
		local mm = UP_A_TIME - GetMissionV( 5 )
		Say("<#> Thị vệ hội trường: Vòng thi đấu này còn"..mm.."<#> phút, ngươi còn việc gì không?", 3,"Hỗ trợ thi đấu Võ lâm kiệt xuất/help_freshmanmatch","Ta muốn rời khỏi đây!/out_trap","Không cần!/OnCancel")
		return
	end
	Say("<#> Thị vệ hội trường: Vòng thi đấu này còn"..mm.."<#> phút sẽ bắt đầu, ngươi còn việc gì không?", 3,"Hỗ trợ thi đấu Võ lâm kiệt xuất/help_freshmanmatch","Ta muốn rời khỏi đây!/out_trap","Không cần!/OnCancel")
end

function out_trap()
	local mm = RUN_A_TIME - GetMissionV(5)
	if(mm < 0) then
		Say("<#> Thị vệ hội trường: Bây giờ rời khỏi thì phải chờ đến đợt, bạn xác nhận muốn rời khỏi đây ư? ", 2, "Ta muốn rời khỏi!/sure_trap", "Không cần!/OnCancel")
		return
	end
	Say("Thị vệ hội trường: Vòng thi đấu mới sắp bắt đầu, bạn xác nhận muốn rời khỏi đây ư?", 2, "Ta muốn rời khỏi!/sure_trap", "Không cần!/OnCancel")
end;

function sure_trap()
	if ( nt_gettask( CP_TASKID_ENEMY ) > 0 ) then
		return
	end
	WL_clear_pl_state()
	tryout_mapid = SubWorldIdx2ID( SubWorld )
	Msg2Player( "Bạn đã rời khỏi khu vực thi đấu kiệt xuất!" )
	DelMSPlayer( MISSIONID_OUTER, PlayerIndex, 1 )
	SetLogoutRV(0);
	NewWorld( tryout_mapid, CP_MAPPOS_IN[1], CP_MAPPOS_IN[2] )
end
