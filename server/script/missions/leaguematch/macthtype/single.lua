Include("\\script\\missions\\leaguematch\\tb_head.lua")
--==============混合单人赛相关数据===============

if (not tmp_process_data) then
	return
end

--全部混合单人赛相关数据
WLLS_DATA = {
	
	name = "Đơn đấu tự do",
	
	--地图信息
	match_type = {
		{
			name = "",
			level = 1,
			ladder = 10235,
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
			ladder = 10236,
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
			{8, 1750},	--第5-8名
			{16, 600},	--第9-16名
			{32, 250},	--第17-32名
			{64, 200},	--第33-64名
			{128, 150},--第65-128名
			-- {256, 100},--第129-256名
			-- {512, 50},	--第257-512名
		}, {	--联赛
			{1, 4000},	--第1名
			{2, 3000},	--第2名
			{3, 2500},	--第3名
			{4, 2000},	--第4名
			{8, 1750},	--第5-8名
			{16, 600},	--第9-16名
			{32, 250},	--第17-32名
			{64, 200},	--第33-64名
			{128, 150},--第65-128名
			-- {256, 100},--第129-256名
			-- {512, 50},	--第257-512名
		}
	},
	
		-- {	--排行奖励，新秀
			-- {1, 4000},	--第1名
			-- {2, 3000},	--第2名
			-- {3, 2500},	--第3名
			-- {4, 2000},	--第4名
			-- {8, 1750},	--第5-8名
			-- {16, 1500},	--第9-16名
			-- {32, 1250},	--第17-32名
			-- {64, 1000},	--第33-64名
			-- {128, 750},	--第65-128名
			-- {256, 500},	--第129-256名
			-- {512, 250},	--第257-512名
		-- }, {	--联赛
			-- {1, 4000},	--第1名
			-- {2, 3000},	--第2名
			-- {3, 2500},	--第3名
			-- {4, 2000},	--第4名
			-- {8, 1750},	--第5-8名
			-- {16, 1500},	--第9-16名
			-- {32, 1250},	--第17-32名
			-- {64, 1000},	--第33-64名
			-- {128, 750},--第65-128名
			-- {256, 500},--第129-256名
			-- {512, 250},	--第257-512名
		-- }
	-- },
	
	max_member = 1,	--每个战队的最大人数
	
	text_main = {	--officer主对话（末尾差异部分）
		"Lần này là <color=yellow>đơn đấu tự do<color>, các hiệp khách hãy cố gắng luyện tập, chờ ngày vinh quang.",
		"Lần này là <color=yellow>đơn đấu tự do<color>, các hiệp khách hãy cố gắng luyện tập, chờ ngày vinh quang.",
	},
	
	--====Functions====
	--我的战队
	npc_mylg = function()
		local str_des = wlls_get_desc(1)
		local n_lid, n_mtype, n_job, str_lgname, n_memcount = wlls_lg_info()
		if (FALSE(n_lid)) then
			wlls_descript("<enter>  Lần này"..str_des.."là <color=red>đơn đấu tự do<color>, không cần phải lập chiến đội. Hệ thống sẽ ghi nhớ lần thi đấu đầu tiên của bạn")
			return
		end
	
		local n_mytype = LG_GetLeagueTask(n_lid, WLLS_LGTASK_STYPE)
		local n_level, n_group = wlls_getcityinfo()
		local n_next = GetGlbValue(GLB_WLLS_NEXT)
		local str = "<enter>Chiến đội của bạn hiện là:<color=yellow>"..str_lgname.."<color><enter>"
		if (n_mytype ~= n_next) then
			str = str .. "<enter>   <color=yellow>Chú ý: Hạn chế thi đấu mùa sau là <color><color=red>"..WLLS_TAB[n_next].name.."<color><color=yellow>, nếu muốn thi đấu mùa sau, xin hãy lập chiến đội mới.<color><enter>"
		end
		local tb_option = {}
		str = str.."<enter>   Trong thời gian <color=red>tạm nghỉ<color> hoặc <color=red>chưa tham gia thi đấu mùa trước<color>, bạn có thể rời chiến đội, chiến đội sẽ tự động giải tán<color>."
		tb_option[getn(tb_option)+1] = "Rời khỏi đội/wlls_want2leaveleague"
		tb_option[getn(tb_option)+1] = "Xem chiến tích của đội/wlls_query_mylg"
		tb_option[getn(tb_option)+1] = "Ta chỉ tiện ghé qua/OnCancel"
		wlls_descript(str, tb_option)
	end,
	
	--检查当前角色是否可以加入指定的战队
	check_addmem = function(n_capidx, n_lid, n_mtype)
		return "Không thể gia nhập đội đơn đấu!"
	end,
	
}	--WLLS_DATA

tmp_process_data(WLLS_DATA)	
wllstab_additem(5,WLLS_DATA)
