Include("\\script\\missions\\leaguematch\\tb_head.lua")
--==============三人赛相关数据===============

if (not tmp_process_data) then
	return
end

--全部三人赛相关数据
WLLS_DATA = {
	
	name = "Đấu ba người",
	
	--地图信息
	match_type = {
		{
			name = "",
			level = 1,
			ladder = 10223,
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
			ladder = 10224,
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
			{1, 4000},	--第1名
			{2, 3000},	--第2名
			{3, 2500},	--第3名
			{4, 2000},	--第4名
			{8, 1500},	--第5-8名
			{16, 1000},	--第9-16名
			{32, 750},	--第17-32名
			{64, 500},	--第33-64名
			{128, 250},	--第65-128名
		}, {	--联赛
			{1, 8000},	--第1名
			{2, 6000},	--第2名
			{3, 5000},	--第3名
			{4, 4000},	--第4名
			{8, 3000},	--第5-8名
			{16, 2000},	--第9-16名
			{32, 1500},	--第17-32名
			{64, 1000},	--第33-64名
			{128, 500},	--第65-128名
		}
	},
	
	max_member = 3,	--每个战队的最大人数
	
	text_main = {	--officer主对话（末尾差异部分）
		"Thi đấu võ lâm kiệt xuất lần này là <color=red>Tam nhân đấu<color>",
		"Thi đấu võ lâm kiệt xuất lần này là <color=red>Tam nhân đấu<color>",
	},
	
	--====Functions====
	--我的战队
	npc_mylg = function()
		local str_des = wlls_get_desc(1)
		local n_lid, n_mtype, n_job, str_lgname, n_memcount = wlls_lg_info()
		if (FALSE(n_lid)) then
			wlls_descript("<enter>  Lần này"..str_des.."Trong <color=red>đấu 3 người<color>, bạn có thể chọn đội lập nhóm, cũng có thể gia nhập chiến đội khác. Sau khi đội trưởng và người chơi tổ chức đội xong, và "..str_des.."Đối thoại với Quan viên, chọn 'Đội thi đấu"..str_des.."chọn hàng chiến đội', gia nhập đội hữu vào đội của mình là được. Thành viên chiến đội nhiều nhất là <color=red>3 người<color>.",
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
	
}	--WLLS_DATA

tmp_process_data(WLLS_DATA)	
wllstab_additem(4,WLLS_DATA)
