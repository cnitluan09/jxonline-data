Include("\\script\\missions\\leaguematch\\tb_head.lua")
--==============混合双人赛相关数据===============

if (not tmp_process_data) then
	return
end

--全部混合双人赛相关数据
WLLS_DATA = {
	
	name = "Song đấu",
	
	--地图信息
	match_type = {
		{
			name = "",
			level = 1,
			ladder = 10248,
			map = {
				{396, 560, 397, "(1)"},
				{398, 561, 399, "(2)"},
				{400, 562, 401, "(3)"},
				{402, 563, 403, "(4)"},
				{404, 564, 405, "(5)"},
				{406, 565, 407, "(6)"},
				{408, 566, 409, "(7)"},
				{410, 567, 411, "(8)"},
			},
		},
		{
			name = "",
			level = 2,
			ladder = 10249,
			map = {
				{540, 570, 541, "(1)"},
				{542, 571, 543, "(2)"},
				{544, 572, 545, "(3)"},
				{546, 573, 547, "(4)"},
				{548, 574, 549, "(5)"},
				{550, 575, 551, "(6)"},
				{552, 576, 553, "(7)"},
				{554, 577, 555, "(8)"},
			},
		},
	},
	
	award_rank = {
		{	--排行奖励，孝秀
			{1, 1500},	--第1名
			{2, 1200},	--第2名
			{3, 1000},	--第3名
			{4, 800},	--第4名
			{8, 500},	--第5-8名
			{16, 300},	--第9-16名
			{32, 200},	--第17-32名
			{64, 50},	--第33-64名
			{128, 10},	--第65-128名
		}, {	--联赛
			{1, 1500},	--第1名
			{2, 1200},	--第2名
			{3, 1000},	--第3名
			{4, 800},	--第4名
			{8, 500},	--第5-8名
			{16, 300},	--第9-16名
			{32, 200},	--第17-32名
			{64, 50},	--第33-64名
			{128, 10},	--第65-128名
		}
	},
	
	max_member = 2,	--每个战队的最大人数
	
	text_main = {	--officer主对话（末尾差异部分）
		"Liên đấu kiệt xuất kỳ này sẽ theo thể thức song đấu. Mọi người có thể tự do thành lập chiến đội. Hãy nỗ lực luyện tập để sự phối hợp ăn ý",
		"Võ lâm liên đấu kỳ này sẽ theo thể thức song đấu. Mọi người có thể tự do thành lập chiến đội, hãy nỗ lực luyện tập để sự phối hợp ăn ý!",
	},
	
	addmem_ex	= ", yêu cầu <color=red>nam và nữ<color>",	--组建战队额外要求（可选）

	--====Functions====
	
	--我的战队
	npc_mylg = function()
		local str_des = wlls_get_desc(1)
		local n_lid, n_mtype, n_job, str_lgname, n_memcount = wlls_lg_info()
		if (FALSE(n_lid)) then
			wlls_descript("<enter>  Lần này"..str_des.." tham gia <color=red>song đấu<color>. Ngươi có thể tự sáng lập chiến đội, cũng có thể tham gia chiến đội của người khác. Sau khi đội trưởng lựa chọn tổ đội với người chơi khác, sẽ "..str_des.."Đối thoại với Quan viên, chọn 'Đội thi đấu"..str_des.."lập tức hình thành chiến đội. Số lượng thành viên tối đa là <color=red>2 người<color=red>, bắt buộc phải khác giới tính.",
				"Ta muốn lập"..str_des.."nhóm/wlls_want2create",
				"Ta chỉ đến xem thôi/OnCancel")
			return
		end
	
	
		local n_mytype = LG_GetLeagueTask(n_lid, WLLS_LGTASK_STYPE)
		local n_level, n_group = wlls_getcityinfo()
		local n_next = GetGlbValue(GLB_WLLS_NEXT)
		local str = "<enter>Chiến đội của bạn hiện là:<color=yellow>"..str_lgname.."<color><enter>"
		.. "Đội trưởng đội chiến đấu:"..join(wlls_get_mems(n_lid), "Thành viên đội chiến đấu:") .. "<enter>"
		if (n_mytype ~= n_next) then
			str = str .. "<enter>   <color=yellow>Chú ý: Hạn chế thi đấu mùa sau là <color><color=red>"..WLLS_TAB[n_next].name.."<color><color=yellow>, nếu muốn thi đấu mùa sau, xin hãy lập chiến đội mới.<color><enter>"
		end
		local tb_option = {}
		if (n_job == 1 and n_mytype == n_next) then
			str = str.."<enter>   Bạn có thể chọn <color=red> gia nhập vào đội khác<color> hoặc <color=red>rời khỏi đội thi đấu<color>.<enter><enter>"..
			"Các bước thành lập chiến đội: trong khoảng <color=red>thời gian nghỉ và thời gian thi đấu<color>, đều có thể tổ đội với người chơi khác, <color=red>khác giới tính<color>, lựa chọn đồng ý cho đồng đội gia nhập chiến đội của mình. <enter>"..
			"Rời khỏi đội thi đấu: Trong <color=red>thời gian nghỉ ngơi<color>, bạn có thể rời khỏi đội thi đấu; trong thời gian thi đấu nếu đội thi đấu của bạn<color=red> chưa gia nhập thi đấu kỳ trước<color>, bạn có thể rời khỏi đội thi đấu; nếu đã có tham gia thì không thể rời đội. Tư cách đội trưởng sẽ được chuyển giao lại cho thành viên khác, <color=yellow>nếu không có thành viên, chiến đội sẽ bị giải tán<color>."
			tb_option[getn(tb_option)+1] = "Để đội hữu của Tagia nhập vào đội thi đấu này/wlls_want2addmember"
		else
			str = str.."<enter>       Bạn có thể chọn rời khỏi nhóm.<enter><enter>"..
			"Rời khỏi nhóm:   Trong <color=red>thời gian nghỉ ngơi<color>, bạn có thể rời khỏi đội thi đấu; trong thời gian thi đấu nếu đội thi đấu mình <color=red>chưa tham gia giải đấu trước<color>, bạn cũng có thể rời khỏi đội thi đấu; còn nếu đã gia nhập thi đấu không thể rời khỏi đội."
		end
		tb_option[getn(tb_option)+1] = "Rời khỏi đội/wlls_want2leaveleague"
		tb_option[getn(tb_option)+1] = "Xem chiến tích của đội/wlls_query_mylg"
		tb_option[getn(tb_option)+1] = "Ta chỉ tiện ghé qua/OnCancel"
		wlls_descript(str, tb_option)
	end,
	
	--检查当前角色是否可以加入指定的战队
	check_addmem = function(nCapIdx, nLGID, nMType)
		print(nMType, wlls_player_type())
		if (nMType ~= wlls_player_type()) then
		 	return "Xin lỗi! Đội viên trong nhóm:"..GetName().." và <color=red>loại hình tham gia thi đấu<color> của chiến đội bạn không phù hợp! Cho nên không thể vào chiến đội của bạn!"
		end
		local nOldIdx = PlayerIndex
		PlayerIndex = nCapIdx
		local nSex	= GetSex()
		PlayerIndex = nOldIdx
		if (nSex == GetSex()) then
			return "Tỷ võ lần này theo thể thức “Nam-Nữ song đấu”. Ngươi phải tìm một đồng đội khác giới!"
		end
	end,
}	--WLLS_DATA

tmp_process_data(WLLS_DATA)	
wllstab_additem(7,WLLS_DATA)
