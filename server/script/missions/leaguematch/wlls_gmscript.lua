Include( "\\script\\missions\\leaguematch\\head.lua" )

SubWorldLvl1 = {{506, "(1)"},{507, "(2)"},{508, "(3)"},{509, "(4)"},{510, "(5)"},{511, "(6)"},{512, "(7)"},{513, "(8)"},}
SubWorldLvl2 = {{516, "(1)"},{517, "(2)"},{518, "(3)"},{519, "(4)"},{520, "(5)"},{521, "(6)"},{522, "(7)"},{523, "(8)"},}

function GetnGroup(n_mtype)
	local OldSubWorld = SubWorld
	if n_mtype == 2 then
		for i = 1, 8 do
			SubWorld = SubWorldLvl2[i][1];
			if getn(wlls_get_ms_troop()) < WLLS_MAX_COUNT then
				return i;
			end
		end
	elseif n_mtype == 1 then
		for i =1, 8 do
			SubWorld = SubWorldLvl1[i][1];
			if getn(wlls_get_ms_troop()) < WLLS_MAX_COUNT then
				return i;
			end
		end
	end
	SubWorld = OldSubWorld;
end

TB_WLLS_JOIN_SAY = {
	"Vị Đại hiệp! Thời gian vào trường đấu đã qua rồi, lần sau hãy quay lại!",
	"Đại hiệp! Chưa gia nhập chiến đội, làm sao tham gia thi đấu?",
	"Mỗi sân thi đấu chỉ chứa được 400 chiến đội, hiện đã đủ rồi, ngươi hãy quay lại sau!",
	"Lần liên đấu này chiến đội của các hạ đã tham gia số trận đấu đạt đến mức cao nhất, không thể tham gia thêm nữa!",
	"Xin lỗi! Thành viên trong chiến đội của bạn và bạn cùng lúc vào khu vực chuẩn bị, để tránh những phát sinh ngoài ý muốn, xin thử lại lần nữa!",
	"Người đã quá đông rồi! Không thể vào nữa",
}

-- TB_WLLS_PHASE_MSG = {
	-- "Võ lâm liên đấu và Võ lâm kiệt xuất liên đấu đang trong giai đoạn tạm nghỉ, các dũng sĩ có thể lãnh giải thưởng xếp hạng, và chỉnh đốn lại chiến đội của mình. Hạn chế thi đấu lần này là:%s",
	-- "Võ lâm liên đấu và Võ lâm kiệt xuất liên đấu sắp bắt đầu! Xin các Dũng sĩ hãy kiểm tra lại chiến đội của mình! Hạn chế thi đấu lần này là:%s",
	-- "Võ lâm liên đấu kiệt xuất hôm nay tạm thời kết thúc ",	-- 不一定是今天再没有比赛了
	-- "Võ lâm Kiệt xuất %d đang trong giai đoạn báo danh. Các đội muốn tham gia hãy nhanh chân đến báo danh!",
-- }
TB_WLLS_PHASE_MSG = {
	"Võ lâm liên đấu và Võ lâm kiệt xuất liên đấu đang trong giai đoạn tạm nghỉ, các dũng sĩ có thể lãnh giải thưởng xếp hạng, và chỉnh đốn lại chiến đội của mình. Hạn chế thi đấu lần này là:%s",
	"Võ lâm liên đấu và Võ lâm kiệt xuất liên đấu sắp bắt đầu! Xin các Dũng sĩ hãy kiểm tra lại chiến đội của mình! Hạn chế thi đấu lần này là:%s",
	"Võ lâm liên đấu hôm nay tạm thời kết thúc ",	-- 不一定是今天再没有比赛了
	"Võ lâm liên đấu %d đang trong giai đoạn báo danh. Các đội muốn tham gia hãy nhanh chân đến báo danh!",
}

