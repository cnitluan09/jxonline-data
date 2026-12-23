IL("RELAYLADDER");

--查询（主对话）
function wlls_query()
	local str = "<enter>  Đương kim loạn thế, anh hùng hào kiệt nổi lên khắp nơi. Vì muốn chống lại sự tranh giành trên giang hồ nên Độc Cô Minh Chủ có ý tổ chức Võ lâm liên đấu: Trước tiên là để chọn ra những gương mặt ưu tú của Võ lâm, hai là cùng nhau tính kế. Tham gia thi đấu nếu có biểu hiện tốt sẽ nhận được giải thưởng.<enter>"..
		"Bạn vẫn có thể kiểm tra tình hình liên quan liên đấu kiệt xuất Võ lâm và liên đấu Võ lâm ở chỗ ta."
	local tb_option = {}
	if (LG_GetLeagueObjByRole(WLLS_LGTYPE, GetName()) ~= 0) then
		-- tb_option[getn(tb_option)+1] = "Ta muốn kiểm tra tình hình chiến đội [đội mình]/wlls_query_mylg"
		tb_option[getn(tb_option)+1] = "Ta muốn kiểm tra thông tin của mình/wlls_query_mylg"
	end
	-- tb_option[getn(tb_option)+1] = "Ta muốn kiểm tra tình hình chiến đội [10 hạng đầu]/wlls_query_level"
	tb_option[getn(tb_option)+1] = "Ta muốn xem 10 người đứng đầu/wlls_query_level"
	-- tb_option[getn(tb_option)+1] = "Ta muốn kiểm tra chỉ định tình hình chiến đội [tên chiến đội] /wlls_query_lgnamein"
	-- tb_option[getn(tb_option)+1] = "Ta muốn xem với tên chiến đội/wlls_query_lgnamein"
	tb_option[getn(tb_option)+1] = "Ta muốn xem với tên nhân vật/wlls_query_plnamein"
	tb_option[getn(tb_option)+1] = "Không cần!/OnCancel"
	wlls_descript(str, tb_option)
end

--查询自己战队（查询）
function wlls_query_mylg()
	local n_lid = LG_GetLeagueObjByRole(WLLS_LGTYPE, GetName())
	if (FALSE(n_lid)) then
		Say(wlls_npcname().."Xin lỗi! Bạn vẫn chưa vào nhóm, không thể kiểm tra!", 0)
	else
		wlls_query_do(n_lid)
	end
end

--查询排行前10的战队（级别列表：新秀、高级）
function wlls_query_level()
	wlls_descript("Bạn muốn kiểm tra kiểm tra xếp hạng chiến đội cấp nào?",
		WLLS_LEVEL_DESC[1].." Sơ - Trung cấp 10 hạng đầu/#wlls_query_type(1)",
		WLLS_LEVEL_DESC[2].." Cao cấp 10 hạng đầu/#wlls_query_type(2)",
		"Trở lại/wlls_query",
		"Ta biết rồi/OnCancel")
end

--查询排行前10的战队（分类列表）
function wlls_query_type(n_level)
	local n_type = GetGlbValue(GLB_WLLS_TYPE)
	local tb_option = {}
	local n
	for n_mtype, tb_mtaype in WLLS_TAB[n_type].match_type do
		if (tb_mtaype.level == n_level) then
			n = n_mtype
			tb_option[getn(tb_option)+1] = WLLS_LEVEL_DESC[tb_mtaype.level].."-"..tb_mtaype.name.."10 hạng đầu/#wlls_query_top10("..n_mtype..")"
		end
	end
	if (getn(tb_option) == 1) then	--只有一个，直接显示
		wlls_query_top10(n)
		return
	end
	tb_option[getn(tb_option)+1] = "Trở lại/wlls_query_level"
	tb_option[getn(tb_option)+1] = "Ta biết rồi/OnCancel"
	wlls_descript("lần này "..WLLS_LEVEL_DESC[n_level].."Gồm có "..(getn(tb_option) - 1).."Bạn muốn kiểm tra kiểm tra xếp hạng chiến đội cấp nào?", tb_option)
end

--查询排行前10的战队（前十名列表）
function wlls_query_top10(n_mtype)
	local n_type = GetGlbValue(GLB_WLLS_TYPE)
	local n_ladder = WLLS_TAB[n_type].match_type[n_mtype].ladder
	local n_level = WLLS_TAB[n_type].match_type[n_mtype].level
	local tb_option = {}
	for i = 1, 10 do
		local str_lgname, n_order = Ladder_GetLadderInfo(n_ladder, i)
		if (not FALSE(n_order)) then
			tb_option[getn(tb_option)+1] = strfill_left("Hạng "..(-n_order).." - ", 7)..str_lgname.."/#wlls_query_top("..n_ladder..","..i..")"
		end
	end
	if (getn(tb_option) <= 0) then
		Say(wlls_npcname().."Xin lỗi! Hiện vẫn chưa có xếp hạng chiến đội, không thể kiểm tra!", 0)
	else
		tb_option[getn(tb_option)+1] = "Trở lại/#wlls_query_type("..n_level..")"
		tb_option[getn(tb_option)+1] = "Ta biết rồi/OnCancel"
		Say(wlls_npcname().." Bạn muốn kiểm tra nhóm nào?", getn(tb_option), tb_option)
	end
