Include("\\script\\missions\\leaguematch\\tb_head.lua")
--==============师徒双人赛相关数据===============

if (not tmp_process_data) then
	return
end

--全部师徒双人赛相关数据
WLLS_DATA = {
	
	name = "Song đấu sư đồ",
	
	--地图信息
	match_type = {
		{
			name = "",
			level = 1,
			ladder = 10221,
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
			ladder = 10222,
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
		{	--排行奖励，新秀
			{1, 5000},	--第1名
			{2, 4000},	--第2名
			{3, 3500},	--第3名
			{4, 3000},	--第4名
			{8, 2000},	--第5-8名
			{16, 1500},	--第9-16名
			{32, 1000},	--第17-32名
			{64, 500},	--第33-64名
			{128, 250},	--第65-128名
		}, {	--联赛
			{1, 10000},	--第1名
			{2, 8000},	--第2名
			{3, 7000},	--第3名
			{4, 6000},	--第4名
			{8, 4000},	--第5-8名
			{16, 3000},	--第9-16名
			{32, 2000},	--第17-32名
			{64, 1000},	--第33-64名
			{128, 500},	--第65-128名
		}
	},
	
	max_member = 2,	--每个战队的最大人数
	
	--帮助文字（主要的帮助文字在normal.lua中，这里只写特异的部分）
	help_msg = {
		["Giới thiệu thi đấu Võ lâm kiệt xuất"]	=
			{
				"    Thi đấu lần này là <color=red>Sư đồ song đấu<color>. Người chơi đến gặp <color=red>Sứ giả Kiệt xuất<color> báo danh thành lập chiến đội, sau đó vào Hội trường liên đấu Kiệt xuất tiến hành thi đấu. Đội trưởng (Sư phụ) đẳng cấp từ 80- 119, đội viên (đồ đệ) từ 50- 90",
				"    Thi đấu lần này là <color=red>Sư đồ song đấu<color>. Người chơi đến gặp <color=red>Sứ giả Kiệt xuất<color> báo danh thành lập chiến đội, sau đó vào Hội trường liên đấu Kiệt xuất tiến hành thi đấu. Đội trưởng (Sư phụ) đẳng cấp từ 120 trở lên, đội viên (đồ đệ) từ 50- 90",
			},
		["Quá trình thành lập đội thi đấu"]	= "    Người chơi có thể tự lập chiến đội hoặc gia nhập chiến đội người khác. Đội trưởng phải là đồ đệ chưa xuất sư. Đội trưởng đến gặp <s> để báo danh thi đấu",
		["Rời khỏi đội thi đấu"]	= "    Trong <color=red>giai đoạn nghỉ cách khoảng<color>, người chơi có thể tùy ý thoát ly chiến đội. Trong giai đoạn thi đấu, nếu chiến đội của mình <color=red>chưa đến lúc thi đấu<color>, người chơi có thể tự ý rời khỏi chiến đội, nếu đã đấu rồi thì không thể rời đội. <color=yellow>Sau khi rời khỏi chiến đội sẽ không được nhận phần thưởng xếp hạng<color>. Nếu đội trưởng rời khỏi đội thì chiến đội sẽ bị giải tán. <color=yellow>nếu chiến đội không còn ai thì sẽ tự động bị giải tán<color>. Mỗi lần liên đấu kết thúc, chiến đội nào không phù hợp cho lần sau cũng sẽ tự động bị giải tán",
	},
	
	text_main = {	--officer主对话（末尾差异部分）
		"Thi đấu lần này là <color=red>Sư đồ song đấu<color>. ",
		"Thi đấu lần này là <color=red>Sư đồ song đấu<color>. ",
	},
	
	text_creat = "    Sau khi lập chiến đội tham gia Sư đồ song đấu bạn có thể <color=red>tự mình là đội trưởng<color>. Nếu có sư phụ thì phải do <color=red>ư phụ mình là đội trưởng<color>.<enter>"
		.."    <color=red>nếu chưa đến lúc thi đấu<color> và <color=red>chưa đấu qua trận nào<color>, bạn cò thể rời khỏi chiến đội. Nếu Sư phụ rời khỏi chiến đội, đội đó lập tức bị giải tán. Ngươi xác định lập chiến đội cho mình chứ?",
	
	--====Functions====
	--我的战队
	npc_mylg = function()
		local str_des = wlls_get_desc(1)
		local n_lid, n_mtype, n_job, str_lgname, n_memcount = wlls_lg_info()
		if (FALSE(n_lid)) then
			wlls_descript("<enter>    Lần này "..str_des.."Khi <color=red>song đấu sư đồ<color>, bạn có thể chọn lập chiến đội, cũng có thể gia nhập chiến đội khác. Đội trưởng gia nhập đội viên cần phải là đồ đệ chưa xuất sư của đội trưởng. Sau khi đội trưởng và đồ đệ tổ chức đội xong, và "..str_des.."Đối thoại với Quan viên, chọn 'Đội thi đấu"..str_des.."của tôi', chọn những đội hữu gia nhập trong đội mình là được. Thành viên đội thi đấu nhiều nhất <color=red>2 người<color>",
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
			"Quá trình thành viên lập nhóm: Trong <color=red>thời gian nghỉ ngơi và thời gian thi đấu<color>, bạn có thể cùng với người chơi khác lập nhóm, chọn những đội hữu gia nhập vào đội thi đấu.<enter>"..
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
	check_addmem = function(n_capidx, n_lid, n_mtype)
		local n_oldidx = PlayerIndex
		PlayerIndex = n_capidx
		local n_lid = LG_GetLeagueObjByRole(1, GetName())	--师徒关系战队
		local n_num = GetTask(1403)	--TKID_APPRENTICE_COUNT = 1403 --收徒弟总数
		PlayerIndex = n_oldidx
		if (FALSE(n_lid) or n_num <= 0) then	
			return "Xin lỗi! bạn chưa nhận đồ đệ, không thể lập nhóm với bất kỳ đội viên khác."
		end
		if (n_lid ~= LG_GetLeagueObjByRole(1, GetName())) then
			return "Xin lỗi! "..GetName().."Không phải là đồ đệ của bạn, không thể gia nhập đội thi đấu của bạn."
		end
		if (GetLevel() > 90) then
			return "Xin lỗi! "..GetName().."Quá cấp 90, không thể làm đồ đệ gia nhập đội thi đấu được."
		end
		if (GetLevel() < 50) then
			return "Xin lỗi! "..GetName().."Chưa đủ cấp 50, không thể gia nhập đội thi đấu."
		end
	end,
	
}	--WLLS_DATA

tmp_process_data(WLLS_DATA)	
wllstab_additem(3,WLLS_DATA)
