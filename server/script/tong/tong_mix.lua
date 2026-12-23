function DefFun2(n1, n2)
	return 1
end
function DefFun3(n1, n2, n3)
	return 1
end
Include("\\script\\tong\\workshop\\workshop_setting.lua")
if MODEL_GAMESERVER == 1 or MODEL_RELAY == 1 then
IncludeLib("TONG")
Include("\\script\\tong\\contribution_entry.lua")
Include("\\script\\tong\\log.lua")
Include("\\script\\tong\\addtongnpc.lua")
if MODEL_GAMESERVER == 1 then
Include("\\script\\maps\\checkmap.lua")
Include("\\script\\lib\\gb_taskfuncs.lua")
end
function MONEYFUND_ADD_R(nTongID, nAdd)
	if (TONG_GetMoney(nTongID) + nAdd < 0)then
		return 0
	end
	local szMember = TONGM_GetName(nTongID, ExecutorId);
	local szMsg;
	if (nAdd > 0) then
		szMsg = szMember.." đã đóng góp "..nAdd.." lượng vào ngân quỹ bang hội"
	else
		szMsg = szMember.." đã rút từ ngân quỹ bang hội"..(-nAdd).." lượng"
	end	
	Msg2Tong(nTongID, szMsg)
	if (abs(nAdd) >= 1000000) then
		TONG_ApplyAddEventRecord(nTongID, szMsg);
		cTongLog:WriteInfTB("FUND", "moneyadd", nTongID, {add = nAdd})
	end
	return 1
end
function MONEYFUND_ADD_G_1(nTongID, nAdd)
	local nCash = GetCash()
	if (nCash < nAdd)then
		Msg2Player("Không đủ ngân lượng!")
		return 0
	end
	local nMax = 2000000000	
	if (abs(nAdd) > nMax) then
		Msg2Player("Ngân lượng nạp vào quá nhiều!")
		return 0
	end
	if (nAdd > 0)then	
		if Pay(nAdd) ~= 1 then
			return 0
		end
	else			
		if nCash > nMax + nAdd then 
			Msg2Player("Không thể rút ngân lượng! Số ngân lượng trong hành trang sẽ vượt mức cho phép!")
			return 0
		end
	end
	return 1
end
function MONEYFUND_ADD_G_2(nTongID, nAdd)
	if (nAdd < 0)then
		Earn(-nAdd)
	end
	return 1
end
function MONEYFUND2BUILDFUND_R(nTongID, nOffer)
	if (TONG_GetMoney(nTongID) < nOffer)then
		return 0
	end
	local nCurFund = TONG_GetWeekBuildFund(nTongID)
	local nAdd = floor(nOffer/COEF_CONTRIB_TO_VALUE)
	if (nCurFund +  nAdd > tongGetWeekBuildUpper(nTongID, TONG_GetBuildLevel(nTongID)))then
		return 0
	end
	if (TONG_ApplyAddMoney(nTongID, -nOffer) == 1 and TONG_ApplyAddBuildFund(nTongID, nAdd) == 1)then
------------------------------------------------------------------------------------------------------------
	TONG_ApplyAddTaskValue(nTongID, TONGTSK_AntiHackMoney,-(nOffer*10000));
------------------------------------------------------------------------------------------------------------
		TONG_ApplyAddWeekBuildFund(nTongID, nAdd)
		local szMember = TONGM_GetName(nTongID, ExecutorId);
		local szMsg = szMember.." làm cho"..nOffer.."Ngân sách bang chuyển "..nAdd.." vạn lượng vào ngân sách kiến thiết"
		TONG_ApplyAddTaskValue(nTongID, TONGTSK_MONEYFUND2BF, nAdd)
		TONG_ApplyAddEventRecord(nTongID, szMsg);	
		Msg2Tong(nTongID, szMsg);
		cTongLog:WriteInfTB("FUND", "moneyfund2buildfund", nTongID, {money = nOffer, buildfund = nAdd})
		return 1
	end
	return 0
end
function MONEYFUND2BUILDFUND_G_1(nTongID, nOffer)
	if (TONG_GetMoney(nTongID) < nOffer)then
		Msg2Player("Ngân sách bang hội không đủ")
		return 0
	end
	if (nOffer < 10000)then
		Msg2Player("Chuyển khoản tối thiểu là 1 vạn lượng!")
		return 0
	end
	local nCurFund = TONG_GetWeekBuildFund(nTongID)
	if (nCurFund + nOffer/COEF_CONTRIB_TO_VALUE > tongGetWeekBuildUpper(nTongID, TONG_GetBuildLevel(nTongID)))then
		Msg2Player("Không thể chuyển ngân, vì sẽ làm ngân sách kiến thiết bang vượt quá giới hạn tuần!")
		return 0
	end
	return 1
end
MONEYFUND2BUILDFUND_G_2 = DefFun2
function BUILDFUND2WARFUND_R(nTongID, nOffer)
	if (TONG_GetBuildFund(nTongID) >= nOffer)then
		if (TONG_ApplyAddBuildFund(nTongID, -nOffer) == 1 and TONG_ApplyAddWarBuildFund(nTongID, nOffer) == 1) then
			local szMember = TONGM_GetName(nTongID, ExecutorId);
			local szMsg = szMember.." làm cho"..nOffer.." vạn ngân sách kiến thiết chuyển sang ngân sách chiến bị."
			TONG_ApplyAddTaskValue(nTongID, TONGTSK_BF2WF, nOffer)	
			TONG_ApplyAddEventRecord(nTongID, szMsg);	
			Msg2Tong(nTongID, szMsg);
			cTongLog:WriteInfTB("FUND", "buildfund2warfund", nTongID, {buildfund2warfund = nOffer})
			return 1
		end		
	end
	return 0
end
function BUILDFUND2WARFUND_G_1(nTongID, nOffer)
	if (TONG_GetBuildFund(nTongID) <  nOffer)then
		Msg2Player("Ngân sách kiến thiết bang không đủ!")
		return 0
	end
	return 1
end
BUILDFUND2WARFUND_G_2 = DefFun2
function MONEY2BUILDFUND_R(nTongID, nOffer)
	local nTotalBuildfundAdd = floor(nOffer / 10000)
	local nBuildfundAdd = 0
	local nStoredAdd = 0
	local nCurBuildFund = TONG_GetWeekBuildFund(nTongID)
	local nWeekBuildUpper = tongGetWeekBuildUpper(nTongID, TONG_GetBuildLevel(nTongID))
	if (nCurBuildFund >= nWeekBuildUpper)then
		nStoredAdd = nTotalBuildfundAdd
		nBuildfundAdd = 0
	elseif (nCurBuildFund + nTotalBuildfundAdd >= nWeekBuildUpper)then
		nStoredAdd = nTotalBuildfundAdd -  (nWeekBuildUpper - nCurBuildFund)
		nBuildfundAdd = nTotalBuildfundAdd - nStoredAdd
	else
		nStoredAdd = 0
		nBuildfundAdd = nTotalBuildfundAdd
	end
	if (nBuildfundAdd > 0)then
		TONG_ApplyAddBuildFund(nTongID, nBuildfundAdd)
		TONG_ApplyAddWeekBuildFund(nTongID, nBuildfundAdd)
	end
	if (nStoredAdd > 0)then
		TONG_ApplyAddStoredBuildFund(nTongID, nStoredAdd)
	end
	local szMember = TONGM_GetName(nTongID, ExecutorId);
	local szMsg = szMember.." đã đóng góp "..(nOffer / 10000).." vạn lượng vào ngân sách kiến thiết bang"
	TONG_ApplyAddTaskValue(nTongID, TONGTSK_MONEY2BF, nTotalBuildfundAdd)
	if (nOffer >= 1000000) then
		TONG_ApplyAddEventRecord(nTongID, szMsg);	
	end
	Msg2Tong(nTongID, szMsg);
	cTongLog:WriteInfTB("FUND", "money2buildfund", nTongID, {money = nOffer, buildfund = nBuildfundAdd, storebuildfund = nStoredAdd})
	return 1