--向指定角色名发消息
function wlls_gw_say(rolename, str, b_msg, b_sync)
	local n_playeridx = SearchPlayer(rolename)
	if (n_playeridx > 0) then
		local n_old = PlayerIndex 
		PlayerIndex = n_playeridx
		if b_msg then
			Msg2Player(str)
		else
			local str_npc = GetNpcName(GetLastDiagNpc())
			if (str_npc ~= "Sứ giả liên đấu " and str_npc ~= "Sứ giả kiệt xuất" and str_npc ~= "Quan viên hội trường") then str_npc = "Quan viên Võ lâm" end
			Say(str_npc..":"..str, 0)
		end
		if b_sync then
			wlls_sync_lginfo(LG_GetLeagueObjByRole(WLLS_LGTYPE, rolename))
		end
		PlayerIndex = n_old
	end
end

--当前比赛阶段调整
function wlls_setphase(n_sid, n_type, n_phase, n_mid, n_next, tbOpen)
	_M("wlls_setphase", n_sid, n_type, n_phase, n_mid, n_next, tbOpen)
	--数值化，安全起见
	n_sid = tonumber(n_sid)
	n_type = tonumber(n_type)
	n_phase = tonumber(n_phase)
	n_mid = tonumber(n_mid)
	n_next = tonumber(n_next)
	
	local nClose	= 0
	for i = 1, getn(tbOpen) do
		if (FALSE(tbOpen[i])) then
			nClose	= SetBit(nClose, i, 1)
		end
	end
	_M("{"..join(tbOpen).."}", nClose)

	--备份旧值
	local n_oldsid = GetGlbValue(GLB_WLLS_SID)
	local n_oldtype = GetGlbValue(GLB_WLLS_TYPE)
	local n_oldphase = GetGlbValue(GLB_WLLS_PHASE)
	local n_oldmid = GetGlbValue(GLB_WLLS_MATCHID)
	local n_oldnext = GetGlbValue(GLB_WLLS_NEXT)
	local nOldClose = GetGlbValue(GLB_WLLS_CLOSE)
	
	--无变化直接返回
	if (n_oldsid == n_sid and
		n_oldtype == n_type and
		n_oldphase == n_phase and
		n_oldmid == n_mid and
		n_oldnext == n_next and
		nOldClose == nClose) then	--无变化直接返回
		return
	end
	
	--保存新值
	SetGlbValue(GLB_WLLS_SID, n_sid)
	SetGlbValue(GLB_WLLS_TYPE, n_type)
	SetGlbValue(GLB_WLLS_PHASE, n_phase)
	SetGlbValue(GLB_WLLS_MATCHID, n_mid)
	SetGlbValue(GLB_WLLS_NEXT, n_next)
	SetGlbValue(GLB_WLLS_CLOSE, nClose)
	
	if (n_phase == 1) then	--间歇期
		local str = format(TB_WLLS_PHASE_MSG[1], WLLS_TAB[n_next].name)
		Msg2SubWorld(str)
	elseif (n_phase == 2) then	--比赛期，无比赛
		if (n_oldsid ~= n_sid) then	--新赛季
			local str = format(TB_WLLS_PHASE_MSG[2], WLLS_TAB[n_type].name)
			Msg2SubWorld(str)
		else
			Msg2SubWorld(TB_WLLS_PHASE_MSG[3])
		end
	elseif (n_phase == 4) then	--开始比赛
		local tb_sub = wlls_get_subworld(2)
		local n_oldsub = SubWorld

		--取消可能正在等待开始的比赛
		for n_idx, nGroupIdx in tb_sub do
			SubWorld = n_idx
			CloseMission(WLLS_MSID_SCHEDULE)
		end
		
		if (n_mid <= 0) then	--Relay刚刚启动，不能开始比赛
			SetGlbValue(GLB_WLLS_PHASE, 3)	--阻止继续进入准备场
			if (n_oldmid > 0) then
				--为可能已经开始比赛的玩家恢复比赛ID
				SetGlbValue(GLB_WLLS_MATCHID, n_oldmid)
			end
		else
			--关闭全局计时Mission
			CloseGlbMission(WLLS_MSID_GLB)
			if (nClose ~= 3) then	-- 不是所有比赛都关了
				--打开全局计时Mission
				OpenGlbMission(WLLS_MSID_GLB)
				
				local str = format(TB_WLLS_PHASE_MSG[4], mod(n_mid, 100))
				local string = "<color=yellow>Võ lâm liên đấu<color> <color=Water>"..(mod(n_mid, 100)).."<color> <color=0xa9ffe0>đang trong giai đoạn báo danh. Các anh hùng muốn tham gia hãy nhanh chân đến <color=green>Sứ Giả Liên Đấu<color> ở thất đại thành thị để tham gia báo danh!"
				Msg2SubWorld(string)
				AddGlobalNews(str)
				WriteLog(date("%Y/%m/%d-%H:%M\t")..str)
				
				--开启所有准备场
				local tbGroup	= {}
				local n_oldsub = SubWorld
				for n_idx, nGroupIdx in tb_sub do
					SubWorld = n_idx
					local nMType	= wlls_get_mapinfo()
					local nLevel	= wlls_get_level(nMType)
					if (not FALSE(tbOpen[nLevel])) then	-- 没有关闭的话
						tbGroup[getn(tbGroup)+1]	= nGroupIdx
						print("sever phụ trách"..wlls_get_desc(3).."sever")
						OpenMission(WLLS_MSID_SCHEDULE)
					end
				end
				if (getn(tbGroup) > 0) then
					local szParam = GetPlayerCount().." "..join(tbGroup).." 1"	-- 1表示是开始报名后的第一次汇报
					LG_ApplyDoScript(0, "", "", "\\script\\leaguematch\\joinmatch.lua", "wlls_GsState", szParam , "", "")
				end
			end
		end
		SubWorld = n_oldsub
	else
		print("Đại hội Võ lam đang trong giai đoạn:"..n_phase.."("..n_mid..") ???")
	end
