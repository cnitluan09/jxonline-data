Include( "\\script\\missions\\leaguematch\\head.lua" )

--置越级状态
function wlls_set_over(str_lgname, str_plname)
	local n_over = GetGlbValue(GLB_WLLS_SID)
	if (GetGlbValue(GLB_WLLS_PHASE) == 1) then	--间歇期算下一个赛季
		n_over = n_over + 1
	end
	LG_ApplySetMemberTask(WLLS_LGTYPE, str_lgname, str_plname, WLLS_LGMTASK_OVER, n_over, "", "")
end

--升级检查
function wlls_leveupcheck()
	local str_plname = GetName();
	local n_lid = LG_GetLeagueObjByRole(WLLS_LGTYPE, str_plname)
	if (FALSE(n_lid)) then	--无战队
		return
	end
	
	local str_lgname = LG_GetLeagueInfo(n_lid)
	local n_over = LG_GetMemberTask(WLLS_LGTYPE, str_lgname, str_plname, WLLS_LGMTASK_OVER)
	if (n_over > 0) then	--早已越级
		return
	end

	local n_mtype = LG_GetLeagueTask(n_lid, WLLS_LGTASK_MTYPE)
	local n_mytype = LG_GetLeagueTask(n_lid, WLLS_LGTASK_STYPE)
	local n_level = WLLS_TAB[n_mytype].match_type[n_mtype].level
	if (n_level == 1) then	--新秀战队成员，判断是否越级
		if (GetLevel() >= WLLS_LEVEL_SENIOR) then	--已经越级
			wlls_set_over(str_lgname, str_plname)
			Msg2Player("Đẳng cấp hiện giờ của bạn đã vượt quá yêu cầu tham gia <color=yellow>Võ lâm Kiệt xuất<color> nhưng bạn vẫn có thể tham gia <color=yellow>Võ lâm Kiệt xuất<color> lần này. Quý sau bạn sẽ không thể tham gia <color=yellow>Võ Lâm đại hội<color>.")
			return
		end
	end

	local n_job = LG_GetMemberTask(WLLS_LGTYPE, str_lgname, str_plname, WLLS_LGMTASK_JOB)
	if (n_mytype == 3 and n_job == 0) then	--师徒联赛，判断徒弟是否越级
		if (GetLevel() >= 90) then	--已经越级
			wlls_set_over(str_lgname, str_plname)
			Msg2Player("Đẳng cấp của bạn đã vượt qua quy định của cuộc thi <color=yellow>Sư đồ song đấu<color> nhưng bạn vẫn có thể tham gia thi đấu <color=yellow>giải ba<color>. Trước tiên cần lập lại đội mới")
			return
		end
	end
end