end
function MONEY2BUILDFUND_G_1(nTongID, nOffer)
	if (nOffer < 10000)then
		Msg2Player("Mỗi lần quyên góp tối thiểu là 1 vạn lượng!")
		return 0
	end
	if (GetCash() < nOffer)then
		Msg2Player("Ngân lượng không đủ!")
		return 0
	end
	if (TONGM_GetFigure(nTongID, GetName()) == TONG_RETIRE)then
		Msg2Player("ẩn sỹ không thể đóng góp!")
		return 0
	end
	local nContribution = floor(nOffer/COEF_CONTRIB_TO_VALUE)
	local nWeekTotal = GetWeeklyOffer()
	if (nWeekTotal + nContribution > MAX_WEEK_CONTRIBUTION)then
		Msg2Player("Không thể đóng góp, vì làm cho điểm cống hiến tích lũy sẽ vượt quá giới hạn tuần!")
		return 0
	end
	Pay(nOffer)
	AddWeeklyOffer(nContribution)
	AddCumulateOffer(nContribution)
	if (AddContribution(nContribution) ~= 1)then
		return 0
	end
	Msg2Player("Bạn đóng góp <color=gold>"..nOffer.."<color> lượng vào ngân sách kiến thiết bang, nhận được <color=green>"..nContribution.."<color> điểm cống hiến")
	return 1
end
MONEY2BUILDFUND_G_2 = DefFun2
function CONTRIBUTION2STOREOFFER_R(nTongID, nExecutor, nOffer)
	if (TONG_ContributeOffer(nTongID, nExecutor, nOffer) ~= 1) then
		return 0
	end
	local szMember = TONGM_GetName(nTongID, ExecutorId);
	local szMsg = szMember.." đã đóng góp "..nOffer.." điểm cống hiến vào ngân sách cống hiến bang"
	if (nOffer >= 100) then
		TONG_ApplyAddEventRecord(nTongID, szMsg);
	end
	Msg2Tong(nTongID, szMsg);
	cTongLog:WriteInfTB("FUND", "contribution2storeoffer", nTongID, {contribution2storeoffer = nOffer})
	return 1
end
function CONTRIBUTION2STOREOFFER_G_1(nTongID, nExecutor, nOffer)
	if (GetContribution() < nOffer or AddContribution(-nOffer, 0) ~= 1)then
		Msg2Player("Điểm cống hiến không đủ!")
		return 0
	end
	return 1
end
CONTRIBUTION2STOREOFFER_G_2 = DefFun3
g_szFigure = { "Toàn thể bang hội", "Bang chủ ", "Trưởng Lão", "Đội trưởng", "Đệ tử ", "ẩn sỹ" }
function STOREOFFER2CONTRIBUTION1_R(nTongID, nFigure, nOffer)
	if (TONG_IsExist(nTongID) ~= 1)then
		return 0
	end
	if (TONG_DistributeOfferToGroup(nTongID, nFigure, nOffer) == 1) then
		local szMaster = TONGM_GetName(nTongID, ExecutorId);
		local szMsg = szMaster.."Thành viên trên mạng"..g_szFigure[nFigure+2].."("..nCounts.." người) được phân phát "..nOffer.." điểm cống hiến!"
		TONG_ApplyAddEventRecord(nTongID, szMsg);
		Msg2Tong(nTongID, szMsg);
		cTongLog:WriteInfTB("FUND", "storeoffer2contribution1", nTongID, {storeoffer2contribution = nOffer})
		return 1
	end
	return 0
end
function STOREOFFER2CONTRIBUTION1_G_1(nTongID, nFigure, nOffer)
	local nCounts = TONG_GetOnlineCount(nTongID, nFigure)
	if (TONG_GetStoredOffer(nTongID) < nCounts * nOffer)then
		Msg2Player("Ngân sách cống hiến không đủ để phát!")
		return 0
	end	
	return 1
end
STOREOFFER2CONTRIBUTION1_G_2 = DefFun3
function STOREOFFER2CONTRIBUTION2_R(nTongID, nMemberID, nOffer)
	if (TONGM_IsExist(nTongID, nMemberID) == 0)then
		return 0
	end
	if (TONG_DistributeOfferToMember(nTongID, nMemberID, nOffer) == 1) then
		local szMaster = TONGM_GetName(nTongID, ExecutorId);
		local szMember = TONGM_GetName(nTongID, nMemberID);
		local szMsg = format("%s phát cho %s %d điểm cống hiến dự trữ",szMaster,szMember,nOffer);
		if (nOffer > 100)then
			TONG_ApplyAddEventRecord(nTongID, szMsg);	
		end
		Msg2Tong(nTongID, szMsg);
		cTongLog:WriteInfTB("FUND", "storeoffer2contribution2", nTongID, {storeoffer2contribution = nOffer, member = szMember})
		return 1
	end
	return 0
end
function STOREOFFER2CONTRIBUTION2_G_1(nTongID, nMemberID, nOffer)
	if (TONGM_IsExist(nTongID, nMemberID) == 0)then
		Msg2Player("Ngân sách điểm cống hiến chỉ có thể phát cho thành viên trong bang!")
		return 0
	end
	if (TONG_GetStoredOffer(nTongID) < nOffer)then
		Msg2Player("Ngân sách cống hiến không đủ!")
		return 0
	end	
	return 1
end
STOREOFFER2CONTRIBUTION2_G_2 = DefFun3
function MEMBER_KICK_R(nTongID, nMemberID, nFlag)
	if (TONGM_IsExist(nTongID, nMemberID) ~= 1) then
		return 0;
	end
------------------------------------------------------------------------------------------------------------
	OutputMsg("sss"..TONGM_GetName(nTongID, ExecutorId))
------------------------------------------------------------------------------------------------------------
	local nMemberFigure = TONGM_GetFigure(nTongID, nMemberID);
	if (nMemberFigure == 0 or nMemberFigure == 1) then
		local szExecutorName = TONGM_GetName(nTongID, ExecutorId);
		Msg2PlayerByName(szExecutorName, TB_TONG_FIGURE_NAME[nMemberFigure].." không thể bị trục xuất!");
		return 0;
	end
	local nStoredBuildFund = TONG_GetStoredBuildFund(nTongID)
	local nBuildFund = TONG_GetBuildFund(nTongID)
	local nWarFund = TONG_GetWarBuildFund(nTongID)
	local nOffer = TONGM_GetOffer(nTongID, nMemberID)
	if (nOffer <= 0) then
		local szExcutor = TONGM_GetName(nTongID, ExecutorId);
		local szMember = TONGM_GetName(nTongID, nMemberID);
		local szMsg = szExcutor.." trục xuất "..szMember.." ra khỏi bang hội!"
		Msg2Tong(nTongID, szMsg)
		cTongLog:WriteInfTB("MEMBER", "kick", nTongID, {member = szMember})
		return 1
	end
	local nDel = (nOffer + 19) / 20
	TONGM_ApplyAddOffer(nTongID, nMemberID, -nDel)
	local nBuildDec = floor(nOffer * 0.6)
	local nWarBuildDec = floor(nOffer * 0.4)
	if (nWarFund < nWarBuildDec)then
		return 0
	end
	if (nStoredBuildFund < nBuildDec)then
		if (nBuildFund < nBuildDec - nStoredBuildFund)then
			return 0
		end
		TONG_ApplyAddStoredBuildFund(nTongID, -nStoredBuildFund)
		TONG_ApplyAddBuildFund(nTongID, nStoredBuildFund - nBuildDec)
	else
		TONG_ApplyAddStoredBuildFund(nTongID, -nBuildDec)		
	end
	TONG_ApplyAddTaskValue(nTongID, TONGTSK_WEEK_BFCONSUME, nBuildDec)
	TONG_ApplyAddWarBuildFund(nTongID, -nWarBuildDec)
	TONG_ApplyAddTaskValue(nTongID, TONGTSK_WEEK_WSCONSUME, nWarBuildDec)
	local szExcutor = TONGM_GetName(nTongID, ExecutorId);
	local szMember = TONGM_GetName(nTongID, nMemberID);
	local szMsg = szExcutor.." trục xuất "..szMember.." trục xuất khỏi bang hội, ngân sách kiến thiết dự trữ giảm"..nBuildDec..
		" vạn, ngân sách chiến bị giảm"..nWarBuildDec.." vạn!"
	Msg2Tong(nTongID, szMsg)	
	if (nStoredBuildFund < nBuildDec)then
		Msg2Tong(nTongID, "Khi trục xuất người ngân sách kiến thiết dự trữ không đủ, phần thiếu hụt sẽ khấu trừ vào ngân sách kiến thiết!")	
	end
	cTongLog:WriteInfTB("MEMBER", "kick", nTongID, {member = szMember, builddec = nBuildDec, warbuilddec = nWarBuildDec})
	return 1
