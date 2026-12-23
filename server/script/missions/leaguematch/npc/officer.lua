Include("\\script\\global\\pgaming\\shop\\shopliendau\\shopliendau.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include( "\\script\\missions\\leaguematch\\head.lua" )
Include( "\\script\\missions\\leaguematch\\npc\\head.lua" )
Include("\\script\\lib\\log.lua")

--主对话框
function main()
	if NPCVoLamLienDau ~= 1 then
		return Talk(1, "", "<color=Orange>Sứ Giả Liên Đấu: <color>Hiện tại tính năng này vẫn chưa mở!")	
	end
	local n_next = GetGlbValue(GLB_WLLS_NEXT)
	if n_next ==0 then
		Say("Tính năng chưa được mở ",0)
		return
	end
	local n_level = wlls_getcityinfo()
	if (not wlls_CheckIsOpen(n_level)) then
		return
	end
	
	local n_lid = LG_GetLeagueObjByRole(WLLS_LGTYPE, GetName())
	if (not FALSE(n_lid)) then
		--检查并提示找错官员的情况
		local n_mytype = LG_GetLeagueTask(n_lid, WLLS_LGTASK_STYPE)
		local n_mtype = LG_GetLeagueTask(n_lid, WLLS_LGTASK_MTYPE)
		local n_mylevel = WLLS_TAB[n_mytype].match_type[n_mtype].level
		-- if (n_mylevel ~= n_level) then
			-- wlls_descript("<enter>   Các hạ đã gia nhập<color=red>"..WLLS_LEVEL_DESC[n_mylevel].."<color> Ta là <color=red>"..WLLS_LEVEL_DESC[n_level].."<color>, có phải đã tìm nhầm người?", wlls_add_option({}, "Không có chuyện gì hết"))
			-- return
		-- end
		
		--判断是否越级
		local str = wlls_levelcheck(GetName())
		if (str) then
			Say(wlls_npcname()..str, 3,
				"Ta muốn rời khỏi nhóm!/wlls_want2leaveleague",
				"Ta muốn xem thử mình có phần thưởng không/wlls_wantaward",
				"Ta sẽ quay lại sau/OnCancel")
			return
		end
	end

	local n_next = GetGlbValue(GLB_WLLS_NEXT)
	local str = "<color=Orange>Sứ Giả Liên Đấu:<color> "..WLLS_TAB[n_next].text_main[n_level]
	local str_des = WLLS_LEVEL_DESC[n_level]
	local tb_option = {}
	
	if (GetGlbValue(GLB_WLLS_PHASE) == 1) then
		tb_option[getn(tb_option) + 1] = "-> Ta muốn nhận thưởng kết thúc mùa giải!/wlls_wantaward"
	end
	
	tb_option[getn(tb_option) + 1] = "Ta muốn đến "..str_des.." hội trường/wlls_want2signmap" ----
	-- tb_option[getn(tb_option) + 1] = ""..str_des.." nhóm/wlls_mylg"
	tb_option[getn(tb_option) + 1] = "Ta muốn lãnh phần thưởng liên đấu/wlls_buy_honour" ----
	-- tb_option[getn(tb_option) + 1] = "Ta muốn kiểm tra điểm Uy Danh/wlls_ShowRespect"
	-- tb_option[getn(tb_option) + 1] = "Đóng/ m?nhận kinh nghiệm/wlls_show_expswitch"
	wlls_descript(str, wlls_add_option(tb_option, "Ta chỉ tiện ghé qua"))
end

--领取奖励（对话）
function wlls_wantaward()
	local n_matchphase = GetGlbValue( GLB_WLLS_PHASE )
	local str_des = wlls_get_desc(1)
	local n_awardmin = wlls_get_award_min()
	local str = "<color=Orange>Sứ Giả Liên Đấu:<color> Bất kể tham gia Võ lâm liên đấu   hay võ lâm kiệt xuất đều được nhận phần thưởng. Phần  thưởng bao gồm <color=red>Phần thưởng xếp hạng<color> và <color=red>điểm Vinh dự<color>.  Sau mỗi giai đọan thi đấu kết thúc, sẽ căn cứ vào <color=yellow>điểmtích lũy, tỷ lệ thắng, tổng thời gian thi đấu<color> để  xếp hạng. <color=green>"..n_awardmin.." đội xếp cao nhất<color> sẽ nhận được <color=red>phần thưởng   đặc biệt<color>. Ngươi muốn nhận phần thưởng gì?"
	local tb_option = {}
	-- if (n_matchphase == 1) then
		tb_option[getn(tb_option)+1] = "Ta muốn lãnh phần thưởng xếp hạng!/wlls_wantaward_rank"
		tb_option[getn(tb_option)+1] = "Ta muốn lãnh giải thưởng danh hiệu!/wlls_wantaward_title"
	-- end
	-- tb_option[getn(tb_option)+1] = "Ta muốn đổi phần thưởng danh dự/wlls_buy_honour"
	-- tb_option[getn(tb_option)+1] = "Ta muốn mua phần thưởng uy danh/wlls_buy_Respect"
	
	tb_option[getn(tb_option)+1] = "Ta chỉ tiện ghé qua/OnCancel"
	wlls_descript(str, tb_option)
end

--领取排名奖励（对话）
function wlls_wantaward_rank()
	--检查排名奖励	
	local nAward, nLevel, szLGName, nRank = wlls_checkaward_rank()
	nLevel = 2
	if nAward then
		local str_des = wlls_get_desc(1)
		local n_type = GetGlbValue(GLB_WLLS_TYPE)
		local tb_award = WLLS_TAB[n_type].award_rank[nLevel][nAward]
		local str = "<enter> Chiến đội của bạn:<color=yellow> "..szLGName.."<color> Trong lần thi đấu "..str_des.." này được xếp hạng <color=yellow>"..nRank.."<color>. Ngươi có thể nhận được điểm vinh dự <color=green>"..tb_award[2].."<color> điểm."
		if (tb_award[3]) then	--有队长额外奖励
			if (LG_GetMemberTask(WLLS_LGTYPE, szLGName, GetName(), WLLS_LGMTASK_JOB) == 1) then
				str = str.."đội trưởng (Sư phụ) nhận thêm điểm vinh dự"..tb_award[3].."điểm."
			end
		end
		str = str.."Lãnh ngay bây giờ chứ?"
		wlls_descript(str,
			"Ta muốn lãnh giải thưởng!/wlls_getaward_rank",
			"Ta sẽ quay lại sau!/OnCancel")
		return
	end
end

--检查是否可以领取排名奖励，返回可以领的类型，nil为不可领
function wlls_checkaward_rank(b_silent)
	if (GetGlbValue(GLB_WLLS_PHASE) ~= 1) then	--刚好在跨赛季的时候要领奖
		if (not b_silent) then
			Msg2Player("Hiện nay liên đấu đã tiến hành cuộc thi mới, không thể nhận giải thưởng xếp hạng liên đấu lần trước.")
		end
		return nil
	end
	local n_level, n_group = wlls_getcityinfo()
	n_level = 2
	local str_des = wlls_get_desc(1)
	local n_lid = wlls_check_player(GetName(), n_level)
	local n_awardmin = wlls_get_award_min()
	local n_rank = 0
	if (not FALSE(n_lid)) then
		n_rank = LG_GetLeagueTask(n_lid, WLLS_LGTASK_RANK)
	end
	if (FALSE(n_lid) or n_rank <= 0 or n_rank > n_awardmin) then
		if (not b_silent) then
			wlls_descript("<enter>  Lần này"..str_des.." <color=red>"..n_awardmin.."<color> hiện đã xếp hạng, hình như chiến đội của Các hạ không có trong đây!"..n_awardmin.."để ta giúp kiểm tra lại")
		end
		return nil
	end
	local n_sid = GetGlbValue(GLB_WLLS_SID)
	local str_lgname = LG_GetLeagueInfo(n_lid)
	local n_addsid = LG_GetMemberTask(WLLS_LGTYPE, str_lgname, GetName(), WLLS_LGMTASK_ADDSID)
	if (n_addsid >= n_sid) then
		if (not b_silent) then
			wlls_descript("<enter>  Đừng tưởng gia nhập nhóm khác là có thể đến giả mạo nhận giải thưởng! Ta chưa có lẩm cẩm! Mùa thi đấu sau Các hạ  hãy quay lại!")
		end
		return nil
	end
	if (GetByte(GetTask(WLLS_TASKID_GOTAWARD), 1) >= n_sid) then
		if (not b_silent) then
			wlls_descript("<enter>  Các hạ đã lãnh thưởng rồi! Định gạt ta nữa ư?")
		end
		return nil
	end
	local n_type = GetGlbValue(GLB_WLLS_TYPE)
	local tb_award = WLLS_TAB[n_type].award_rank[n_level]
	local n_award
	for i = getn(tb_award), 1, -1 do
		if (tb_award[i][1] >= n_rank) then
			n_award = i
		else
			break
		end
	end
	return n_award, n_level, str_lgname, n_rank
end

--领取称号奖励
function wlls_wantaward_title()
	if (GetGlbValue(GLB_WLLS_PHASE) ~= 1) then
		Msg2Player("Đã tiến hành cuộc thi đấu mới, không thể nhận giải thưởng!")
		return nil
	end
	local n_level, n_group = wlls_getcityinfo()
	n_level = 2
	local n_lid = wlls_check_player(GetName(), n_level)
	local n_rank
	if (not FALSE(n_lid)) then
		n_rank = LG_GetLeagueTask(n_lid, WLLS_LGTASK_RANK)
	end
	if (FALSE(n_lid) or n_rank <= 0 or n_rank > 4) then
		Say(wlls_npcname().."Giải thưởng này chỉ tặng"..wlls_get_desc(1).."trong, người xuất sắc nhất (4 đội hạng đầu) . Ngươi không thuộc nhóm đó, đừng đến đây phá rối!", 0)
		return nil
	end
	local n_sid = GetGlbValue(GLB_WLLS_SID)
	local str_lgname = LG_GetLeagueInfo(n_lid)
	local n_addsid = LG_GetMemberTask(WLLS_LGTYPE, str_lgname, GetName(), WLLS_LGMTASK_ADDSID)
	if (n_addsid >= n_sid) then
		wlls_descript("<enter>  Đừng tưởng gia nhập nhóm khác là có thể đến giả mạo nhận giải thưởng! Ta chưa có lẩm cẩm! Mùa thi đấu sau Các hạ  hãy quay lại!")
		return nil
	end
	local n_title = WLLS_AWARD_TITLE[n_level] + n_rank - 1
	
	
	if (n_level == 2) then
		if WLLS_AWARD_TITLE_EX[GetGlbValue(GLB_WLLS_TYPE)] then
			n_title = WLLS_AWARD_TITLE_EX[GetGlbValue(GLB_WLLS_TYPE)][n_rank]
		end
	end
	
	local nServerTime = GetCurServerTime()+ 1728000; --20*24*60*60
	local nDate	= FormatTime2Number(nServerTime);
	local nDay	= floor(mod(nDate,1000000) / 10000);
	local nMon	= mod(floor(nDate / 1000000) , 100)
	
	local nTime	= nMon * 1000000 + nDay * 10000	-- 持续到下届联赛结束
	_M("Title_AddTitle", n_title, nTime)
	
	--Remove hào quang VLMC nếu có trước khi add hào quang mới - Modified by DinhHQ - 20110524
	if Title_GetActiveTitle() == 3000 then
		Title_RemoveTitle(3000)		
	end
	if GetSkillState(1500) ~= -1 then
		RemoveSkillState(1500)
	end
		
	Title_AddTitle(n_title, 2, nTime)
	Title_ActiveTitle(n_title)
	
	
	SetTask(1122, n_title)	--当前玩家领取的是哪个头衔ID
	local tb = {"Quán quân", "á quân", "Hạng 3", "Hạng 4"}
	Msg2Player("Chúc mừng bạn đạt được danh hiệu <color=yellow> "..wlls_get_desc(1).." "..tb[n_rank].." <color>! Danh hiệu này có thể duy trì trong <color=yellow>20<color> ngày.")
end

--最终领取排行奖励
function wlls_getaward_rank()
	local n_award, n_level, str_lgname, nRank = wlls_checkaward_rank();
	n_level = 2
	if (n_award) then
		local str_des = wlls_get_desc(1)
		local n_type = GetGlbValue(GLB_WLLS_TYPE)
		local tb_award = WLLS_TAB[n_type].award_rank[n_level][n_award]
		local n_got = GetGlbValue(GLB_WLLS_SID)
		n_got = SetByte(n_got, 4, n_type)
		n_got = SetByte(n_got, 3, n_level)
		n_got = SetByte(n_got, 2, n_award)
		SetTask(WLLS_TASKID_GOTAWARD, n_got)
		local nPoint	= tb_award[2]
		Msg2Player("Chúc mừng bạn đạt được "..str_des.." Phần thưởng xếp hạng: điểm vinh dự "..tb_award[2].." điểm")
		wlls_award_log(format("Nhận được phần thưởng xếp hạng %s: điểm vinh dự %d điểm",
											str_des, tb_award[2]))
		if (tb_award[3]) then	--有队长额外奖励
			--该判断只对队长不能转移的情况（师徒赛）安全
			if (LG_GetMemberTask(WLLS_LGTYPE, str_lgname, GetName(), WLLS_LGMTASK_JOB) == 1) then
				nPoint	= nPoint + tb_award[3]
				Msg2Player("Chúc mừng bạn đạt được "..str_des.." Phần thưởng xếp hạng (đội trưởng): điểm vinh dự "..tb_award[3].." điểm")
				wlls_award_log(format("Nhận được phần thưởng xếp hạng %s (đội trưởng): Điểm vinh dự: %d điểm",
											str_des, tb_award[3]))
			end
		end
		SetTask(WLLS_TASKID_HONOUR, GetTask(WLLS_TASKID_HONOUR) + nPoint)
		wlls_award_log(format("Tổng cộng có %d điểm vinh dự", GetTask(WLLS_TASKID_HONOUR)))
		
		if (nRank == 1) then -- 获得第一名 荣誉排行榜 联赛值加1
		    local nCurPoint = GetTask(2601);
		    nCurPoint = nCurPoint + 1;
		    SetTask(2601, nCurPoint);
		end

		SyncTaskValue(WLLS_TASKID_HONOUR)
	end
end

--检查是否可以建立战队
function wlls_cancreate(n_level)
	-- local n_mylevel = wlls_player_level()
	local n_mylevel = 0;
	if GetLevel() < 120 then
		-- n_mylevel = 1
		n_mylevel = 1
	else
		n_mylevel = 2
	end
	--等级限制
	if (n_mylevel ~= n_level) then
		if (n_level == 1) then
			if (n_mylevel < n_level) then
				wlls_descript("<enter>  <color=red>Võ lâm kiệt xuất liên đấu<color> tuy nói là để chọn ra những hào kiệt ưu tú của các môn phái trong giang hồ, nhưng đẳng cấp của bạn vẫn chưa đủ! "..WLLS_LEVEL_JUNIOR.." cấp, võ nghệ chưa tinh, chỉ sợ đao kiếm vô nhãn, làm ngươi bị thương. Ngươi nên tiếp tục luyện tập!")
			else
				wlls_descript("<enter>  Các hạ đã là đại hiệp giang hồ đỉnh đỉnh đại danh, <color=red>liên đấu Võ lâm kiệt xuất<color> là để chọn ra những tài năng trẻ, ngươi cần gì phải ra oai với đám hậu bối chứ? Hay là ngươi tham gia <color=red>Võ lâm liên đấu<color> đi!")
			end
		else
			wlls_descript("<enter>  <color=red>Võ lâm liên đấu<color> vẫn là nơi Anh hùng thiên hạ luận kiếm, đẳng cấp của ngươi vẫn chưa đủ! "..WLLS_LEVEL_SENIOR.." cấp, anh hùng khắp nơi tề tụ, ngọa hổ tàng long, e rằng ngươi chỉ là kẻ hậu bối! Tốt hơn nên luyện tập thêm!")
		end
		return nil
	end
	if (not FALSE(LG_GetLeagueObjByRole(WLLS_LGTYPE, GetName()))) then
		wlls_descript("<enter>  Các hạ đã vào nhóm rồi, không thể thành lập nhóm khác!")
		return nil
	end
	return wlls_player_type()
end

--我的战队
function wlls_mylg()
	local n_lid = LG_GetLeagueObjByRole(WLLS_LGTYPE, GetName())
	local n_type

	if (FALSE(n_lid)) then
		n_type = GetGlbValue(GLB_WLLS_NEXT)
	else
		n_type = LG_GetLeagueTask(n_lid, WLLS_LGTASK_STYPE)		
	end
	
	WLLS_TAB[n_type].npc_mylg()
end

function wlls_want2create()
	local n_level = wlls_getcityinfo()
	local n_next = GetGlbValue(GLB_WLLS_NEXT)
	if (not wlls_cancreate(n_level)) then return end
	wlls_descript("<enter>"..WLLS_TAB[n_next].text_creat,
		"Ta muốn lập nhóm!/wlls_inputstr_lgname",
		"Để ta xem lại/OnCancel")
end

--输入战队名
function wlls_inputstr_lgname()
	local n_level = wlls_getcityinfo()
	if (not wlls_cancreate(n_level)) then return end
	AskClientForString("wlls_createleague", "", 1, 16, "Nhập tên nhóm muốn thành lập")
end

--建立战队（最终）
function wlls_createleague(str_lgname)
	if (not str_lgname) then
		str_lgname = GetName()
	end
	-- local n_level = wlls_getcityinfo()
	if GetLevel() < 120 then
		-- n_level = 1
		n_level = 1
	else
		n_level = 2
	end
	local n_mtype = wlls_cancreate(n_level)
	if (not n_mtype) then return end
	str_lgname = strsub(str_lgname,1,16)
	local forbidstr={" ","\"","/","#","|","\t","\n"}
	local str
	for i = 1, getn(forbidstr) do
		if (not FALSE(strfind(str_lgname,forbidstr[i]))) then
			str = "Xin lỗi! Nhóm của bạn không chứa chữ này:"
			for i = 1, getn(forbidstr) do
				if (forbidstr[i]==" ") then
					str = str .. " [Space]"
				elseif (forbidstr[i]=="|") then
					str = str .. " [chụp hình]"
				elseif (forbidstr[i]=="\t") then
					str = str .. "[TAB]"
				elseif (forbidstr[i]=="\n") then
					str = str .. " [Enter]"
				else
					str = str .. forbidstr[i]
				end
			end
			break
		end
	end
	if (not str) then
		if (not FALSE(LG_GetLeagueObj(WLLS_LGTYPE, str_lgname))) then
			str = "Xin lỗi! Tên đội thi đấu này đã có người sử dụng."
		elseif (FALSE(ST_CheckTextFilter(str_lgname))) then
			str = "Xin lỗi! Nhóm của bạn chứa từ không đúng."
		end
	end
	if (str) then
		Say(wlls_npcname()..str, 2, "Hiểu rồi! Ta sẽ nhập lại!/wlls_inputstr_lgname", "Không cần!/OnCancel")
		return
	end
	local n_next = GetGlbValue(GLB_WLLS_NEXT)
	local szParam = GetName().." "..n_next.." "..n_mtype.." "..str_lgname
	LG_ApplyDoScript(WLLS_LGTYPE, str_lgname, GetName(), "\\script\\leaguematch\\league.lua", "wlls_create", szParam , "", "")
	
	
	SetRespect(0)
end


--添加成员（对话）
function wlls_want2addmember()
	local teammember, _, str_lgname = wlls_checkteam()
	
	if (teammember == nil) then
		return
	end

	local str = wlls_npcname().."Bạn muốn những người dưới đây"..getn(teammember).."gia nhập nhóm của bạn ["..str_lgname.."] phải không?<enter>";
	for i = 1, getn(teammember) do
		str = str.." <color=yellow>"..teammember[i];
	end

	Say(str, 2, "Đúng rồi! Đăng ký để anh ấy (cô ấy) gia nhập đội thi đấu/wlls_sure2addmember","Không cần!/OnCancel")
end

--添加成员（最终）
function wlls_sure2addmember()
	local teammember = wlls_checkteam()
	
	if (teammember == nil) then
		return
	end

	local n_lid = LG_GetLeagueObjByRole(WLLS_LGTYPE, GetName())
	local str_lgname = LG_GetLeagueInfo(n_lid)
	for i = 1, getn(teammember) do
		local nPlayerIndex = SearchPlayer(teammember[i])
		if nPlayerIndex > 0 then
			CallPlayerFunction(nPlayerIndex, SetRespect, 0)
			local szParam = teammember[i].." "..str_lgname.." "..GetName()
			LG_ApplyDoScript(WLLS_LGTYPE, str_lgname, teammember[i], "\\script\\leaguematch\\league.lua", "wlls_add", szParam , "", "")
		end	
	end
end

--检查组队队员是否可以被添加到当前队伍中，成功返回组队队员名单、战队类型、战队名，否则返回nil
function wlls_checkteam()
	if (IsCaptain() ~= 1) then
		Say(wlls_npcname().."Xin lỗi! Bạn cần phải là <color=red> đội trưởng<color> trong <color=red>nhóm<color>, mới có thể đăng ký đội viên gia nhập chiến đội.",0)
		return nil
	end

	local teamsize = GetTeamSize()
	if (teamsize < 2) then
		Say(wlls_npcname().."Nhóm của bạn hình như không có thành viên nhóm khác? Bạn muốn cho ai vào chiến đội của mình?",0)
		return nil
	end

	local n_lid, n_mtype, n_job, str_lgname, n_mcount = wlls_lg_info()
	if (FALSE(n_lid)) then
		Say(wlls_npcname().."Xin lỗi! Bạn chưa lập nhóm, không thể cho người khác vào nhóm!", 0)
		return nil
	end
	if (n_job ~= 1) then
		Say(wlls_npcname().."Xin lỗi! Bạn không phải là đội trưởng, không thể cho người khác vào chiến đội!", 0)
		return nil
	end
	local n_next	= GetGlbValue(GLB_WLLS_NEXT)
	local n_stype	= LG_GetLeagueTask(n_lid, WLLS_LGTASK_STYPE)
	if (n_stype ~= n_next) then
		Say(wlls_npcname().."Xin lỗi! Loại hình liên đấu kỳ sau đã thay đổi, chiến đội của bạn hiện tại đã quá hạn, không thể tiếp tục sử dụng.", 0)
		return nil
	end
	local n_maxmem = WLLS_TAB[n_next].max_member
	n_mcount = n_maxmem - n_mcount
	if (n_mcount <= 0) then
		Say(wlls_npcname().."Xin lỗi! Chiến đội của bạn ["..str_lgname.."]đã đủ số lượng, không thể gia nhập thêm đội viên!",0)
		return nil
	end
	if (GetTeamSize()-1 > n_mcount) then
		Say(wlls_npcname().."Xin lỗi! Chiến đội của bạn ["..str_lgname.."]chỉ cần nhập lại "..n_mcount.." người, không thể cho toàn bộ thành viên của bạn gia nhập! Xin hãy cho thành viên thừa tạm thời rời khỏi nhóm!",0)
		return nil
	end

	local teammember = {}
	local str_capname = GetName()
	local n_capidx = PlayerIndex
	for i = 2 , teamsize do
		PlayerIndex = GetTeamMember(i)
		local membername = GetName()
		--避免重复加入队员
		if (not FALSE(LG_GetLeagueObjByRole(WLLS_LGTYPE, membername))) then
		 	PlayerIndex = n_capidx
		 	Say(wlls_npcname().."Xin lỗi! Đội viên trong nhóm:"..membername.." đã là thành viên của chiến đội khác, cho nên không thể vào chiến đội của bạn!", 0)
		 	return nil
		end
		--加入队员特殊检查
		local str = wlls_check_addmem(n_capidx, n_lid, n_mtype)
		if (str) then
		 	PlayerIndex = n_capidx
		 	Say(wlls_npcname()..str, 0)
		 	return nil
		end
		teammember[i-1] = membername
	end
	PlayerIndex = n_capidx
	return teammember, n_mtype, str_lgname
end

--离开战队（对话）
function wlls_want2leaveleague()
	local n_lid, str = wlls_check_leavelg()
	if (FALSE(n_lid)) then
		Say(wlls_npcname()..str, 0)
		return
	end
	
	local str_lgname, _, n_memcount = LG_GetLeagueInfo(n_lid)
	local n_job = LG_GetMemberTask(WLLS_LGTYPE, str_lgname, GetName(), WLLS_LGMTASK_JOB)
	local str = wlls_npcname().."Ngươi muốn rời khỏi chiến đội ["..str_lgname.."]phải không?"
	if(n_memcount <= 1) then
		str = str .. "Bạn hiện là <color=red>thành viên duy nhất<color> của chiến đội của bạn. Nếu như bạn rời khỏi chiến đội, chiến đội sẽ bị giải tán."
	elseif (not FALSE(n_job)) then
		local n_type = LG_GetLeagueTask(n_lid, WLLS_LGTASK_STYPE)
		if (n_type == 3) then	--师徒赛
			str = str .. "Hiện tại bạn là <color=red>đội trưởng (sư phụ)<color> của chiến đội, nếu bạn rời khỏi chiến đội, đồ đệ của bạn sẽ <color=red>không được tham gia thi đấu<color>."
		else	--其他联赛
			str = str .. "Bạn hiện là <color=red>Đội trưởng<color>, nếu như bạn rời khỏi nhóm, chức Đội trưởng sẽ được chuyển cho thành viên khác."
		end
	end
	Say(str, 2, "Đúng vậy!/wlls_sure2leaveleague","Không cần!/OnCancel")
end

--离开战队（确认对话）
function wlls_sure2leaveleague()
	local n_lid, str = wlls_check_leavelg()
	if not n_lid then
		Say(wlls_npcname()..str, 0)
		return
	end
	
	Say(wlls_npcname().."Sau khi bạn rời khỏi nhóm, sẽ <color=yellow>không thể lãnh giải thưởng của chiến đội<color>, bạn xác nhận muốn rời khỏi nhóm?", 2, "Đúng vậy!/wlls_leaveleague_final","Không cần!/OnCancel")
end

--离开战队（最终）
function wlls_leaveleague_final()
	local n_lid, str = wlls_check_leavelg()
	if not n_lid then
		Say(wlls_npcname()..str, 0)
		return
	end
	
	LG_ApplyDoScript(WLLS_LGTYPE, "", GetName(), "\\script\\leaguematch\\league.lua", "wlls_leave", GetName() , "", "")
end

--进入会场（对话）
function wlls_want2signmap()
	local n_matchphase = GetGlbValue(GLB_WLLS_PHASE)
	
	if (n_matchphase < 2) then
		-- Say(wlls_npcname().."Hiên tại là thời gian liên đấu tạm nghỉ, hội trường sẽ tạm đóng cửa, bạn hãy chờ đến kỳ thi đấu hãy quay lại!", 0)
		Say("<color=Orange>Sứ Giả Liên Đấu: <color>Hiên tại là thời gian liên đấu tạm nghỉ, hội trường sẽ tạm đóng cửa, bạn hãy chờ đến kỳ thi đấu hãy quay lại!", 0)
		return 
	end
	
	if GetLevel() < WLLS_LEVEL_JUNIOR then
		return Say("<color=Orange>Sứ Giả Liên Đấu: <color><color=red>Võ lâm liên đấu<color> vẫn là nơi Anh   hùng thiên hạ luận kiếm, đẳng cấp của ngươi vẫn chưa đủ <color=yellow>"..WLLS_LEVEL_JUNIOR.." cấp<color>, anh hùng khắp nơi tề tụ, ngọa hổ tàng longe rằng ngươi chỉ là kẻ hậu bối! Tốt hơn nên luyện tậpthêm!")
	end
		
	-- local n_level, n_group = wlls_getcityinfo()
	-- local n_level, _ = wlls_getcityinfo()
	if GetLevel() < 120 then
		-- n_level = 1
		n_level = 1
	else
		n_level = 2
	end
	local n_group = 1 --Set tất cả các nhóm tập trung lại 1 chỗ-> Đại l? cao cấp - Biện kinh sơ cấp
	local n_lid, n_mtype = wlls_check_player(GetName(), n_level)
	local n_type = GetGlbValue(GLB_WLLS_TYPE)
	if (FALSE(n_lid)) then
		local str_des = wlls_get_desc(1)
		if (WLLS_TAB[n_type].max_member == 1) then
			wlls_descript("Bạn chưa có chiến đội, nếu tham gia thi đấu, hệ thống sẽ lập cho bạn 1 chiến đội. Bạn có muốn lập 1 chiến đội không?", "Ta muốn lập chiến đội!/#wlls_createleague()", "Ta không muốn thi đấu!/OnCancel")
		else
			wlls_descript("<enter>  Lần này"..str_des.." chưa thấy báo danh chiến đội của bạn, có nhầm lẫn gì không? Quy định của Võ lâm minh chủ nghiêm ngặt, ta muốn giúp ngươi cũng không được. Đại hiệp hãy đi xác nhận lại, rồi hãy đến tìm ta!")
		end
		return
	end

	if (not WLLS_TAB[n_type].match_type[n_mtype].map[n_group]) then
		n_group = 1
	end
	--记录入场地点
	local x,y,z = GetWorldPos();
	SetTask(WLLS_TASKID_FROMMAP, x);
	SetTask(WLLS_TASKID_FROM_X, y);
	SetTask(WLLS_TASKID_FROM_Y, z);

	--传送到报名点地图
	local MapType = "<color=green>Báo danh<color>";
	if n_level == 1 then
		-- MapType = "<color=green>80 -> 119<color>";
	elseif n_level == 2 then
		-- MapType = "<color=pink>Cao Cấp<color>";
	end
	local n_signmap = wlls_get_mapid(1, n_mtype, n_group)
	NewWorld(n_signmap, WLLS_MAPPOS_SIGN[1], WLLS_MAPPOS_SIGN[2])
	Msg2Player("Bạn đã đến khu vực thi đấu <enter>           "..MapType.." - <color=yellow>"..wlls_get_desc(3, n_mtype, n_group).."<color>")
	if (GetSkillState(472) == 1) then
		RemoveSkillState(472);
		Msg2Player("Đã xóa hiệu ứng <enter>           [<color=white>Hồi máu, hồi năng lượng<color>] <enter>           trên nhân vật.")
	end
	tbLog:PlayerActionLog("TinhNangKey","BaoDanhThamGiaLienDau")
end

--检查是否可以离开战队。可以返回n_lid，否则返回nil,原因字符串
function wlls_check_leavelg()
	local n_lid = LG_GetLeagueObjByRole(WLLS_LGTYPE, GetName())
	if(n_lid == 0) then
		return nil, "Bạn vẫn chưa vào chiến đội!"
	end
	
	local n_total = LG_GetLeagueTask(n_lid, WLLS_LGTASK_TOTAL)
	local n_phase = GetGlbValue(GLB_WLLS_PHASE)
	if(n_phase ~= 1 and n_total ~= 0) then
		return nil, "Do chiến đội của bạn đang thi đấu, bạn không thể rời khỏi chiến đội, hãy chờ đến lúc thi đấu xong hãy quay lại!"
	end
	
	if(n_phase > 3) then
		return nil, "Đang trong thi đấu, không thể rời khỏi chiến đội, xin đợi sau trận đấu lúc thời gian nghỉ ngơi mới rời khỏi chiến đội."
	end
	
	return n_lid
end

--取得当前比赛排名奖励至少需要多少名
function wlls_get_award_min()
	local n_type = GetGlbValue(GLB_WLLS_TYPE)
	local n_level = wlls_getcityinfo()
	local tb = WLLS_TAB[n_type].award_rank[n_level]
	return tb[getn(tb)][1]
end

--经验领取开关
function wlls_show_expswitch()
	local b_exps = GetBit(GetTask(WLLS_TASKID_SWITCH), 1)
	local str = "<enter>   Phần thưởng võ lâm liên đấu lần này phong phú lắm! Nếu các ngươi không muốn sử dụng ngay điểm kinh nghiệm thì ở chỗ ta có thiết lập nút đóng, mở điểm kinh nghiệm, ngươi có thể khóa phần thưởng điểm kinh nghiệm của mình.<enter>"
	str = str.."<enter>   Trạng thái đóng/mở hiện tại của bạn là:"..iif(b_exps == 0, "<color=red>mở<color> (có thể nhận phần thưởng kinh nghiệm) ", "<color=red>đóng<color> (không thể nhận phần thưởng kinh nghiệm) ")..""
	wlls_descript(str, iif(b_exps == 0, "Ta muốn đóng phần thưởng/#wlls_set_expswitch(1)", "Ta muốn mở phần thưởng/#wlls_set_expswitch(0)"), "Được thôi! Ta đã thiết lập xong rồi!/OnCancel")
end

--设置经验领取开关
function wlls_set_expswitch(b_exps)
	local n_switch = GetTask(WLLS_TASKID_SWITCH)
	SetTask(WLLS_TASKID_SWITCH, SetBit(n_switch, 1, b_exps))
	Talk(1, "wlls_show_expswitch", "Thành công"..iif(b_exps == 0, "mở ", "Đóng").."phần thưởng kinh nghiệm liên đấu!")
end

--用荣誉换取商品
function wlls_buy_honour()
	if (CheckGlobalTradeFlag() == 0) then		-- 全局经济系统交易开关
		return
	end
	local SexStr = ""
	if GetSex() == 0 then
		SexStr = "Đại hiệp"
	else
		SexStr = "Nữ hiệp"
	end
	Talk(1, "BuyiTemWithHonour", "<enter><color=Orange>"..GetName().."<color> "..SexStr.." hiện đang có<color=yellow> "..GetTask(WLLS_TASKID_HONOUR).."<color> điểm vinh dự");
	function BuyiTemWithHonour()
		if (GetBoxLockState() == 0) then
			-- Sale(146,11) -- 商店的荣誉积分编号为11
	
			if ShopLienDau == 0 and ScriptShopLienDau == 1 then
				shopliendau22()
			elseif ShopLienDau == 0 then
			else
			-- return Talk(1, "", "Hiện tại cửa hàng Liên đấu đang trong quá trình thu thập thông tin, Độc cô cầu bại sẽ mở lại cửa hàng này trong thời gian sớm nhất có thể!")
			Sale(146,11)
			end
		else
			Say(wlls_npcname().." Xin mở khóa rương trước rồi hãy mua! ", 0)
		end
	end
end


function wlls_ShowRespect()
	Talk(1, "", "Hiện tại đại hiệp có điểm uy danh là <color=yellow>"..GetRespect().."<color>")
end

--用荣誉换取商品
function wlls_buy_Respect()
	if (CheckGlobalTradeFlag() == 0) then		-- 全局经济系统交易开关
		return
	end
	--Bỏ giới hạn thời gian bán đạo cụ trong shop danh vọng - Modified by DinhHQ - 20110429
--	local nDate = tonumber(GetLocalDate("%d"))
--	if (nDate >= 8 and nDate <= 28) then
--		Talk(1, "", "Hiện tại không thể mua đạo cụ danh vọng")
--		return 
--	end
	
	
	Msg2Player("Hiện tại đại hiệp có điểm uy danh là <color=yellow>"..GetRespect().."<color>")
	if (GetBoxLockState() == 0) then
		Sale(173,13) -- 商店的荣誉积分编号为11
	else
		Say(wlls_npcname().."Xin mở khóa rương trước rồi hãy mua! ", 0)
	end
end