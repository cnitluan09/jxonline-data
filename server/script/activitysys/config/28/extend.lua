Include("\\script\\activitysys\\config\\28\\config.lua")
Include("\\script\\activitysys\\config\\28\\head.lua")
Include("\\script\\activitysys\\config\\28\\boss_muke.lua")

Include("\\script\\missions\\basemission\\lib.lua")

tbPoolCount = {
	[100] = {nCount = 0, szName = "Chu Tiên trấn", nTotal = 0, },
	[153] = {nCount = 0, szName = "Thạch Cổ trấn", nTotal = 0, },
	[174] = {nCount = 0, szName = "Long Tuyền thôn", nTotal = 0, },
}
tbBossPos =
{
	[100] = {{1758,3011}, {1675,3053}},
	[153] = {{1723,2993}, {1722,3303}},
	[174] = {{1788,3039}, {1698,3192}},
}

--添加活动NPC
function pActivity:AddInitNpc()
	local tbFarmerPos = {
		{100,1643,3145,},
		{153,1639,3187,},
		{174,1622,3202,},
	}
	local tbFarmer = {
		szName = "Lão Nông Cần Cù", 
		szTitle = "<npc>Mùa xuân đã đến, ta muốn trồng thêm một ít hoa màu ở ngoài thôn chúng ta",
		nLevel = 95,
		nNpcId = 246,
		nIsboss = 0,
		szScriptPath = "\\script\\activitysys\\npcdailog.lua",
	}
	for _, tbTmpPos in tbFarmerPos do
		local nMapId, nPosX, nPosY = unpack(tbTmpPos)
		%basemission_CallNpc(tbFarmer, nMapId, nPosX*32, nPosY*32)	
	end
	
	local tbEZeiPos = 	{
		[100] = {
			{1677,3028},{1670,3048},{1648,3041},{1639,3021},
		},
		[153] = {
			{1744,2949},{1734,2974},{1715,2979},{1685,2966},{1700,2936},
		},
		[174] = {
			{1788,3040},{1788,3035},
		},
	}
	local tbEZeiNpc = {
		szName = "ác Tặc",
		nLevel = 95,
		nNpcId = 1606,
		nIsboss = 0,
		bNoRevive = 0,
	}
	for nTmpMapId, tbPosList in tbEZeiPos do
		for _, tbSinglePos in tbPosList do
			%basemission_CallNpc(tbEZeiNpc, nTmpMapId, tbSinglePos[1]*32, tbSinglePos[2]*32)	
		end
	end
	
	local tbFaMuZhePos = 	{
		[100] = {
			{1679,3024},{1673,3044},{1649,3039},{1638,3015},
		},
		[153] = {
			{1745,2945},{1737,2974},{1712,2979},{1691,2968},{1697,2936},
		},
		[174] = {
			{1788,3042},
		},
	}
	local tbFaMuZheNpc = {
		szName = "Đại Mục Giả",
		nLevel = 95,
		nNpcId = 1602,
		nIsboss = 0,
		bNoRevive = 0,
	}
	for nTmpMapId, tbPosList in tbFaMuZhePos do
		for _, tbSinglePos in tbPosList do
			%basemission_CallNpc(tbFaMuZheNpc, nTmpMapId, tbSinglePos[1]*32, tbSinglePos[2]*32)	
		end
	end
end

--上交打满水的木桶
function pActivity:OnGetMuTong()
	PlayerFunLib:GetItem({tbProp={6,1,2736,1,0,0},nBindState = -2,nExpiredTime=20110405,},1,"Tiết Trồng Cây 2011, nhận được Thùng Gỗ")
	WriteLog(format("%s\tAccount:%s[Name:%s] nhận 1 Thùng Nước.",
				GetLocalDate("%Y-%m-%d %H:%M:%S"),
				GetAccount(),
				GetName())
			);
end