end
function MEMBER_KICK_G_1(nTongID, nMemberID, nFlag)
--------------------------------------------------------------------------------------------------------------------------
	print("Kick chay ne troi oi"..TONGM_GetName(nTongID, ExecutorId))
--------------------------------------------------------------------------------------------------------------------------
	if (TONGM_IsExist(nTongID, nMemberID) ~= 1) then
		return 0;
	end
	local nMemberFigure = TONGM_GetFigure(nTongID, nMemberID);
	if (nMemberFigure == 0 or nMemberFigure == 1) then
		local szExecutorName = TONGM_GetName(nTongID, ExecutorId);
		Msg2Player(TB_TONG_FIGURE_NAME[nMemberFigure].." không thể bị trục xuất!");
		return 0;
	end	
	local nKickCount = TONG_GetTaskValue(nTongID, TONGTSK_MEMBER_KICK_COUNT);	
	local nKickDate  = TONG_GetTaskValue(nTongID, TONGTSK_MEMBER_KICK_DATE);	
	local nDate 	 = tonumber(GetLocalDate("%Y%m%d"));						
	if (nKickDate ~= nDate) then
		nKickCount = 0;
		nKickDate  = nDate;
		TONG_ApplySetTaskValue(nTongID, TONGTSK_MEMBER_KICK_COUNT, 	nKickCount);
		TONG_ApplySetTaskValue(nTongID, TONGTSK_MEMBER_KICK_DATE, 	nKickDate);
	end
	
	if(nKickCount >= MAX_KICK_COUNT) then
		local szMsg = format("Mỗi ngày chỉ được giải tán %d bang chúng!",MAX_KICK_COUNT);
		Msg2Player(szMsg);
		return 0;
	end
	
	local nStoredBuildFund = TONG_GetStoredBuildFund(nTongID)
	local nBuildFund = TONG_GetBuildFund(nTongID)
	local nWarFund = TONG_GetWarBuildFund(nTongID)
	local nOffer = TONGM_GetOffer(nTongID, nMemberID)
	if (nOffer <= 0)then
		TONG_ApplySetTaskValue(nTongID, TONGTSK_MEMBER_KICK_COUNT, nKickCount+1);
		return 1
	end
	local nBuildDec = floor(nOffer * 0.6)
	local nWarBuildDec = floor(nOffer * 0.4)
	if (nFlag == 1)then
------------------------------------------------------------------------------------------------------------
	print("Kick chay ne 1")
------------------------------------------------------------------------------------------------------------
		Say("<#>Trục xuất thành viên sẽ khấu trừ ngân sách kiến thiết dự trữ của bang"..nBuildDec.." vạn (nếu ngân sách kiến thiết dự trữ không đủ sẽ trừ vào ngân sách kiến thiết) và ngân sách chiến bị"..nWarBuildDec.." vạn, có đồng ý không?", 
			2, "Trục xuất/#KickConfirm("..nTongID..","..nMemberID..")", "Hủy bỏ /#Cancel")
	elseif (nFlag == 2)then
------------------------------------------------------------------------------------------------------------
		print("Kick chay ne 2 ")
------------------------------------------------------------------------------------------------------------
		if (nWarFund < nWarBuildDec)then
			Msg2Player("Sau khi trục xuất thành viên, ngân sách chiến bị sẽ khấu trừ thành số âm, tạm thời không thể trục xuất thành viên!")
			return 0
		end
		if (nStoredBuildFund < nBuildDec)then
			if (nBuildFund < nBuildDec - nStoredBuildFund)then
				Msg2Player("Sau khi trục xuất thành viên, ngân sách kiến thiết sẽ khấu trừ thành số âm, tạm thời không thể trục xuất thành viên!")
				return 0
			end
		end			
		TONG_ApplySetTaskValue(nTongID, TONGTSK_MEMBER_KICK_COUNT, nKickCount+1);
		return 1
	end
	return 0
end
function MEMBER_KICK_G_2(nTongID, nMemberID, nFlag)
	return 1
end
------------------------------------------------------------------------------------------------------------
function KickConfirm(nTongID, nMemberID)
	if TONG_GetMemberCount(nTongID, -1) >= 2 then
	TONG_ApplyKickMember(nTongID, nMemberID, 2)
	end
