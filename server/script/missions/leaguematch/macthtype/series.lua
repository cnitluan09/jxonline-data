Include("\\script\\missions\\leaguematch\\tb_head.lua")
--==============同系双人赛相关数据===============

-- LLG_ALLINONE_TODO_20070802

if (not tmp_process_data) then
	return
end

--全部同系双人赛相关数据
local nTmpLadderBase	= 10238
WLLS_DATA = {
	
	name = "Song đấu (Cùng hệ)",
	
	--地图信息
	match_type = {
		{
			name = "hệ Kim",
			level = 1,
			ladder = nTmpLadderBase,
			map = {{396, 560, 397, ""}},
		},
		{
			name = "hệ Mộc",
			level = 1,
			ladder = nTmpLadderBase + 1,
			map = {{398, 561, 399, ""}},
		},
		{
			name = "hệ Thủy",
			level = 1,
			ladder = nTmpLadderBase + 2,
			map = {{400, 562, 401, ""}},
		},
		{
			name = "hệ Hỏa",
			level = 1,
			ladder = nTmpLadderBase + 3,
			map = {{402, 563, 403, ""}},
		},
		{
			name = "hệ Thổ ",
			level = 1,
			ladder = nTmpLadderBase + 4,
			map = {{404, 564, 405, ""}},
		},
		{
			name = "hệ Kim",
			level = 2,
			ladder = nTmpLadderBase + 5,
			map = {{540, 570, 541, ""}},
		},
		{
			name = "hệ Mộc",
			level = 2,
			ladder = nTmpLadderBase + 6,
			map = {{542, 571, 543, ""}},
		},
		{
			name = "hệ Thủy",
			level = 2,
			ladder = nTmpLadderBase + 7,
			map = {{544, 572, 545, ""}},
		},
		{
			name = "hệ Hỏa",
			level = 2,
			ladder = nTmpLadderBase + 8,
			map = {{546, 573, 547, ""}},
		},
		{
			name = "hệ Thổ ",
			level = 2,
			ladder = nTmpLadderBase + 9,
			map = {{548, 574, 549, ""}},
		},
	},
	
	award_rank = {
		{	--排行奖励，新秀
			{1, 4000},	--第1名
			{2, 3000},	--第2名
			{3, 2500},	--第3名
			{4, 2000},	--第4名
			{8, 1500},	--第5-8名
			{16, 1250},	--第9-16名
			{32, 1000},	--第17-32名
			{64, 750},	--第33-64名
			{128, 500},	--第65-128名
			{256, 250},	--第129-256名
		}, {	--联赛
			{1, 8000},	--第1名
			{2, 6000},	--第2名
			{3, 5000},	--第3名
			{4, 4000},	--第4名
			{8, 3000},	--第5-8名
			{16, 2500},	--第9-16名
			{32, 2000},	--第17-32名
			{64, 1500},	--第33-64名
			{128, 1000},	--第65-128名
			{256, 500},	--第129-256名
		}
	},
	
	max_member = 2,	--每个战队的最大人数
	
	text_main = {	--officer主对话（末尾差异部分）
		"Thi đấu lần này là Đồng hệ song đấu",
		"Thi đấu lần này là Đồng hệ song đấu",
	},
	
	addmem_ex	= ", và phải là người chơi <color=red>cùng hệ<color> với nhau",	--组建战队额外要求（可选）

	--====Functions====
	--返回当前角色可以参加的比赛类型，nil为不能参赛
	player_type = function()
		local nLevel = wlls_player_level()
		if (nLevel <= 0) then
			return nil
		end
		local nSeries = GetSeries() + 1
		if (nSeries <= 0) then
			wlls_error_log("GetSeries() = "..(nSeries - 1))
			return nil
		end
		return (nLevel - 1) * 5 + nSeries
	end,
	
	--我的战队
	npc_mylg = function()
		local str_des = wlls_get_desc(1)
		local n_lid, n_mtype, n_job, str_lgname, n_memcount = wlls_lg_info()
		if (FALSE(n_lid)) then
			wlls_descript("<enter>  Lần này"..str_des.." là <color=red>Đồng hệ song đấu<color>. Bạn có thể tự lập chiến đội của mình hoặc gia nhập chiến đội của người khác. Sau đó do đội trưởng đến gặp "..str_des.."Đối thoại với Quan viên, chọn 'Đội thi đấu"..str_des.."Thành viên mỗi chiến đội là <color=red>2 người<color> và phải là người cùng hệ với nhau",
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
			"Các bước thành lập chiến đội: trong <color=red>thời gian nghỉ và thời gian thi đấu<color>, Ngươi đều có thể tổ đội với người chơi khác <color=red>cùng hệ<color>, lựa chọn đồng ý cho đồng đội gia nhập chiến đội của mình. <enter>"..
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
		if (nMType ~= wlls_player_type()) then
		 	return wlls_npcname().."Xin lỗi! Đội viên trong nhóm:"..GetName().."<color=red>Đẳng cấp<color> hoặc <color=red>ngũ hành<color> của hai đội không hợp lệ, không thể thành lập chiến đội!"
		end
	end,
}	--WLLS_DATA

tmp_process_data(WLLS_DATA)	
wllstab_additem(6,WLLS_DATA)