--上交打满水的木桶
function pActivity:OnGiveMuTong()
	
	local nCount = 1 
	if not nCount or 0==nCount then
		print("Đưa số Thùng Nước không đúng")
		return
	end
	--print("OnGiveMuTong")
	--print(nCount)
	
	if not PlayerFunLib:CheckItemInBag({tbProp={6,1,2737,1,0,0},},1,"Nhanh chân đi lấy đầy nước cho ta") then
		return
	end
	
	PlayerFunLib:ConsumeEquiproomItem({tbProp={6, 1, 2737, 1, 0, 0},},1)
	self:AddTaskDaily(%nTskIdx_DaylyGiveWater,nCount)
	self:GiveAward("mutong", nCount, "Giao Thùng Nước Đầy nhận phần thưởng")
	
	local nTsk = self:GetTask(%nTskIdx_DaylyGiveWater)
	local nDaylyCount = nTsk - floor(nTsk/256) * 256
	WriteLog(format("%s\tAccount:%s[Name:%s] giao[%d] cái Thùng Nước Đầy , hôm nay đã cộng thêm [%d] cái.",
				GetLocalDate("%Y-%m-%d %H:%M:%S"),
				GetAccount(),
				GetName(),
				nCount,
				nDaylyCount)
			);
	
	--数据统计
	--if self:CheckTaskDaily(%nTskIdx_DaylyGiveWater,1,"","==") == 1 then
		--AddStatData("zhishujie_canyurenshu")
	--end
	--AddStatData("zhishujie_dashuicishu")
	
	--print(self:GetTask(%nTskIdx_DaylyGiveWater))
end

--上交龙饮圣水
function pActivity:OnGiveLongYinShengShui(nCount)
	
	if not nCount or 0==nCount then
		print("Đưa số Long Âm Thánh Thủy không đúng")
		return
	end

	--print("OnGiveLongYinShengShui")
	--print(nCount)
	
	self:GiveAward("longyinshengshui", nCount, "Giao Long Âm Thánh Thủy nhận được phần thưởng")

	if self:CheckTask(%nTskIdx_GiveLongYinShengShuiExp,%nMaxExpFromLongYinShengShui,"","<") then	
		local nAddExpBaseCount = %nPerExpFromLongYinShengShui * nCount
		local nExpCur = self:GetTask(%nTskIdx_GiveLongYinShengShuiExp)
		local nMaxExpAdd = %nMaxExpFromLongYinShengShui - nExpCur
		--如果增加的经验超过限制，截断处理
		if nAddExpBaseCount > nMaxExpAdd then
			nAddExpBaseCount = nMaxExpAdd
		end
		
		local nExp = nAddExpBaseCount * %nExpBaseFromLongYinShengShui
		self:AddTask(%nTskIdx_GiveLongYinShengShuiExp, nAddExpBaseCount)
		PlayerFunLib:AddExp(nExp, 1, "Giao Long Âm Thánh Thủy nhận được phần thưởng")
	end
	if self:CheckTask(%nTskIdx_GiveLongYinShengShuiExp,%nMaxExpFromLongYinShengShui,"",">=") then
		local szMsg = format("Ngươi giao Long Âm Thánh Thủy nhận được kinh nghiệm đã đến giới hạn")
		Msg2Player(szMsg)
	end
	
	--数据统计
	--AddStatData("zhishujie_longyinshengshuicishu")
	
	self:AddTask(%nTskIdx_LastRecordDay, nCount)
	local nTotalCount = self:GetTask(%nTskIdx_LastRecordDay)
	WriteLog(format("%s\tAccount:%s[Name:%s] giao[%d] cái Long Âm Thánh Thủy , hôm nay đã cộng thêm [%d] cái.",
			GetLocalDate("%Y-%m-%d %H:%M:%S"),
			GetAccount(),
			GetName(),
			nCount,
			nTotalCount)
		);
	
	--print(self:GetTask(%nTskIdx_LastRecordDay))
	--print(self:GetTask(%nTskIdx_GiveLongYinShengShuiExp))
	
	--统计各地图龙饮圣水数量，判断是否需要刷boss
	self:_AddLongYinShengShuiStat(nCount)
end


--判断木桶的状态
function pActivity:CheckMuTong()
	local nCount1 = CalcItemCount(-1, 6, 1, 2736, -1)
	if nCount1 >= 1 then
		Msg2Player("Ngươi đã có Thùng Gỗ rồi, không được nhận nữa")
		return 
	end
	local nCount2 = CalcItemCount(-1, 6, 1, 2737, -1)
	if nCount2 >= 1 then
		Msg2Player("Ngươi đã có Thùng Nước Đầy rồi , xin hãy hoàn thành nhiệm vụ rồi hãy đến nhận thưởng nhé")
		return 
	end
	return 1