end
------------------------------------------------------------------------------------------------------------
function MEMBER_RETIRE_R(nTongID, nMemberID, bRetireOrNot)
	local szExecutorName = TONGM_GetName(nTongID, ExecutorId);
	local szMemberName = TONGM_GetName(nTongID, nMemberID);
	local nTodayDate = floor(GetSysCurrentTime() / (3600*24));
	local nFigure = TONGM_GetFigure(nTongID, nMemberID);
	if (bRetireOrNot == 1) then
		if (nFigure ~= 2 and nFigure ~= 3) then
			local szPerson = szMemberName;
			if (ExecutorId == nMemberID) then
				szPerson = "Bạn ";
			end
			Msg2PlayerByName(szExecutorName, szPerson.." đảm nhiệm chức vụ quan trọng, không thể thoái ẩn, chỉ có đội trưởng và bang chúng mới có thể thoái ẩn!");
			return 0;
		end
		local nRetiredMemberCount = TONG_GetMemberCount(nTongID, 4);
		if (nRetiredMemberCount >= floor((TONG_GetMemberCount(nTongID) + nRetiredMemberCount) * TONGMEMBER_RETIRE_MAX_RATE)) then
			Msg2PlayerByName(szExecutorName, "Trước mắt số người thoái ẩn của bang đã đạt giới hạn, không thể tiếp tục sử dụng thao tác thoái ẩn"..nRetiredMemberCount);
			return 0;
		end
		local szMsg = ""
		if (ExecutorId ~= nMemberID) then
			if (TONGM_GetOnline(nTongID, nMemberID) == 1 or
				nTodayDate - TONGM_GetLastOnlineDate(nTongID, nMemberID) < TONGMEMBER_RETIRE_REQUIRE_DAY) then
					Msg2PlayerByName(szExecutorName, "Chỉ có thể cho thoái ẩn đối với thành viên không lên mạng từ "..TONGMEMBER_RETIRE_REQUIRE_DAY.." ngày trở lên!");
					return 0;
			end
			szMsg = szExecutorName.." vs "..szMemberName.."Tiến hành thao tác thoái ẩn"
		else
			szMsg = szMemberName.."Thoái ẩn khỏi bang hội"
		end
		Msg2Tong(nTongID, szMsg);
		TONGM_ApplySetRetireDate(nTongID, nMemberID, nTodayDate);
		cTongLog:WriteInfTB("MEMBER", "retire", nTongID, {member = szMemberName})
	elseif (bRetireOrNot == 0) then
		if (nFigure ~= 4) then
			cTongLog:WriteErr("MEMBER", "unretire", nTongID, {member = szMemberName})
			return 0;
		end
		if (nTodayDate - TONGM_GetRetireDate(nTongID, nMemberID) < TONGMEMBER_UNRETIRE_REQUIRE_DAY) then
			Msg2PlayerByName(szExecutorName, "Kể từ ngày thoái ẩn"..TONGMEMBER_UNRETIRE_REQUIRE_DAY.." ngày sau ngày thoái ẩn mới có thể hủy bỏ thoái ẩn!");
			return 0;
		end
		Msg2PlayerByName(szExecutorName, "Hủy bỏ thoái ẩn thành công!");
		TONGM_ApplySetRetireDate(nTongID, nMemberID, 0);
		cTongLog:WriteInfTB("MEMBER", "unretire", nTongID, {member = szMemberName})
	end
	local nTongLevel = TONG_GetBuildLevel(nTongID)
	if nTongLevel <= 0 then
		return 1
	end
	local nConsume = wsGetAllDayConsume(nTongID)
	nConsume = nConsume + tongGetBaseMaintainFund(nTongID, nTongLevel)
	local nPerStandFund = floor(nConsume * 7 / TONG_GetMemberCount(nTongID, -1))
	TONG_ApplySetPerStandFund(nTongID, nPerStandFund)
	return 1;
end
function MEMBER_RETIRE_G_1(nTongID, nMemberID, bRetireOrNot)
	local nFigure = TONGM_GetFigure(nTongID, nMemberID);
	if (bRetireOrNot == 1) then
		local szMemberName = TONGM_GetName(nTongID, nMemberID);
		if (nFigure ~= 2 and nFigure ~= 3) then
			local szPerson = szMemberName;
			if (GetTongMemberID() == nMemberID) then
				szPerson = "Bạn ";
			end
			Msg2Player(szPerson.." đảm nhiệm chức vụ quan trọng, không thể thoái ẩn, chỉ có đội trưởng và bang chúng mới có thể thoái ẩn!");
			return 0;
		end
		local nRetiredMemberCount = TONG_GetMemberCount(nTongID, 4);
		if (nRetiredMemberCount >= floor((TONG_GetMemberCount(nTongID) + nRetiredMemberCount) * TONGMEMBER_RETIRE_MAX_RATE)) then
			Msg2Player("Trước mắt số người thoái ẩn của bang đã đạt giới hạn, không thể tiếp tục sử dụng thao tác thoái ẩn");
			return 0;
		end
	else
		if (nFigure ~= 4) then	
			return 0;
		end
	end
	return 1;
end
MEMBER_RETIRE_G_2 = DefFun3
function MEMBER_ONLINE_R(nTongID, nMemberID, bOnline)
	if (bOnline == 1) then
	else
		local nTodayDate = floor(GetSysCurrentTime() / (3600*24));
		TONGM_ApplySetLastOnlineDate(nTongID, nMemberID, nTodayDate);
	end
	return 1;
end
MEMBER_ONLINE_G_1 = DefFun3
MEMBER_ONLINE_G_2 = DefFun3
function MEMBER_REMOVE_R(nTongID, nMemberID)
	local nTongLevel = TONG_GetBuildLevel(nTongID)
	local szMember = TONGM_GetName(nTongID, nMemberID);
	cTongLog:WriteInfTB("MEMBER", "remove", nTongID, {member = szMember});
	if nTongLevel <= 0 then
		return 1
	end
	local nConsume = wsGetAllDayConsume(nTongID)
	nConsume = nConsume + tongGetBaseMaintainFund(nTongID, nTongLevel)
	local nPerStandFund = floor(nConsume * 7 / TONG_GetMemberCount(nTongID, -1))
	TONG_ApplySetPerStandFund(nTongID, nPerStandFund)
	return 1
end
MEMBER_REMOVE_G_1 = DefFun2
MEMBER_REMOVE_G_2 = DefFun2
function MEMBER_ADD_R(nTongID, nMemberID, nOfferBring)
	local nBuildAdd = floor(nOfferBring * 0.6)
	local nWarBuildAdd = floor(nOfferBring * 0.4)
	TONG_ApplyAddStoredBuildFund(nTongID, nBuildAdd)
	TONG_ApplyAddWarBuildFund(nTongID, nWarBuildAdd)
	TONG_ApplyAddTaskValue(nTongID, TONGTSK_WEEK_BFADD, nBuildAdd)
	TONG_ApplyAddTaskValue(nTongID, TONGTSK_WEEK_WFADD, nWarBuildAdd)
	local szMember = TONGM_GetName(nTongID, nMemberID)
	local szMsg = szMember.." gia nhập bổn bang, ngân sách kiến thiết dự trữ bang hội tăng"..nBuildAdd..
		" vạn, ngân sách chiến bị tăng"..nWarBuildAdd.." vạn!"
	Msg2Tong(nTongID, szMsg)
	local szExecutor = TONGM_GetName(nTongID, ExecutorId);
	cTongLog:WriteInfTB("MEMBER", "add", nTongID, {member = szMember, buildadd = nBuildAdd, warbuildadd = nWarBuildAdd})
	local nTongLevel = TONG_GetBuildLevel(nTongID)
	if nTongLevel <= 0 then
		return 1
	end
	local nConsume = wsGetAllDayConsume(nTongID)
	nConsume = nConsume + tongGetBaseMaintainFund(nTongID, nTongLevel)
	local nPerStandFund = floor(nConsume * 7 / TONG_GetMemberCount(nTongID, -1))
	TONG_ApplySetPerStandFund(nTongID, nPerStandFund)
	return 1
end
------------------------------------------------------------------------------------------------------------
function MEMBER_ADD_G_1(nTongID, nMemberID, nOfferBring)
Msg2Player("sssssssssssss")
return 1
end

function MEMBER_ADD_G_2(nTongID, nMemberID, nOfferBring)
Msg2Player(format("Chết cmmd %d %d ",nTongID,nMemberID))
return 1
end
------------------------------------------------------------------------------------------------------------
function MEMBER_SETFIGURE_R(nTongID, nMemberID, nFigure)
	if (nFigure == TONG_ELDER)then
		if TONG_GetMemberCount(nTongID, TONG_ELDER) >= MAX_ELDER_COUNT then
			if ExecutorId and ExecutorId ~= 0 then 
				Msg2PlayerByName(TONGM_GetName(nTongID, ExecutorId), "Số lượng trưởng lão đã đạt giới hạn!");
			end	
			return 0
		end
	elseif (nFigure == TONG_MANAGER)then
		if TONG_GetMemberCount(nTongID, TONG_MANAGER) >= MAX_MANAGER_COUNT then
			if ExecutorId and ExecutorId ~= 0 then 
				Msg2PlayerByName(TONGM_GetName(nTongID, ExecutorId), "Số lượng đội trưởng đã đạt giới hạn!");
			end					
			return 0	
		end
	end
	local szMember = TONGM_GetName(nTongID, nMemberID);
	cTongLog:WriteInfTB("MEMBER", "setfigure", nTongID, {member = szMember, figure = nFigure});
	return 1