end

--查询前10的战队（查询）
function wlls_query_top(n_ladder, n_idx)
	local str_lgname = Ladder_GetLadderInfo(n_ladder, n_idx)
	local n_lid = LG_GetLeagueObj(WLLS_LGTYPE, str_lgname)
	if (n_lid ~= 0 and LG_GetLeagueTask(n_lid, WLLS_LGTASK_RANK) > 0) then
		wlls_query_do(n_lid)
	else
		Say(wlls_npcname().."Xin lỗi! Chiến đội này đã giải tán, không thể kiểm tra!", 0)
	end
end

--查询指定战队(输入)
function wlls_query_lgnamein()
	AskClientForString("wlls_query_lgname", "", 1, 16, "Nhập vào tên chiến đội muốn kiểm tra!")
end

--查询指定战队(查询)
function wlls_query_lgname(str_lgname)
	local n_lid = LG_GetLeagueObj(WLLS_LGTYPE, str_lgname)
	if (FALSE(n_lid)) then
		Say(wlls_npcname().."Xin lỗi! Chiến đội không tồn tại hoặc đã giải tán.", 0)
	else
		wlls_query_do(n_lid)
	end
end

--查询指定角色(输入)
function wlls_query_plnamein()
	AskClientForString("wlls_query_plname", "", 1, 16, "Xin hãy nhập tên nhân vật muốn kiểm tra!")
end

--查询指定角色(查询)
function wlls_query_plname(str_plname)
	local n_lid = LG_GetLeagueObjByRole(WLLS_LGTYPE, str_plname)
	if (FALSE(n_lid)) then
		Say(wlls_npcname().."Xin lỗi! Tên nhân vật bạn nhập vào có thể không tồn tại hoặc không có gia nhập chiến đội, không thể kiểm tra!", 0)
	else
		wlls_query_do(n_lid)
	end
end

--查询指定战队（显示）
function wlls_query_do(n_lid)
	local str_lgname, _, n_memcount = LG_GetLeagueInfo(n_lid)
	local n_type = LG_GetLeagueTask(n_lid, WLLS_LGTASK_STYPE)
	local n_mtype = LG_GetLeagueTask(n_lid, WLLS_LGTASK_MTYPE)
	local str_mtype = wlls_get_desc(2, n_mtype, 1, n_type)
	local str_mem = join(wlls_get_mems(n_lid), "  ")
	local n_win = LG_GetLeagueTask(n_lid, WLLS_LGTASK_WIN)
	local n_tie = LG_GetLeagueTask(n_lid, WLLS_LGTASK_TIE)
	
	-------------------------------
		-- LG_ApplySetLeagueTask(WLLS_LGTYPE, str_lgname, WLLS_LGTASK_TOTAL, 49)
	-------------------------------
	
	local n_total = LG_GetLeagueTask(n_lid, WLLS_LGTASK_TOTAL)
	local n_point = LG_GetLeagueTask(n_lid, WLLS_LGTASK_POINT)
	local n_time = ceil(LG_GetLeagueTask(n_lid, WLLS_LGTASK_TIME)/18)
	local n_lose = n_total - n_tie - n_win
	local f_rate = 0
	if (n_total > 0) then
		f_rate = n_win/n_total*100
	end
	local n_rank = LG_GetLeagueTask(n_lid, WLLS_LGTASK_RANK)
	local str_rank
	if n_rank == 1 then
		str_rank = "<color=yellow>               Xếp hạng<color> <bclr=Blue><color=White>Nhất<color><bclr> <pic=48>"
	elseif n_rank == 2 then
		str_rank = "<color=yellow>               Xếp hạng<color> <bclr=Blue><color=White>Hai<color><bclr> <pic=36>"
	elseif n_rank == 3 then
		str_rank = "<color=yellow>               Xếp hạng<color> <bclr=Blue><color=White>Ba<color><bclr> <pic=56>"
	elseif n_rank >= 4 then
		str_rank = "<color=yellow>               Xếp hạng thứ<color> <color=green>"..n_rank.."<color>"
	else
		str_rank = "<color=red>Vẫn chưa xếp hạng<color>"
	end

	local n_width = 17
	local str = " "..str_mtype.."<enter>"
	str = str .. strfill_center("[<color=yellow>"..str_lgname.."<color>]", 53+21, "-")
	-- str = str .. strfill_left("<enter>gồm có<color=yellow>"..n_memcount.."<color> Thành viên", n_width+21).."<color=cyan>"..str_mem.."<color><enter>"
	str = str .. strfill_left("<enter>đã tham gia thi đấu: <color=yellow>"..n_total.."<color> trận", n_width+21).."<enter>thắng lợi<color=yellow> "..n_win.." <color>trận / hòa<color=green> "..n_tie.." <color>trận / thất bại<color=red> "..n_lose.." <color>trận<enter>"
	str = str .. strfill_left("",n_width).."Tỷ lệ thắng:<color=yellow> "..strsub(f_rate,1,4).."<color>%<enter>"
	str = str .. strfill_left("điểm thưởng: <color=yellow>"..n_point.."<color>", n_width+21).."thời gian chiến đấu:<color=yellow> "..n_time.."<color> giây<enter>"
	str = str .. "<enter>"..strfill_center(""..str_rank.."", 53+21).."<color>"
	wlls_descript(str)