end

--判断活动时间
function pActivity:CheckActivityTime()
	local nDate = tonumber(GetLocalDate("%Y%m%d"))
	if nDate < self.nStartDate/10000 then
		Msg2Player("Hoạt động Tiết Trồng Cây vẫn chưa bắt đầu")
		return
	elseif nDate >= self.nEndDate/10000 then
		Msg2Player("Hoạt động Tiết Trồng Cây đã kết thúc")
		return
	end
	return 1
end


function pActivity:_AddLongYinShengShuiStat(nCount)
	local nMapId, nX, nY = GetWorldPos()
	if nCount ~= nil then
		%tbPoolCount[nMapId].nCount = %tbPoolCount[nMapId].nCount + nCount
		%tbPoolCount[nMapId].nTotal = %tbPoolCount[nMapId].nTotal + nCount
	end
	
	--local szMsg = format("%s\t thống kê Long Âm Thánh Thủy:map%d(%s)=%d"
	--	,GetLocalDate("%Y-%m-%d %H:%M:%S")
	--	,nMapId,%tbPoolCount[nMapId].szName, %tbPoolCount[nMapId].nTotal)
	--print(szMsg)
	
	if %tbPoolCount[nMapId].nCount >= %nCall_MuKe_LongYinShengShui_Count then
		self:_CallMuKeBoss(nMapId)
		%tbPoolCount[nMapId].nCount = %tbPoolCount[nMapId].nCount - %nCall_MuKe_LongYinShengShui_Count
	end
end

function pActivity:_CallMuKeBoss(nMapId)
	local szInfo = format("Mộc Khách xuất hiện tại %s thông trang, hãy nhanh chân đi đánh bại hắn", %tbPoolCount[nMapId].szName)
	local nPosId = random(1,2)
	local tbNpc = {
		szName = "Mộc Khách", 
		nLevel = 95,
		nMapId = nMapId,
		nPosX = %tbBossPos[nMapId][nPosId][1]*32,
		nPosY = %tbBossPos[nMapId][nPosId][2]*32,
		nNpcId = 1670,
		nIsboss = 1,
		szDeathScript = "\\script\\activitysys\\config\\28\\boss_muke_death.lua",
		pCallBack = %AddOnTime,
	}
	%basemission_CallNpc(tbNpc)
	AddGlobalNews(szInfo)
	AddGlobalNews(szInfo)
	
	local szMsg = format("%s\tmap%d(%s) bên ngoài (%d,%d) xuất hiện boss [ Mộc Khách ], khu vực này đã giao Long Âm Thánh Thủy tổng số lượng là [%d]"
		, GetLocalDate("%Y-%m-%d %H:%M:%S")
		, nMapId, %tbPoolCount[nMapId].szName, tbNpc.nPosX, tbNpc.nPosY
		, %tbPoolCount[nMapId].nTotal)
	WriteLog(szMsg)
end

--activity.lua提供的按日操作函数只支持不超过256的变量，这里重载下，用两个变量表示
--function pActivity:_CheckDaylyTaskData(nDateIdx,nTskIdx, nValue, szFailMsg, szOption)
--	nValue = lib:NumberParamTrans(nValue)
--	local nTaskDate =  self.TaskGroup:GetTask(nDateIdx)
--	local nCurDate = tonumber(GetLocalDate("%y%m%d"))
--	if nTaskDate ~= nCurDate then
--		self.TaskGroup:SetTask(nDateIdx, nCurDate)
--		self.TaskGroup:SetTask(nTskIdx, 0)
--	end
--	return self:CheckTask(nTskIdx, nValue, szFailMsg, szOption)
--end
--function pActivity:_AddDaylyTaskData(nDateIdx,nTskIdx, nValue)
--	nValue = lib:NumberParamTrans(nValue)
--	local nTaskDate =  self.TaskGroup:GetTask(nDateIdx)
--	local nCurDate = tonumber(GetLocalDate("%y%m%d"))
--	if nTaskDate ~= nCurDate then
--		self.TaskGroup:SetTask(nDateIdx, nCurDate)
--		self.TaskGroup:SetTask(nTskIdx, 0)
--	end
--	return self:AddTask(nTskIdx, nValue)
--end