end
MEMBER_SETFIGURE_G_1 = DefFun3
MEMBER_SETFIGURE_G_2 = DefFun3
function MAP_SET_R(nTongID, nMapID)
	if (TONG_GetTongMap(nTongID) ~= 0)then
		return 0
	end
	local szMsg = "Đã có khu vực bang hội chung, nhấp vào nút <Vào bổn bang> để đi vào khu vực này!"
	Msg2Tong(nTongID, szMsg)		
	TONG_ApplyAddHistoryRecord(nTongID, szMsg);	
	TONG_ApplyAddEventRecord(nTongID, szMsg);	
	cTongLog:WriteInfTB("MAP", "set", nTongID, {mapid = nMapID});
	return 1
end
MAP_SET_G_1	= DefFun2
MAP_SET_G_2	= DefFun2

function GenParam(aInfo)
	local i = aInfo[1]
	aInfo[1] = i+1
	local mapcopy = aDynMapCopy[i]
	return aDynMapCopyName[mapcopy]..aInfo[2]..mapcopy..")"
end
function EnterMap(nTongID, nMapCopy)
	if (GetFightState() ~= 0)then
		Msg2Player("Chỉ có thể đi vào từ khu vực phi chiến đầu!")
		return
	end
	local pos = GetMapEnterPos(nMapCopy)
	NewWorld(nMapCopy, pos.x, pos.y)
end
function CreatMap(nTongID, nMapCopy)
	TONG_ApplyCreatMap(nTongID, nMapCopy)
end
function BrowseMap(nTongID)
	local aInfo = {1, "/#EnterMap("..nTongID..","}		
	Say("<#>Hãy chọn bản đồ muốn xem", 8, GenParam(aInfo),GenParam(aInfo),GenParam(aInfo),
		GenParam(aInfo),GenParam(aInfo),GenParam(aInfo),GenParam(aInfo),"Không xem nữa!/#Cancel")
end
function SelectMap(nTongID)
	local aInfo = {1, "/#CreatMap("..nTongID..","}		
	Say("<#>Quí bang muốn xây dựng bang ở đâu?", 8, GenParam(aInfo),GenParam(aInfo),GenParam(aInfo),
		GenParam(aInfo),GenParam(aInfo),GenParam(aInfo),GenParam(aInfo),"Cần suy xét lại/#Cancel")
end
MAP_CREAT_R		= DefFun2
function MAP_CREAT_G_1(nTongID, nMapCopy)
	local nTongMap = TONG_GetTongMap(nTongID) 
	local nTongLevel = TONG_GetBuildLevel(nTongID)
	if (nTongMap > DYNMAP_ID_BASE) then
		Say("<#> Quí bang đã có khu vực riêng!", 0)
		return 0
	elseif (nMapCopy == 0 and nTongLevel < 2) then
		if(nTongMap > 0)then
			Say("<#>Bang hội đã có khu vực chung, khi đẳng cấp kiến thiết đạt đến 2 thì có thể xây dựng khu vực hoạt động riêng!", 0)
			return 0
		else
			local nrand = mod(nTongID, 4) + 1
			local aNum = {
				gb_GetTask("TONG_PUBLIC_MAP", 1),
				gb_GetTask("TONG_PUBLIC_MAP", 2),
				gb_GetTask("TONG_PUBLIC_MAP", 3),
				gb_GetTask("TONG_PUBLIC_MAP", 4),
				}
			Say("<#>Hiện đẳng cấp kiến thiết dưới cấp 2, chỉ có thể dùng khu vực chung, hãy chọn 1 khu vực chung (nên dùng khu vực có ít bang hội):  ", 6,
			"Lựa chọn ngẫu nhiên/#PublicMap("..nTongID..","..nrand..")", 
			"Khu vực chung 1 (đã có "..aNum[1].." bang hội)/#PublicMap("..nTongID..",1)", 
			"Khu vực chung 2 (đã có "..aNum[2].." bang hội)/#PublicMap("..nTongID..",2)",
			"Khu vực chung 3 (đã có "..aNum[3].." bang hội)/#PublicMap("..nTongID..",3)", 
			"Khu vực chung 4 (đã có "..aNum[4].." bang hội)/#PublicMap("..nTongID..",4)",
			"Hủy bỏ /#Cancel"
			)
			return 0
		end
	end
	if (nMapCopy == 0) then
		Say("<#>Bang hội hiện tại có thể sở hữu khu vực riêng, có muốn thành lập không?", 2, "Vào xem thử/#BrowseMap("..nTongID..")", 
			"Tạo bản đồ/#SelectMap("..nTongID..")")
		return 0
	end
	return 1
end
MAP_CREAT_G_2	= DefFun2

function PublicMap(nTongID, nSelect)
	gb_AppendTask("TONG_PUBLIC_MAP", nSelect, 1)
	TONG_ApplySetTongMap(nTongID, aPublicMap[nSelect])
end
function MAP_CREATED_R(nTongID, dwMapID, nMapCopy)
	if (TONG_GetTongMap(nTongID) < DYNMAP_ID_BASE and nMapCopy > 0)then
		local mapname = aDynMapCopyName[nMapCopy]
		if (mapname == nil)then
			mapname = "Không biết nơi nào"
		end
		local szMsg = "Xin chúc mừng, quí bang đã sở hữu khu vực hoạt động riêng, bang chúng có thể chọn <Đi vào bổn bang> để bước vào!"
		Msg2Tong(nTongID, szMsg)
		TONG_ApplyAddHistoryRecord(nTongID, szMsg);
		TONG_ApplyAddEventRecord(nTongID, szMsg);	
		cTongLog:WriteInfTB("MAP", "create", nTongID, {mapid = dwMapID, mapname = mapname})
	end
	return 1
