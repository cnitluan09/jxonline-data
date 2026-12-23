Include( "\\script\\missions\\leaguematch\\head.lua" )


function OnDeath( Launcher )
	local org_player = PlayerIndex
	local org_name = GetName() --死者名字
	PlayerIndex = NpcIdx2PIdx( Launcher )
	Msg2Player("Bạn đã đánh bại đối phương <color=yellow>"..org_name.."<color>")
	PlayerIndex = org_player
	
	DelMSPlayer(WLLS_MSID_COMBAT, 0)	--强制该玩家离开Mission
	SetLogoutRV(0);
	NewWorld(wlls_get_mapid(1), WLLS_MAPPOS_SIGN[1], WLLS_MAPPOS_SIGN[2])	--将尸体拖到报名场=.=
	if (GetTask(WLLS_TASKID_ORGCAMP) > 0) then
		Msg2Player("<color=yellow>Chú ý!!!<color> Đội ngũ chiến đấu của bạn chưa kết thúc, bạn phải trở lại nơi báo danh đợi. Trong thời gian này bạn bị đứt mạng hoặc rời khỏi hội trường thi đấu sẽ không nhận được phần thưởng.")
	end
end
