---------------Youtube PGaming---------------
Include("\\script\\activitysys\\config\\2010\\config.lua")
Include("\\script\\activitysys\\config\\2010\\head.lua")
Include("\\script\\missions\\basemission\\lib.lua")

tbPoolCount = {
	--[100] = {nCount = 0, szName = "诛仙O?", nTotal = 0, },

}
tbBossPos =
{
	--[100] = {{1758,3011}, {1675,3053}},

}

--`ớẳểằợả¯NPC
function pActivity:AddInitNpc()
	local tbFarmerPos = {
		{100,1643,3145,},
		{153,1639,3187,},
		{174,1622,3202,},
	}
	local tbFarmer = {
		szName = "Hằng Nga", 
		szTitle = "<npc>´º`´àẵÁậÊơẻ?ẽởễÚ´ồÍõễÙệệéâẽấằă",
		nLevel = 95,
		nNpcId = 1594,
		nIsboss = 0,
		szScriptPath = "\\script\\vng_event\\eventpgaming\\thang10\\npc_sukien.lua",
	}
	for _, tbTmpPos in tbFarmerPos do
		local nMapId, nPosX, nPosY = unpack(tbTmpPos)
		%basemission_CallNpc(tbFarmer, nMapId, nPosX*32, nPosY*32)	
	end
end
function pActivity:OnGetMuTong()
	--PlayerFunLib:GetItem({tbProp={6,1,2736,1,0,0},nBindState = -2,nExpiredTime=20500405,},1,"2011ệ²ÊữẵÚÊơàAàẵÄắÍ°")
	WriteLog(format("%s\tAccount:%s[Name:%s]àAàẵ1áửậđÍ°.",
				GetLocalDate("%Y-%m-%d %H:%M:%S"),
				GetAccount(),
				GetName())
			);
end

--上交催Ⅲ水的木桶
function pActivity:OnGiveMuTong()
	
	local nCount = 1 
	if not nCount or 0==nCount then
		print("ÄAàÄậđÍ°ÊuÁ¿²ằảÔ")
		return
	end
	--print("OnGiveMuTong")
	--print(nCount)
	
	if not PlayerFunLib:CheckItemInBag({tbProp={6,1,2737,1,0,0},},1,"áẽ¿ìáứẻ?´òậđẩƠ") then
		return
	end
	
	PlayerFunLib:ConsumeEquiproomItem({tbProp={6, 1, 2737, 1, 0, 0},},1)
	self:AddTaskDaily(%nTskIdx_DaylyGiveWater,nCount)
	self:GiveAward("mutong", nCount, "交装Ⅲ水的桶磷取奖品")
	
	local nTsk = self:GetTask(%nTskIdx_DaylyGiveWater)
	local nDaylyCount = nTsk - floor(nTsk/256) * 256
	WriteLog(format("%s\tAccount:%s[Name:%s] ẵằ[%d] áửì°ÂúậđàÄÍ°Êơẵủ`ìằạ?êÔửẳể[%d] áử.",
				GetLocalDate("%Y-%m-%d %H:%M:%S"),
				GetAccount(),
				GetName(),
				nCount,
				nDaylyCount)
			);
	
	--ÊuắUÍ³ẳặ
	--if self:CheckTaskDaily(%nTskIdx_DaylyGiveWater,1,"","==") == 1 then
		--AddStatData("zhishujie_canyurenshu")
	--end
	--AddStatData("zhishujie_dashuicishu")
	
	--print(self:GetTask(%nTskIdx_DaylyGiveWater))
end