end
MAP_CREATED_G_1 = DefFun2
function MAP_CREATED_G_2(nTongID, nMapID, nMapCopy)
	nMapIdx = SubWorldID2Idx(nMapID)
	if nMapIdx < 0 or nMapCopy <= 0 then
		return 
	end
	SetWorldName(nMapIdx, TONG_GetName(nTongID).." - lãnh địa")
	SetMapType(nMapIdx, 1);
	SetMapParam(nMapIdx, 0, nTongID);
	add_one_citytong_npc(nMapIdx, nMapCopy);
	local nWorkshopID = TWS_GetFirstWorkshop(nTongID)
	local npcid
	while(nWorkshopID ~= 0)do
		local nUseLevel = TWS_GetUseLevel(nTongID, nWorkshopID)
		if (nUseLevel > 0)then
			npcid = add_one_building(nMapIdx, nMapCopy, TWS_GetType(nTongID, nWorkshopID), nUseLevel)
			TWS_SetBuildingNpc(nTongID, nWorkshopID, npcid)
		end	
		nWorkshopID = TWS_GetNextWorkshop(nTongID, nWorkshopID)
	end
	local nCurLevel = TONG_GetBuildLevel(nTongID)
		if (nCurLevel == 4) then
			local nNpcIndex1 = AddNpc(1191, 1, nMapIdx, TB_TOTEMPOLE_POS[1][1] * 32, TB_TOTEMPOLE_POS[1][2] * 32, 1, "Cột biểu tượng bang hội")--ểề
			TONG_ApplySetTaskValue(nTongID, TONGTSK_TOTEMINDEX[1], nNpcIndex1)
			SetNpcScript(nNpcIndex1, "\\script\\tong\\npc\\tong_totempole.lua")
			local nNpcIndex2 = AddNpc(1192, 1, nMapIdx, TB_TOTEMPOLE_POS[2][1] * 32, TB_TOTEMPOLE_POS[2][2] * 32, 1, "Cột biểu tượng bang hội")--ìú
			TONG_ApplySetTaskValue(nTongID, TONGTSK_TOTEMINDEX[2], nNpcIndex2)
			SetNpcScript(nNpcIndex2, "\\script\\tong\\npc\\tong_totempole.lua")
			local nStuntID = TONG_GetTaskValue(nTongID, TONGTSK_STUNT_ID)
			if (nStuntID ~= 0) then
				AddNpcSkillState(nNpcIndex1, TB_STUNTID_INFO[nStuntID].skillid, 1, 1, 18*60*60*24*30)
				AddNpcSkillState(nNpcIndex2, TB_STUNTID_INFO[nStuntID].skillid, 1, 1, 18*60*60*24*30)
			end
		elseif (nCurLevel == 5) then
			local nNpcIndex1 = AddNpc(1191, 1, nMapIdx, TB_TOTEMPOLE_POS[1][1] * 32, TB_TOTEMPOLE_POS[1][2] * 32, 1, "Cột biểu tượng bang hội")--ểề
			TONG_ApplySetTaskValue(nTongID, TONGTSK_TOTEMINDEX[1], nNpcIndex1)
			SetNpcScript(nNpcIndex1, "\\script\\tong\\npc\\tong_totempole.lua")
			local nNpcIndex2 = AddNpc(1192, 1, nMapIdx, TB_TOTEMPOLE_POS[2][1] * 32, TB_TOTEMPOLE_POS[2][2] * 32, 1, "Cột biểu tượng thành th")--ìú
			TONG_ApplySetTaskValue(nTongID, TONGTSK_TOTEMINDEX[2], 0)
			SetNpcScript(nNpcIndex2, "\\script\\tong\\npc\\city_totempole.lua")
			local nStuntID = TONG_GetTaskValue(nTongID, TONGTSK_STUNT_ID)
			local nCitySTID = tong_GetCityStuntID(nTongID)
			if (nStuntID ~= 0 and nCitySTID ~= 0) then
				AddNpcSkillState(nNpcIndex1, TB_STUNTID_INFO[nStuntID].skillid, 1, 1, 18*60*60*24*30)
				AddNpcSkillState(nNpcIndex2, TB_STUNTID_INFO[nCitySTID].skillid, 1, 1, 18*60*60*24*30)
			end
		end
	return 1
end
function RELEASE_G()
	local nTongID = TONG_GetFirstTong()
	while nTongID ~= 0 do
		local nCurValue = TONG_GetTaskTemp(nTongID, TONG_FUNDTEMP)
		TongFundAdd(nTongID,  nCurValue)
		TONG_SetTaskTemp(nTongID, TONG_FUNDTEMP, 0)
		nTongID = TONG_GetNextTong(nTongID)
	end
	return 1
end
function ENTER_TONG_MAP_G(nTongID)
	if (GetLevel() < 10) then
		Msg2Player("Người chơi cấp 10 trở lên mới có thể bước vào lãnh địa bang hội!");
		return 0;
	end
	local dwSelfMapID = SubWorldIdx2ID(SubWorld);
	if (GetFightState() == 1 or (IsCityMap(dwSelfMapID) ~= 1 and IsFreshmanMap(dwSelfMapID) ~= 1 and IsTongMap(dwSelfMapID) ~= 1)) then
		Msg2Player("Chỉ có thể đi vào lãnh địa bang hội từ những khu vực phi chiến đấu!");
		return 0;
	end
	local szTongName = TONG_GetName(nTongID);
	if (szTongName == nil or szTongName == "") then
		Msg2Player("Bang hội này không tồn tại, không thể vào khu vực bang!");
		return 0;
	end
	local _,SelfTong = GetTongName()
	local dwTargetMapID = TONG_GetTongMap(nTongID);
	if (dwTargetMapID <= 0) then
		Msg2Player(szTongName.." Không có khu vực bang hội, không thể đi vào!");
	 	return 0;
	end
	if (dwTargetMapID == dwSelfMapID) then
		Msg2Player("Bạn đang đứng tại khu vực này rồi!");
		return 0;
	end
	local nMapCopy = TONG_GetTongMapTemplate(nTongID)
	local pos = GetMapEnterPos(nMapCopy)
	NewWorld(dwTargetMapID, pos.x, pos.y);	
end
function CONFIGURE_TONG_MAP_G(nTongID)
	if (TONG_GetTongMap(nTongID) < DYNMAP_ID_BASE) then
		Msg2Player("Bang hội có khu vực riêng mới có thể sử dụng chức năng này!")
		return 0		
	end
	local ban = TONG_GetTongMapBan(nTongID)
	local szBan = {[0]="Thiết lập cấm địa/#SetTongMapBan("..nTongID..",1)",
				 [1]="Hủy bỏ cấm địa/#SetTongMapBan("..nTongID..",0)"}
	local szState = {[0]="<color=green>Cho phép<color>",
				[1]="<color=red>Ngăn cấm<color>"}
	if (ban ~= 0)then
		ban = 1
	end	
	local szMsg = "Có thể lựa chọn cho phép hay ngăn cấm thành viên bang hội khác thâm nhập, tình trạng hiện tại là:"
	Say(szMsg..szState[ban], 2, szBan[ban], "Hủy bỏ/#Cancel")
	return 1
end
function SetTongMapBan(nTongID, bOpen)
	TONG_ApplySetTongMapBan(nTongID, bOpen)
	local szExcutor = GetName();
	local szState = {[0]="Cho phép",
				[1]="Ngăn cấm"}	
	local szMsg = szExcutor.." Thay đổi tình trạng khu vực thành: "..szState[bOpen]
	Msg2Player("Thiết lập thành công!")
	TONG_ApplyAddEventRecord(nTongID, szMsg);
end
MAP_BAN_R = DefFun2
MAP_BAN_G_1 = DefFun2
function MAP_BAN_G_2(nTongID, bBan)
	local nMap = TONG_GetTongMap(nTongID)
	if (nMap <= DYNMAP_ID_BASE)then
		return 1
	end
	nMap = SubWorldID2Idx(nMap)
	if(bBan == 1 and nMap >= 0)then
		local nMapCopy = SubWorldIdx2MapCopy(nMap)
		local nPlayer = GetFirstPlayerAtSW(nMap)
		while(nPlayer > 0)do
			PlayerIndex = nPlayer
			local _,b = GetTongName()
			if (b ~= nTongID)then
				SetFightState(0)
				local pos = GetMapEnterPos(nMapCopy)
				SetPos(pos.x, pos.y)
				Msg2Player("Khu vực này đã được thiếp lập cấm địa, không thể bước vào!")
			end
			nPlayer = GetNextPlayerAtSW(nMap)
		end
	end
	return 1
end
function CITY_OCCUPY_R(nOwner, nPreOwner, nCityMap)
	TONG_ApplySetOccupyCityDay(nOwner, TONG_GetDay(nOwner));
	if (nPreOwner == 0)then
		return 1
	end
	TONG_ApplySetOccupyCityDay(nPreOwner, 0);
	if (TONG_GetBuildLevel(nPreOwner) >= 5) then
		TONG_ApplyDegrade(nPreOwner)
		local szMsg="Bang hội bị mất thành, đẳng cấp kiến thiết bang giảm xuống cấp 4"
		Msg2Tong(nPreOwner, szMsg)
		TONG_ApplyAddEventRecord(nPreOwner, szMsg);	
	end
	cTongLog:WriteInfTB("TONG", "occupy_city", nOwner, {preowner = nPreOwner, city = nCityMap});
	return 1