end

--帮助
function wlls_help(n_type, n_level, n_id)
	local tb_option = {}
	local tb = WLLS_TAB[n_type].help_msg
	for i = 1, getn(tb) do
		if (i == n_id) then
			tb_option[getn(tb_option)+1] = "< "..tb[i][n_level][1].." >/#wlls_help("..n_type..","..n_level..","..i..")"
		else
			tb_option[getn(tb_option)+1] = tb[i][n_level][1].."/#wlls_help("..n_type..","..n_level..","..i..")"
		end
	end
	tb_option[getn(tb_option)+1] = "Ta đã rõ rồi!/OnCancel"
	wlls_descript("<enter>"..strfill_center(" ( "..tb[n_id][n_level][1]..") ", 52).."<enter>"..tb[n_id][n_level][2], tb_option)
end

--Describe对话
function wlls_descript(str, ...)
	-- str = "<link=image[0,8]:\\spr\\npcres\\passerby\\passerby092\\passerby092_st.spr>"..wlls_npcname().."<link>"..str
	str = "<link=image[0,8]:\\spr\\npcres\\passerby\\passerby092\\passerby092_st.spr><link>"..str
	if (type(arg[1]) == "table") then
		arg = arg[1]
	end
	if (getn(arg) <= 0) then
		Describe(str, 1, "Kết thúc đối thoại/OnCancel")
	else
		Describe(str, getn(arg), arg)
	end
end

--得到所有的队员名字
function wlls_get_mems(n_lid)
	local str_lgame, _, n_memcount = LG_GetLeagueInfo(n_lid)
	local tb = {""}
	for i = 0, n_memcount-1 do
		local str_plname = LG_GetMemberInfo(n_lid, i)
		local n_job = LG_GetMemberTask(WLLS_LGTYPE, str_lgame, str_plname, WLLS_LGMTASK_JOB)
		if n_job == 1 then
			tb[1] = str_plname
		else
			tb[getn(tb)+1] = str_plname
		end
	end
	return tb
end

--得到对话Npc名称
function wlls_npcname()
	return GetNpcName(GetLastDiagNpc())..":"
end

--添加查询、帮助选项
function wlls_add_option(tb, str)
	-- tb[getn(tb)+1] = "Ta muốn kiểm tra tình hình thi đấu hiện tại/wlls_query"
	local n_type = GetGlbValue(GLB_WLLS_TYPE)
	local n_next = GetGlbValue(GLB_WLLS_NEXT)
	local n_mtype, _, n_map = wlls_get_mapinfo()
	local n_level
	if (n_mtype) then
		n_level = WLLS_TAB[n_type].match_type[n_mtype].level
	else
		n_level = wlls_getcityinfo()
	end
	if (n_type == n_next) then
		-- tb[getn(tb)+1] = WLLS_LEVEL_DESC[n_level] .. " Hỗ trợ thi đấu/#wlls_help("..n_type..","..n_level..",1)"
		tb[getn(tb)+1] = "Ta muốn xem hỗ trợ thi đấu/#wlls_help("..n_type..","..n_level..",1)"
	else
		tb[getn(tb)+1] = WLLS_LEVEL_DESC[n_level] .. WLLS_TAB[n_type].name .. " Hỗ trợ thi đấu/#wlls_help("..n_type..","..n_level..",1)"
		tb[getn(tb)+1] = WLLS_LEVEL_DESC[n_level] .. WLLS_TAB[n_next].name .. " Hỗ trợ thi đấu/#wlls_help("..n_next..","..n_level..",1)"
	end
	--if (n_map == 1) then
	--	tb[getn(tb)+1] = "我要离开会场/wlls_want2transback"
	--end
	tb[getn(tb)+1] = str.."/OnCancel"
	return tb
end