end

--让指定角色进入指定服务器的准备场，加入指定阵营
function wlls_player_join(str_playername, n_mtype, n_group, n_mscamp)
	_M("wlls_player_join", str_playername, n_mtype, n_group, n_mscamp)
	if (GetGlbValue(GLB_WLLS_PHASE) ~= 4) then	--时间已过
		n_group = nil
		n_mtype = 1
	end
	local n_playeridx = SearchPlayer(str_playername)
	if (n_playeridx > 0) then
		local n_old = PlayerIndex 
		PlayerIndex = n_playeridx
		if n_group then	--relay认为可以进入
			if not wlls_en_check() then	--跨服失败怎么判断？？？！！！
				local szResult = n_mtype.." "..n_group.." "..GetName()
				LG_ApplyDoScript(0, "", "", "\\script\\leaguematch\\joinmatch.lua", "wlls_onleave", szResult , "", "")
				return
			end
			SetTask(WLLS_TASKID_ORGCAMP, n_mscamp)
			--清除附加状态
			for i = 1, getn(WLLS_FORBID_ITEM) do
				RemoveSkillState(WLLS_FORBID_ITEM[i][3])
			end
			for i = 1, getn(WLLS_FORBID_STATES) do
				RemoveSkillState(WLLS_FORBID_STATES[i][2])
			end
			---------------------------------------------------------------------- n_group = 1 -- test gộp chung lại 1 đấu trường
			n_group = GetnGroup(n_mtype);
			Msg2Player("<color=yellow>Sau khi vào khu vực thi đấu<color>, không thể di chuyển vật phẩm trong hành trang nhưng vẫn có thể sử dụng vật phẩm trong hành trang và thanh công cụ.");
			SetRevPos(wlls_get_mapid(1, n_mtype, n_group), 1)	--重生点在所在比赛服务器的会场
			local n_mapid = wlls_get_mapid(2, n_mtype, n_group)
			_M(n_mapid, "wlls_get_mapid", n_mtype, n_group)
			-- Msg2Player("<enter>n_mapid: "..n_mapid.."<enter>n_mtype:"..n_mtype.."<enter>n_group:"..n_group.."")
			NewWorld(n_mapid, WLLS_MAPPOS_PRE[1], WLLS_MAPPOS_PRE[2])
		else	--不能进入
			Say(TB_WLLS_JOIN_SAY[n_mtype], 0)
		end
		PlayerIndex = n_old
	end
end