end
function CONFIGURE_TONG_STUNT_G()
	local _, nTongID = GetTongName()
	local nStuntID = TONG_GetTaskValue(nTongID, TONGTSK_STUNT_ID)
	if (nStuntID == 0) then
		Describe("Hãy lựa chọn kỹ năng đặc biệt cho bang: ", 8,
					TB_STUNTID_INFO[1].name.."/StuntConfirm",
					TB_STUNTID_INFO[2].name.."/StuntConfirm",
					TB_STUNTID_INFO[3].name.."/StuntConfirm",
					TB_STUNTID_INFO[4].name.."/StuntConfirm",
					TB_STUNTID_INFO[5].name.."/StuntConfirm",
					TB_STUNTID_INFO[6].name.."/StuntConfirm",
					TB_STUNTID_INFO[7].name.."/StuntConfirm",
					"Chờ đợi thiết lập/Cancel"		)
	else
		local szMsg = "Kỹ năng hiện tại của bang hội là: "..
						"<enter><color=yellow>    "..TB_STUNTID_INFO[nStuntID].name.."<color>"..
						"<enter>Quyền tiếp nhận kỹ năng: "..
						"<enter><color=yellow>    "..TB_STUNT_RIGHT_DS[TB_STUNTID_INFO[nStuntID].right].."<color>"..
						"<enter>Chi phí bảo trì đặc kỹ:"..
						"<enter><color=yellow>    "..(TB_STUNTID_INFO[nStuntID].consume).." vạn tiền chiến bị".."<color>"..
						"<enter>Tác dụng của kỹ năng đặc biệt:"..
						"<enter><color=yellow>    "..TB_STUNTID_INFO[nStuntID].describe.."<color>"
		szMsg = szMsg ..getStuntHelp(nStuntID, TB_STUNTID_INFO[nStuntID].right, TB_STUNTID_INFO[nStuntID].cycle, TB_STUNTID_INFO[nStuntID].maxmem)
		Describe(szMsg, 3, "Thay đổi kỹ năng/#CHANGE_STUNT_G_1("..nTongID..")", "Bảo trì kỹ năng mở (tạm ngưng)/#PAUSED_STUNT_G_1("..nTongID..")", "Rời khỏi/OnCancel")
	end
end
function PAUSED_STUNT_G_1(nTongID)
	local nPause = TONG_GetTaskValue(nTongID, TONGTSK_STUNT_PAUSE)
	local nswitch = 0
	local szMsg = ""
	if (nPause < 0 and nPause >= 4) then
		nPause = 0
		TONG_ApplySetTaskValue(nTongID, TONGTSK_STUNT_PAUSE, nPause)
	end
	szMsg = "Trạng thái kỹ năng hiện tại của bang là:  "..TB_STUNT_PAUSESTATE[nPause][1].."<enter>Được đưa vào bảo trì hàng tuần: "..TB_STUNT_PAUSESTATE[nPause][2]
	nswitch = TB_STUNT_PAUSESTATE[nPause][3]
	Describe(szMsg.."<enter>Ngươi đồng ý chứ?", 2, "Mở(đóng)/#Paused_Stunt_Sure("..nTongID..","..nswitch..")", "Hủy bỏ/Cancel")
	return 1
end
function Paused_Stunt_Sure(nTongID, nSwitch)
	TONG_ApplySetTaskValue(nTongID, TONGTSK_STUNT_PAUSE, nSwitch)
	if (nSwitch == 1 or nSwitch == 3) then
		Msg2Player("Trạng thái kỹ năng của bang tuần sau sẽ đổi thành:  "..TB_STUNT_PAUSESTATE[nSwitch][2])
	else
		Msg2Player("Trạng thái kỹ năng của bang tuần sau sẽ đổi thành:  "..TB_STUNT_PAUSESTATE[nSwitch][2])
	end
end
function StuntConfirm(nSel)
	local nStuntID = nSel + 1
	local szMsg = "Kỹ năng được chọn hiện tại là:"..
					"<enter><color=yellow>    "..TB_STUNTID_INFO[nStuntID].name.."<color>"..
					"<enter>Quyền tiếp nhận kỹ năng: "..
					"<enter><color=yellow>    "..TB_STUNT_RIGHT_DS[TB_STUNTID_INFO[nStuntID].right].."<color>"..
					"<enter>Chi phí bảo trì đặc kỹ:"..
					"<enter><color=yellow>    "..(TB_STUNTID_INFO[nStuntID].consume).." vạn tiền chiến  bị<color>"..
					"<enter>Tác dụng của kỹ năng đặc biệt:"..
					"<enter><color=yellow>    "..TB_STUNTID_INFO[nStuntID].describe.."<color>"
	szMsg = szMsg ..getStuntHelp(nStuntID, TB_STUNTID_INFO[nStuntID].right, TB_STUNTID_INFO[nStuntID].cycle, TB_STUNTID_INFO[nStuntID].maxmem)
	Describe(szMsg, 3, "Đồng ý chọn/#StuntSureConfirm("..nStuntID..")", "Trở về/CONFIGURE_TONG_STUNT_G", "Rời khỏi/OnCancel")
end
function getStuntHelp(nStuntID, nRight, nCycle, nMaxMem)
	local szMsg = ""
	if (nRight == 1) then
		szMsg = "<enter>Kỹ năng hiện tại sẽ kéo dài trong một tuần, trong khoảng thời gian này chỉ có thể nhận "..nMaxMem.." lần."
	else
		szMsg = "<enter>Kỹ năng hiện tại sẽ kéo dài trong một tuần, trong khoảng thời gian này chỉ có thể nhận 1 lần kỹ năng, chỉ cho phép "..nMaxMem.." người nhận."
	end
	return szMsg
end
function CHANGE_STUNT_G_1(nTongID)
	local nStuntID = TONG_GetTaskValue(nTongID, TONGTSK_STUNT_ID)
	local nSwith = TONG_GetTaskValue(nTongID, TONGTSK_STUNT_SWICTH)
	if (nStuntID ~= 0) then	
		local szMsg = "Kỹ năng hiện tại của bang hội là: "..TB_STUNTID_INFO[nStuntID].name
		if (nSwith ~= 0 and nSwith ~= nStuntID) then
			szMsg = szMsg .."<enter>Kỹ năng muốn thay đổi là: "..TB_STUNTID_INFO[nSwith].name
		else
			szMsg = szMsg .."<enter>Kỹ năng muốn thay đổi là : [không có]"
		end
		szMsg = szMsg ..getStuntHelp(nStuntID, TB_STUNTID_INFO[nStuntID].right, TB_STUNTID_INFO[nStuntID].cycle, TB_STUNTID_INFO[nStuntID].maxmem)
		szMsg = szMsg.."<enter>Muối thay đổi sang kỹ năng nào?"
		
		Describe(szMsg, 8,
					TB_STUNTID_INFO[1].name.."/ChangeStuntConfirm",
					TB_STUNTID_INFO[2].name.."/ChangeStuntConfirm",
					TB_STUNTID_INFO[3].name.."/ChangeStuntConfirm",
					TB_STUNTID_INFO[4].name.."/ChangeStuntConfirm",
					TB_STUNTID_INFO[5].name.."/ChangeStuntConfirm",
					TB_STUNTID_INFO[6].name.."/ChangeStuntConfirm",
					TB_STUNTID_INFO[7].name.."/ChangeStuntConfirm",
					"Chờ đợi thiết lập/Cancel"		)
	end
	return 1
