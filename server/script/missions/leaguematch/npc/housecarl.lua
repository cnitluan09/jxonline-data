--会场侍卫

Include( "\\script\\missions\\leaguematch\\head.lua" )
Include( "\\script\\missions\\leaguematch\\npc\\head.lua" )

function main()
	local mm = ceil(( WLLS_TIMER_PREP_TOTAL - GetGlbValue(GLB_WLLS_TIME)) * WLLS_TIMER_PREP_FREQ / 60 )
	local tb_option = wlls_add_option({"Để ta chuẩn bị đã!/wlls_want2leave"}, "Tiếp tục thi đấu")
	Say("Thị vệ hội trường: thời gian bắt đầu thi đấu còn"..mm.."phút, ngươi chuẩn bị xong chưa?", getn(tb_option), tb_option)
end

function wlls_want2leave()
	Say("Thị vệ hội trường: Ngươi nhất định muốn rời khỏi? Sẳp thi đấu rồi! Đừng nên bỏ lỡ thời gian thì đấu!", 2, "Ta muốn rời khỏi đây!/wlls_sure2leave", "Ta muốn ở lại thi đấu!/OnCancel")
end

function wlls_sure2leave()
	SetLogoutRV(0);		--死亡重生与断线重生点不在同一地点
	local n_signmap = wlls_get_mapid(1)
	NewWorld(n_signmap, WLLS_MAPPOS_SIGN[1], WLLS_MAPPOS_SIGN[2])
end