-- 返回指定奖品信息
function wlls_get_awardinfo(n_type, n_level, n_award)
	local str	= WLLS_LEVEL_DESC[n_level] .. " (" .. WLLS_TAB[n_type].name .. ") thứ "

	local tb_award	= WLLS_TAB[n_type].award_rank[n_level]
	
	local n_start, n_end	= 1, 1
	if (n_award > 1) then
		n_start	= tb_award[n_award - 1][1] + 1
	end
	n_end	= tb_award[n_award][1]
	
	if (n_start ~= n_end) then
		str	= str .. n_start .. "~" .. n_end
	else
		str	= str .. n_end
	end
	str	= str .. "phần thưởng (" .. tb_award[n_award][3] .. ") "
	
	return str
end

-- 返回指定排名应该领取的奖项
function wlls_get_rankinfo(tb_award, n_rank)
	if (n_rank <= 0) then
		return nil
	end
	local n_award
	for i = getn(tb_award), 1, -1 do
		if (tb_award[i][1] >= n_rank) then
			n_award = i
		else
			break
		end
	end
	return n_award
end

--查询本角色已领取了什么奖励
function wlls_awardinfo(b_Msg)
	local str
	local n_got		= GetTask(WLLS_TASKID_GOTAWARD)
	local n_type	= GetByte(n_got, 4)
	local n_level	= GetByte(n_got, 3)
	local n_award	= GetByte(n_got, 2)
	local n_sid		= GetByte(n_got, 1)
	if (n_award == 0) then
		if (n_sid == 0) then
			str	= "chưa nhận qua"
		else
			str	= "hạng thứ " .. n_sid .. "liên đấu lần này, chưa biết nội dung"
		end
	else
		str	= "hạng thứ " .. n_sid .. "lần này" .. wlls_get_awardinfo(n_type, n_level, n_award)
	end

	local n_awardex	= GetTask(WLLS_TASKID_AWARDEX)
	local n_type	= GetByte(n_awardex, 4)
	local n_level	= GetByte(n_awardex, 3)
	local n_awarderr= GetByte(n_awardex, 2)
	local n_award	= GetByte(n_awardex, 1)
	
	if b_Msg then
		Msg2Player(str)
	end

	return str
end

function wlls_reload(bRelay)
	LoadScript( "\\script\\missions\\leaguematch\\npc\\officer.lua" )
	LoadScript( "\\script\\missions\\leaguematch\\npc\\helper.lua" )
	LoadScript( "\\script\\missions\\leaguematch\\npc\\signup.lua" )
	LoadScript( "\\script\\missions\\leaguematch\\npc\\housecarl.lua" )
	LoadScript( "\\script\\missions\\leaguematch\\npc\\chefu.lua" )
	LoadScript( "\\script\\missions\\leaguematch\\npc\\chuwuxiang.lua" )
	LoadScript( "\\script\\missions\\leaguematch\\npc\\yaoshang.lua" )
	LoadScript( "\\script\\missions\\leaguematch\\combat\\mission.lua" )
	LoadScript( "\\script\\missions\\leaguematch\\combat\\playerdeath.lua" )
	LoadScript( "\\script\\missions\\leaguematch\\schedule\\newworld.lua" )
	LoadScript( "\\script\\missions\\leaguematch\\schedule\\mission.lua" )
	LoadScript( "\\script\\missions\\leaguematch\\schedule\\newworld.lua" )
	LoadScript( "\\script\\missions\\leaguematch\\glbmission\\mission.lua" )
	LoadScript( "\\script\\missions\\leaguematch\\glbmission\\combat.lua" )
	LoadScript( "\\script\\missions\\leaguematch\\glbmission\\schedule.lua" )
	LoadScript( "\\script\\global\\server_playerlevelup.lua" )
	LoadScript( "\\script\\global\\login.lua" )
	if (bRelay) then
		LG_ApplyDoScript(0, "", "", "\\script\\leaguematch\\joinmatch.lua", "ReloadAllScript", "" , "", "")
	end
	Msg2Player("WLLS file gốc đã quá tải"..date())
	print("===============WLLS file gốc đã quá tải"..date())
end