end
function ChangeStuntConfirm(nSel)
	local _, nTongID = GetTongName()
	local nStuntID = nSel + 1
	local szMsg = "Kỹ năng được chọn hiện tại là:"..
					"<enter><color=yellow>    "..TB_STUNTID_INFO[nStuntID].name.."<color>"..
					"<enter>Quyền tiếp nhận kỹ năng: "..
					"<enter><color=yellow>    "..TB_STUNT_RIGHT_DS[TB_STUNTID_INFO[nStuntID].right].."<color>"..
					"<enter>Chi phí bảo trì đặc kỹ:"..
					"<enter><color=yellow>    "..(TB_STUNTID_INFO[nStuntID].consume).." vạn tiền chiến  bị<color>"..
					"<enter>Tác dụng của kỹ năng đặc biệt:"..
					"<enter><color=yellow>    "..TB_STUNTID_INFO[nStuntID].describe.."<color>";
	szMsg = szMsg ..getStuntHelp(nStuntID, TB_STUNTID_INFO[nStuntID].right, TB_STUNTID_INFO[nStuntID].cycle, TB_STUNTID_INFO[nStuntID].maxmem)
	Describe(szMsg, 3, "Đồng ý chọn/#StuntSureConfirm("..nStuntID..")", "Trở về/#CHANGE_STUNT_G_1("..nTongID..")", "Rời khỏi/OnCancel")
end
function StuntSureConfirm(nStuntID)
	local _, nTongID = GetTongName()
	TONG_ApplySetStunt(nTongID, nStuntID)
end
function STUNT_SET_R(nTongID, nStuntID)
	local szExecutorName = TONGM_GetName(nTongID, ExecutorId)
	if (TONG_GetBuildLevel(nTongID) < 4) then
		Msg2PlayerByName(szExecutorName, "Bang hội cấp dưới cấp 4 không thể sử dụng kỹ năng đặc biệt!");
		return 0
	end
	local nOldStuntID = TONG_GetTaskValue(nTongID, TONGTSK_STUNT_ID)
	if (nOldStuntID == 0) then
		local nday = TONG_GetDay(nTongID);
		TONG_ApplySetTaskValue(nTongID, TONGTSK_STUNT_ID, nStuntID)
		TONG_ApplySetTaskValue(nTongID, TONGTSK_STUNT_MAINPERIOD, TONG_GetWeek(nTongID))
		TONG_ApplySetTaskValue(nTongID, TONGTSK_STUNT_MEMLIMIT, TB_STUNTID_INFO[nStuntID].maxmem)
		TONG_ApplySetTaskValue(nTongID, TONGTSK_STUNT_ENABLED, 1)
		TONG_ApplySetTaskValue(nTongID, TONGTSK_STUNT_PAUSE, 3)
		Msg2Tong(nTongID, "Kỹ năng đặc biệt được mở, kỹ năng là "..TB_STUNTID_INFO[nStuntID].name)
		TONG_ApplyAddEventRecord(nTongID, "Kỹ năng đặc biệt được mở, kỹ năng là "..TB_STUNTID_INFO[nStuntID].name)
	else
		TONG_ApplySetTaskValue(nTongID, TONGTSK_STUNT_SWICTH, nStuntID)
		Msg2PlayerByName(szExecutorName, "Sau một tuần thì kỹ năng sẽ đổi thành "..TB_STUNTID_INFO[nStuntID].name..".")
		return 0
	end
	cTongLog:WriteInfTB("TONG", "setstunt", nTongID, {stuntid = nStuntID});
	return 1
end
STUNT_SET_G_1	= DefFun2
function STUNT_SET_G_2(nTongID, nStuntID)
	if (nStuntID ~= 0) then
		for i = 1, getn(TONGTSK_TOTEMINDEX) do
			local nNpcIndex = TONG_GetTaskValue(nTongID, TONGTSK_TOTEMINDEX[i])
			if (nNpcIndex > 0) then
				for j=1, getn(TB_STUNTID_INFO) do
					RemoveNpcSkillState(nNpcIndex, TB_STUNTID_INFO[j].skillid)
				end
				AddNpcSkillState(nNpcIndex, TB_STUNTID_INFO[nStuntID].skillid, 1, 1, 18*60*60*24*30)
			end
		end
	end
end
else
MONEYFUND_ADD_C_1 = DefFun2
MONEYFUND_ADD_C_2 = DefFun2
MONEYFUND2BUILDFUND_C_1 = DefFun2
MONEYFUND2BUILDFUND_C_2 = DefFun2
MAP_CREATED_C_1 = DefFun2
MAP_CREATED_C_2 = DefFun2
MAP_CREAE_C_1	= DefFun2
MAP_CREAT_C_2	= DefFun2
MAP_SET_C_1	= DefFun2
MAP_SET_C_1	= DefFun2
CONTRIBUTION2STOREOFFER_C_1 = DefFun3
CONTRIBUTION2STOREOFFER_C_2 = DefFun3
BUILDFUND2WARFUND_C_1 = DefFun2
BUILDFUND2WARFUND_C_2 = DefFun2
MONEY2BUILDFUND_C_1 = DefFun2
MONEY2BUILDFUND_C_2 = DefFun2
STOREOFFER2CONTRIBUTION1_C_1 = DefFun3
STOREOFFER2CONTRIBUTION1_C_2 = DefFun3
STOREOFFER2CONTRIBUTION2_C_1 = DefFun3
STOREOFFER2CONTRIBUTION2_C_2 = DefFun3
MEMBER_KICK_C_1 = DefFun3
MEMBER_KICK_C_2 = DefFun3
MEMBER_RETIRE_C_1 = DefFun3
MEMBER_RETIRE_C_2 = DefFun3
MEMBER_ONLINE_C_1 = DefFun3
MEMBER_ONLINE_C_2 = DefFun3
MEMBER_ADD_C_1 = DefFun3
MEMBER_ADD_C_2 = DefFun3
MEMBER_SETFIGURE_C_1 = DefFun3
MEMBER_SETFIGURE_C_2 = DefFun3
STUNT_SET_C_1	= DefFun2
STUNT_SET_C_2	= DefFun2
aPrompt= {"Có muốn xây dựng tác phường này không?",
"Có muốn hủy bỏ tác phường này không?",
"Có muốn kích hoạt tác phường này không?",
"Có muốn đóng cửa tác phường này không?",
"Có đồng ý nâng cấp tác phường này không?",
"Có đồng ý điều chỉnh đẳng cấp sử dụng tác phường không?",
}
function GET_WORKSHOP_PROMPT(nTongID, nWorkshopID, nOpt)
	if (nOpt == 3)then
		return "Sau khi đóng cửa, muốn kích hoạt lại cần "..
		wsGetOpenCost(nTongID, TWS_GetType(nTongID, nWorkshopID), 
			TWS_GetUseLevel(nTongID, nWorkshopID)).." vạn tiền kiến thiết, có đồng ý đóng cửa không?"
	end
	return aPrompt[nOpt+1]
end
end
function GET_WEEKBUILD_THRESHOLD(nTongID)
	return tongGetWeekBuildUpper(nTongID, TONG_GetBuildLevel(nTongID))
end
function GET_WEEKLYOFFER_THRESHOLD()
	return MAX_WEEK_CONTRIBUTION
end
function GET_WORKSHOP_COUNT_THRESHOLD(nTongID)
	return tongGetMaxWorkshopNum(nTongID, TONG_GetBuildLevel(nTongID))
end	
function GET_WORKSHOP_LEVEL_THRESHOLD(nTongID)
	return tongGetWorkshopUpperLevel(nTongID, TONG_GetBuildLevel(nTongID))
end
function GET_WORKSHOP_DATA(nTongID, nWorkshopID, nFlag)
	if (nFlag == 0)then
		return wsGetOpenCost(nTongID, TWS_GetType(nTongID, nWorkshopID), TWS_GetUseLevel(nTongID, nWorkshopID))
	end
	return 0
end
function Cancel()
end