--ẫẽẵằÁú?ỷÊƠậđ
function pActivity:OnGiveLongYinShengShui(nCount)
	
	if not nCount or 0==nCount then
		print("´ứàÄÁú?ỷÊƠậđÊuÁ¿²ằảÔ")
		return
	end

	--print("OnGiveLongYinShengShui")
	--print(nCount)
	
	self:GiveAward("longyinshengshui", nCount, "ẵằÁú?ỷÊƠậđàAàẵẵ±ặã")

	if self:CheckTask(%nTskIdx_GiveLongYinShengShuiExp,%nMaxExpFromLongYinShengShui,"","<") then	
		local nAddExpBaseCount = %nPerExpFromLongYinShengShui * nCount
		local nExpCur = self:GetTask(%nTskIdx_GiveLongYinShengShuiExp)
		local nMaxExpAdd = %nMaxExpFromLongYinShengShui - nExpCur
		--ẩỗạỷÔửẳểàÄắưẹé³ơạuẽ~ệặÊơẵỉảẽ´ƯÀU
		if nAddExpBaseCount > nMaxExpAdd then
			nAddExpBaseCount = nMaxExpAdd
		end
		
		local nExp = nAddExpBaseCount * %nExpBaseFromLongYinShengShui
		self:AddTask(%nTskIdx_GiveLongYinShengShuiExp, nAddExpBaseCount)
		PlayerFunLib:AddExp(nExp, 1, "ẵằÁú?ỷÊƠậđàAàẵẵ±ặã")
	end
	if self:CheckTask(%nTskIdx_GiveLongYinShengShuiExp,%nMaxExpFromLongYinShengShui,"",">=") then
		local szMsg = format("ÄãẵằÁú?ỷÊƠậđàAàẵàÄắưẹé?ẹ´ùẫẽẽ~")
		Msg2Player(szMsg)
	end
	
	--ÊuắUÍ³ẳặ
	--AddStatData("zhishujie_longyinshengshuicishu")
	
	self:AddTask(%nTskIdx_LastRecordDay, nCount)
	local nTotalCount = self:GetTask(%nTskIdx_LastRecordDay)
	WriteLog(format("%s\tAccount:%s[Name:%s] ẵằ[%d]Áú?ỷÊƠậđÊơẵủ`ì?ằạ²ÔửẳểÁậ[%d]áử.",
			GetLocalDate("%Y-%m-%d %H:%M:%S"),
			GetAccount(),
			GetName(),
			nCount,
			nTotalCount)
		);
	
	--print(self:GetTask(%nTskIdx_LastRecordDay))
	--print(self:GetTask(%nTskIdx_GiveLongYinShengShuiExp))
	
	--Í³ẳặáữàỉÍẳÁú?ỷÊƠậđÊuÁ¿ÊơÅéảẽÊầãủé`?êậÂboss
	self:_AddLongYinShengShuiStat(nCount)
end


--ÅéảẽÄắÍ°àÄì´`ơ
function pActivity:CheckMuTong()
	local nCount1 = CalcItemCount(-1, 6, 1, 2736, -1)
	if nCount1 >= 1 then
		Msg2Player("Äã?ẹắưểéÄắÍ°ÁậÊơ²ằÄĩÔÙÁìẩĂÁậ")
		return 
	end
	local nCount2 = CalcItemCount(-1, 6, 1, 2737, -1)
	if nCount2 >= 1 then
		Msg2Player("Äã?ẹắưểéì°ÂúậđàÄÍ°ÁậÊơÍê³ẫẩẻẻủºaÔÙÀ´Áìẵ±°ẫ")
		return 
	end
	return 1
end

--判断活动１间
function pActivity:CheckActivityTime()
	local nDate = tonumber(GetLocalDate("%Y%m%d"))
	if nDate < self.nStartDate/10000 then
		Msg2Player("ệ²ÊữẵÚằợả¯ằạAằểé¿êÊẳ")
		return
	elseif nDate >= self.nEndDate/10000 then
		Msg2Player("ệ²ÊữẵÚằợả¯?ẹắưẵáÊứÁậ")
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
	
	--local szMsg = format("%s\t Í³ẳặÁú?ỷÊƠậđ:map%d(%s)=%d"
	--	,GetLocalDate("%Y-%m-%d %H:%M:%S")
	--	,nMapId,%tbPoolCount[nMapId].szName, %tbPoolCount[nMapId].nTotal)
	--print(szMsg)
	
	if %tbPoolCount[nMapId].nCount >= %nCall_MuKe_LongYinShengShui_Count then
		self:_CallMuKeBoss(nMapId)
		%tbPoolCount[nMapId].nCount = %tbPoolCount[nMapId].nCount - %nCall_MuKe_LongYinShengShui_Count
	end
end

function pActivity:_CallMuKeBoss(nMapId)
	--local szInfo = format("木客出现ぺ %s 村庄, 孔去催败他", %tbPoolCount[nMapId].szName)
	--local nPosId = random(1,2)
	--local tbNpc = {
	--	szName = "木客", 
	--	nLevel = 95,
	--	nMapId = nMapId,
	--	nPosX = %tbBossPos[nMapId][nPosId][1]*32,
	--	nPosY = %tbBossPos[nMapId][nPosId][2]*32,
	--	nNpcId = 1670,
	--	nIsboss = 1,
	--	szDeathScript = "\\script\\activitysys\\config\\28\\boss_muke_death.lua",
	--	pCallBack = %AddOnTime,
	--}
	%basemission_CallNpc(tbNpc)
	AddGlobalNews(szInfo)
	AddGlobalNews(szInfo)
	
	local szMsg = format("%s\tmap%d(%s)ÍâAổ(%d,%d) ³ửẽệboss [Äắ¿Í], ´ậầứểò?ẹắưẵằÁậ[%d]Áú?ỷÊƠậđ"
		, GetLocalDate("%Y-%m-%d %H:%M:%S")
		, nMapId, %tbPoolCount[nMapId].szName, tbNpc.nPosX, tbNpc.nPosY
		, %tbPoolCount[nMapId].nTotal)
	WriteLog(szMsg)
end

