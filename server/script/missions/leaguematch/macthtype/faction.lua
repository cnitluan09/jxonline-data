Include("\\script\\missions\\leaguematch\\tb_head.lua")
--==============门派单项赛相关数据===============

if (not tmp_process_data) then
	return
end

--全部门派单项赛相关数据
local nTmpLadderBase	= 10201
WLLS_DATA = {
	
	name = "Danh sách môn phái thi đấu",
	
	--地图信息
	match_type = {
		{
			name = "Thiếu Lâm",
			level = 1,
			ladder = nTmpLadderBase,
			map = {{396, 560, 397, ""}},
		},
		{
			name = "Thiên Vương",
			level = 1,
			ladder = nTmpLadderBase + 1,
			map = {{398, 561, 399, ""}},
		},
		{
			name = "Đường Môn",
			level = 1,
			ladder = nTmpLadderBase + 2,
			map = {{400, 562, 401, ""}},
		},
		{
			name = "Ngũ Độc",
			level = 1,
			ladder = nTmpLadderBase + 3,
			map = {{402, 563, 403, ""}},
		},
		{
			name = "Nga Mi",
			level = 1,
			ladder = nTmpLadderBase + 4,
			map = {{404, 564, 405, ""}},
		},
		{
			name = "Thúy Yên",
			level = 1,
			ladder = nTmpLadderBase + 5,
			map = {{406, 565, 407, ""}},
		},
		{
			name = "Cái Bang",
			level = 1,
			ladder = nTmpLadderBase + 6,
			map = {{408, 566, 409, ""}},
		},
		{
			name = "Thiên Nhẫn",
			level = 1,
			ladder = nTmpLadderBase + 7,
			map = {{410, 567, 411, ""}},
		},
		{
			name = "Võ Đang",
			level = 1,
			ladder = nTmpLadderBase + 8,
			map = {{412, 568, 413, ""}},
		},
		{
			name = "Côn Lôn",
			level = 1,
			ladder = nTmpLadderBase + 9,
			map = {{414, 569, 415, ""}},
		},
		{
			name = "Thiếu Lâm",
			level = 2,
			ladder = nTmpLadderBase + 10,
			map = {{540, 570, 541, ""}},
		},
		{
			name = "Thiên Vương",
			level = 2,
			ladder = nTmpLadderBase + 11,
			map = {{542, 571, 543, ""}},
		},
		{
			name = "Đường Môn",
			level = 2,
			ladder = nTmpLadderBase + 12,
			map = {{544, 572, 545, ""}},
		},
		{
			name = "Ngũ Độc",
			level = 2,
			ladder = nTmpLadderBase + 13,
			map = {{546, 573, 547, ""}},
		},
		{
			name = "Nga Mi",
			level = 2,
			ladder = nTmpLadderBase + 14,
			map = {{548, 574, 549, ""}},
		},
		{
			name = "Thúy Yên",
			level = 2,
			ladder = nTmpLadderBase + 15,
			map = {{550, 575, 551, ""}},
		},
		{
			name = "Cái Bang",
			level = 2,
			ladder = nTmpLadderBase + 16,
			map = {{552, 576, 553, ""}},
		},
		{
			name = "Thiên Nhẫn",
			level = 2,
			ladder = nTmpLadderBase + 17,
			map = {{554, 577, 555, ""}},
		},
		{
			name = "Võ Đang",
			level = 2,
			ladder = nTmpLadderBase + 18,
			map = {{556, 578, 557, ""}},
		},
		{
			name = "Côn Lôn",
			level = 2,
			ladder = nTmpLadderBase + 19,
			map = {{558, 579, 559, ""}},
		},
	},
	
	award_rank = {
		{	--排行奖励，新秀
			{1, 1500},	--第1名
			{2, 1000},	--第2名
			{3, 800},	--第3名
			{4, 600},	--第4名
			{8, 400},	--第5-8名
			{16, 300},	--第9-16名
			{32, 250},	--第17-32名
			{64, 200},	--第33-64名
			{128, 150},	--第65-128名
		}, {	--联赛
			{1, 3000},	--第1名
			{2, 2000},	--第2名
			{3, 1600},	--第3名
			{4, 1200},	--第4名
			{8, 800},	--第5-8名
			{16, 600},	--第9-16名
			{32, 500},	--第17-32名
			{64, 400},	--第33-64名
			{128, 300},	--第65-128名
		}
	},
	
	max_member = 1,	--每个战队的最大人数
	
	text_main = {	--officer主对话（末尾差异部分）
		"Võ lâm liên đấu kiệt xuất lần này là Môn phái đơn đấu, chọn ra  người xuất sắc nhất trong mỗi môn phái",
		"Võ lâm liên đấu kiệt xuất lần này là Môn phái đơn đấu, chọn ra  người xuất sắc nhất trong mỗi môn phái",
	},
	
	--====Functions====
	--返回当前角色可以参加的比赛类型，nil为不能参赛
	player_type = function()
		local n_level = wlls_player_level()
		if (n_level <= 0) then
			return nil
		end
		local n_fact = GetLastFactionNumber() + 1
		if (n_fact <= 0) then
			wlls_descript("<enter>  Đây là cuộc thi giữa các môn phái, ngươi không môn không phái không được tham gia.")
			return nil
		end
		return (n_level - 1) * 10 + n_fact
	end,
	
	--我的战队
	npc_mylg = function()
		local str_des = wlls_get_desc(1)
		local n_lid, n_mtype, n_job, str_lgname, n_memcount = wlls_lg_info()
		if (FALSE(n_lid)) then
			wlls_descript("<enter>  Lần này"..str_des.."vì <color=red>đơn đấu môn phái<color>, nếu bạn lần đầu tham gia thi đấu, hệ thống sẽ lập cho bạn một chiến đội.")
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
	
}	--WLLS_DATA

tmp_process_data(WLLS_DATA)	
wllstab_additem(2,WLLS_DATA)
