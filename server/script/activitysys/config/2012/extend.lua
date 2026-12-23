---------------Youtube PGaming---------------
Include("\\script\\activitysys\\config\\2012\\head.lua")
Include("\\script\\activitysys\\config\\2012\\variables.lua")
Include("\\script\\activitysys\\config\\2012\\data.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
Include("\\script\\lib\\objbuffer_head.lua")
Include("\\script\\lib\\log.lua")
IncludeLib("TITLE")

local szRemoteScript = "\\script\\event\\2012april_zhushuai\\event.lua"
pActivity.tbStartDay = {2012,3,29,10,0} -- ?ễ2012/3/1 10Êº00 ẻêệĩậÄàÄặdấẳấ±ẳọ
pActivity.nTempTime = 7 * 24 * 60 * 60		-- A¿ệĩÅÅAỷ?ằ´ẻ

function pActivity:InitAddNpc()
	tbNpc = %tbActivityNpc
	tbPos = %tbActivityNpcPos
	for i=1, getn(tbNpc) do
		local tbNpcPos = tbPos[i]
		for j=1,getn(tbPos[i]) do
			local nMapId, nPosX, nPosY = unpack(tbNpcPos[j])
			basemission_CallNpc(tbNpc[i], nMapId, nPosX * 32, nPosY * 32)	
		end
	end
	
	self:InitHandInCompose()
	self:InitUpdateCompose()
	self:AddAmbienceNpc()
end

--=====================================================================================
function pActivity:AddAmbienceNpc()
	Include("\\script\\activitysys\\config\\2012\\ambience_npc.lua")
	DynamicExecute("\\script\\activitysys\\ambience.lua", "tbAmbience:CreateNpc",tbAmbienceNpc)
end
--=====================================================================================

function pActivity:GetCurrentDateTime()
	local nCurrDate = tonumber(GetLocalDate("%Y%m%d"))
	local nCurrTime = tonumber(GetLocalDate("%H%M"))
	return nCurrDate, nCurrTime
end

-- áỹéÂìợẵỹ?ằ´ẻàầÂẳấ±ẳọÊơẩụà±`´ểéàầÂẳÊơễ?²ằáÄ±ọÊơ
-- ãủễ?Êơẵôìợẵỹ?ằ´ẻàầÂẳấ±ẳọáÄẻêà±`´àÄễỗẫẽ8àa
function pActivity:UpdateLastLoginTime()
do return end
	local nLastDate = self:GetTask(%TSK_LAST_ONLINEDATE)
	local nLastTime = self:GetTask(%TSK_LAST_ONLINETIME)
	local nCurrDate, nCurrTime = self:GetCurrentDateTime()
	
	-- Áơéứảà`´AằểéẽÂẽò
	if nLastDate ~= nCurrDate then
		nLastDate = nCurrDate
		nLastTime = %NUM_ONLINE_START_TIME
	end
	
	if nLastTime < %NUM_ONLINE_START_TIME then
		nLastTime = %NUM_ONLINE_START_TIME
	end
	
	self:SetTask(%TSK_LAST_ONLINEDATE, nLastDate)
	self:SetTask(%TSK_LAST_ONLINETIME, nLastTime)
end

function pActivity:GetOnLineAward()
	local nDate = self:GetTask(%TSK_LAST_ONLINEDATE)
	local nNowDate = tonumber(GetLocalDate("%Y%m%d"))
	local nHour = 0
	local nCurrentOnLineTime = 0
	local nLastOnLineTime = 0
	local nCount = 0
	if nDate == nNowDate then
		nLastOnLineTime = self:GetTask(%TSK_LAST_ONLINETIME)
		nCurrentOnLineTime = GetGameTime()	
		nHour = floor((nCurrentOnLineTime - nLastOnLineTime) / 60 / 60)
		nCurrentOnLineTime = nLastOnLineTime + nHour * 60 * 60
	else
		local nCurrentH = tonumber(GetLocalDate("%H"))
		local nCurrentM = tonumber(GetLocalDate("%M"))
		local nCurrentS = tonumber(GetLocalDate("%S"))
		nHour = nCurrentH 
		nCurrentOnLineTime = GetGameTime() - nCurrentM * 60 - nCurrentS		
	end
	nCount = nHour	
	if nCount <= 0 then
		Msg2Player("Khoảng cách nhận lần trước, thời gian trên mạng của ngươi chưa đủ 1 giờ, không thể nhận")
		return 
	end
	local nMaxCount = %MAX_DAILY_LOGIN_MEDAL -  PlayerFunLib:GetTaskDailyCount(%TSK_DAILY_LOGIN_MEDAL)
	nMaxCount = min(nMaxCount, nCount)
	if nMaxCount <= 0 then
		Msg2Player("Hôm nay ngươi không thể nhận nữa, ngày mai hãy quay lại.")
		return 
	end
	
	if PlayerFunLib:CheckFreeBagCell(1,"default") ~= 1 then
		return
	end
		
	self:SetTask(%TSK_LAST_ONLINETIME,nCurrentOnLineTime)
	self:SetTask(%TSK_LAST_ONLINEDATE,nNowDate)

	PlayerFunLib:GetItem(%ITEM_MEDAL_1,nMaxCount*3, %EVENT_LOG_TITLE, "NhanHuyHieuCap1TaiNPCThoMay")
	PlayerFunLib:AddTaskDaily(%TSK_DAILY_LOGIN_MEDAL, nMaxCount)	
end

-- Íổẳ?àầÂẳ
--Change online award - Modified By DinhHQ - 20120330
function pActivity:PlayerOnLogin()
--	self:UpdateLastLoginTime()
--	local nCurrDate, nCurrTime = self:GetCurrentDateTime()
--	
--	self:SetTask(%TSK_LAST_ONLINEDATE, nCurrDate)
--	self:SetTask(%TSK_LAST_ONLINETIME, nCurrTime)
	local nDate = self:GetTask(%TSK_LAST_ONLINEDATE)	
	local nNowDate = tonumber(GetLocalDate("%Y%m%d"))
	local nCount = 0	
	if nDate ~= nNowDate then
		nCurrentOnLineTime = GetGameTime()		
		self:SetTask(%TSK_LAST_ONLINETIME,nCurrentOnLineTime)
		self:SetTask(%TSK_LAST_ONLINEDATE,nNowDate)		
	end
end

function pActivity:GetDateFromBuffer(ResultHandle, nCount)
	local tbResult = {}
	for i=1,nCount do
		tbResult[i] = ObjBuffer:PopObject(ResultHandle)
--		print("i = " .. i .. " tbResult[i] = " .. tbResult[i])
	end
	return unpack(tbResult)
end


-- áựắUrelayãàằỉàÄẽỷẽÂÅéảẽà±ầ°Íổẳ?ấầ²ằấầệữậĐ
function pActivity:IsZhuShuai(ResultHandle)
	local nResult = 1
	local szName, nMark, szPlayerName, nParam = self:GetDateFromBuffer(ResultHandle, 4)
	local nPlayerIndex = SearchPlayer(szPlayerName)
	
--	print("--------------------------------")
--	if szName then
--	print("szName = " .. szName)
--	else
--		print("the rank name is nil")
--	end
--	print("nMark = " .. nMark)
--	print("szPlayerName = " .. szPlayerName)
--	print("--------------------------------")
	if nPlayerIndex <= 0 then
		return 0, 0, nParam
	end
	
	if not szName or szName ~= szPlayerName then
		nResult = 0
	end
	return nPlayerIndex, nResult, nParam
end

-- ẳ´²ộà±ầ°Íổẳ?ấầ²ằấầàÚ?ằệữậĐ
-- éố?êºÍrelayẵằằƠ
function pActivity:CheckPerson(szFun, nParam)
	nParam = nParam or 0
	local obj = ObjBuffer:New()
	obj:Push(GetName())
	obj:Push(nParam)
	DynamicExecute("\\script\\activitysys\\config\\2012\\extend.lua",
		"RemoteExecute", %szRemoteScript, "tbZhuShuai:g2s_PreZhuShuai", obj.m_Handle, szFun, 0)
	obj:Destroy()
end

-- àaằữ´úệữậĐÊơẹĂễủÁ´ẩĂàÚ?ằệữậĐảễằ°
function pActivity:GetTitle_1()
	self:IsClearMark()
	self:CheckPerson("pActivity:GetTitle_2")
end

-- àaằữÁ´ẩĂ´úệữậĐÊơ´ểrelayãàằỉéÅẽÂẵứééÅéảẽ
function pActivity:GetTitle_2(nParam, ResultHandle)
	local nPlayerIndex,nResult,_ = self:IsZhuShuai(ResultHandle)
	if nPlayerIndex <= 0 then
		return
	end
	local szMsg = format("Ngươi không phải chủ soái của tuần này, không thể nhận %s này","danh hiệu")
	if nResult == 0 then
		CallPlayerFunction(nPlayerIndex, Say, szMsg)
		return 
	end
	CallPlayerFunction(nPlayerIndex, self.GetTitle, self)
end

-- ằủàA³ặºÅ
function pActivity:GetTitle()
	local n_title = 246
	local nDay = 6
	local nHour = GetLocalDate("%H")
	local nMinute = GetLocalDate("%M")
	local nTime = ((24-nHour) * 60 - nMinute) + nDay * 24 * 60 + 10 * 60 -- 分
	nTime = nTime * 60 -- Aở
	nTime	= mod(FormatTime2Number(GetCurServerTime()+nTime), 100000000)--nMon * 1000000 + nDay * 10000	-- 
	local TSK_ACTIVE_TITTLE = 1122

	Title_AddTitle(n_title, 2, nTime)
	Title_ActiveTitle(n_title)
	SetTask(TSK_ACTIVE_TITTLE, n_title)	-- ẫốệAẽÂ´ẻẫẽẽòệđºúằạấầOõáử³ặºÅ

	%tbLog:PlayerAwardLog(%EVENT_LOG_TITLE, "NhanDanhHieuChuSoai")
	self:AddTaskDaily(%TSK_DAILY_GET_TITLE, 1)
	Msg2Player("Chúc mong đại hiệp nhận được danh hiệu Đệ Nhất Chủ Soái")
end

function pActivity:GetZhuShuaiAward_1()
	self:IsClearMark()
	self:CheckPerson("pActivity:GetZhuShuaiAward_2")
end

function pActivity:GetZhuShuaiAward_2(nParam, ResultHandle)
	local nExp = 5000000
	local nPlayerIndex,nResult,_ = self:IsZhuShuai(ResultHandle)
	if nResult == 0 then
		CallPlayerFunction(nPlayerIndex,Say,format("Ngươi không phải chủ soái của tuần này, không thể nhận %s này","Phần thưởng"))
		return 
	end
	CallPlayerFunction(nPlayerIndex, PlayerFunLib.AddExp, PlayerFunLib, nExp, 1, %EVENT_LOG_TITLE, "NhanPhanThuongChuSoai")
	CallPlayerFunction(nPlayerIndex, self.AddTaskDaily, self, %TSK_DAILY_EXP_AWARD, 1)
end

function pActivity:ActiveFunction_1(nType)
	self:IsClearMark()
	self:CheckPerson("pActivity:ActiveFunction_2", nType)
end

function pActivity:DoActiveFunction(nParam)
	local nJxb = 10000000
	if GetCash() < nJxb then
		Msg2Player(format("KUch hoạt tUnh năng này cần phải ca %d ngân lượng, hãy chuẩn b~ kỹ rồi quay lại",nJxb))
		return
	end
	Pay(nJxb)
	self:AddTaskDaily(%TSK_TB_DAILY_ACTIVE[nParam], 1)
	self:AddTaskDaily(%TSK_DAILY_ACTIVE, 1)
	%tbLog:PlayerAwardLog(%EVENT_LOG_TITLE, %tbActivLog[nParam])
	Msg2Player("Ngươi đã kUch hoạt tUnh năng này thành công")
end

function pActivity:ActiveFunction_2(nParam, ResultHandle)
	local nPlayerIndex, nResult, nParam = self:IsZhuShuai(ResultHandle)
	if nResult ~= 1 then
		CallPlayerFunction(nPlayerIndex,Say,"Ngươi không phải chủ soái của tuần này, không thể kUch hoạt tUnh năng này")
		return
	end
	CallPlayerFunction(nPlayerIndex, self.DoActiveFunction, self, nParam)
end

function pActivity:UpdateNextClearTime()
	local nCurrTime = GetCurrentTime()
--	print("nCurrTime = " .. nCurrTime)
	local nTime = Tm2Time(unpack(self.tbStartDay))
--	print("nStartTime = " .. nTime)
	-- 更新下次更新时间
	-- ẳặậaà±ầ°ấ±ẳọºÍ2012/3/1 10:00 ²ợÁậẳáệĩÊơáựắU²ợệàÊơẳặậaẽÂ´ẻáỹéÂÅÅAỷàÄấ±ẳọ
	local nCount = floor( (nCurrTime - nTime)/self.nTempTime) + 1
--	print("nCount = " .. nCount)
	nNextSortTime = nTime + nCount * self.nTempTime
	if nNextSortTime <= nCurrTime then
		nNextSortTime = nNextSortTime + self.nTempTime
	end
--	print("nNextSortTime = " .. nNextSortTime)
	self:SetTask(%TSK_NEXT_CLEAR_TIME, nNextSortTime)
	return nNextSortTime
end

-- Åéảẽấầãủéố?êầồ¿OằuãệÊơẩỗạỷéố?êễ?ầồ¿O
function pActivity:IsClearMark()
	local nNextSortTime = self:GetTask(%TSK_NEXT_CLEAR_TIME)
	
	if nNextSortTime == 0 then
		nNextSortTime = self:UpdateNextClearTime()
	end
	
	local nCurrTime = GetCurrentTime()
--	print("nCurrTime = " .. nCurrTime)
--	print("nNextSortTime = " .. nNextSortTime)
	-- à±ầ°àÄấ±ẳọéĂểÚẽÂ´ẻáỹéÂấ±ẳọÊơễ?²ằ´ƯÀớ
	if nCurrTime <= nNextSortTime then
		return 0
	end
	-- ầồ¿Oà±ầ°ằuãệ,áỹéÂẽÂ´ẻầồ¿OấuắUàÄấ±ẳọ
	self:SetTask(%TSK_MARK,0)
	self:UpdateNextClearTime()
	return 1
end

function pActivity:QueryMark_1()
	self:IsClearMark()
	local obj = ObjBuffer:New()
	obj:Push(GetName())
	DynamicExecute("\\script\\activitysys\\config\\2012\\extend.lua",
		"RemoteExecute", %szRemoteScript, "tbZhuShuai:g2s_NowZhuShuai", obj.m_Handle, "pActivity:QueryMark_2", 0)
	obj:Destroy()
	
end

function pActivity:QueryMark_2(nParam, ResultHandle)
	local szName, nMaxMark, szPlayerName = self:GetDateFromBuffer(ResultHandle, 3)
	local nPlayerIndex = SearchPlayer(szPlayerName)
	if nPlayerIndex <= 0 then
		return
	end
	
	CallPlayerFunction(nPlayerIndex, self.IsClearMark, self)
	local nPlayerMark = CallPlayerFunction(nPlayerIndex, self.GetTask, self, %TSK_MARK)
	CallPlayerFunction(nPlayerIndex, Say, format("TUch l?y danh hiệu hiện tại của các hạ là %d, điểm tUch l?y cao nhất hiện tại là %d", nPlayerMark, nMaxMark))
end

function pActivity:HandInMedal(nType, nCount)
	self:IsClearMark()
	
	for k=1,nCount do
		local nRate = random(1, 100)
		local nTotalRate = 0
		tbHandInMedal = %tbHandInMedal[nType]
		local tbMark = tbHandInMedal.tbMark
		for i=1,getn(tbMark)do
			nTotalRate = nTotalRate + tbMark[i].nRate
			if nRate <= nTotalRate then
				self:AddTask(%TSK_MARK, tbMark[i].nMark)
				Msg2Player(format("Danh hiệu và tUch l?y của ngươi đã tăng lên %d",tbMark[i].nMark))
				break
			end
		end
		PlayerFunLib:AddExp(tbHandInMedal.nExp_tl, 1, %EVENT_LOG_TITLE,format("HandIn_Medal_%d",nType))
	end
	
	self:UpdateMaxMark()
	self:AddTaskDaily(%TSK_DAILY_MEDAL, nCount)
	
	local nHandinCount = self:GetTaskDaily(%TSK_DAILY_MEDAL)
	if nHandinCount == %MAX_DAILY_HANDIN_MEDAL then
		%tbLog:PlayerAwardLog(%EVENT_LOG_TITLE, "Nop100HuyHieuMoiNgay")
	end
end

-- ểởrelayẵằằƠÊơáỹéÂà±ầ°àÄìợáòằuãệÍổẳ?
function pActivity:UpdateMaxMark()
	local szName = GetName()
	local nMark = self:GetTask(%TSK_MARK)
	local obj = ObjBuffer:New()
	obj:Push(szName)
	obj:Push(nMark)
	RemoteExecute(%szRemoteScript, "tbZhuShuai:s2g_AddDate", obj.m_Handle)
	obj:Destroy()
end

function pActivity:PlayerSignUp(nType)
	self:SetTask(%TSK_TB_NOW_DAILY_ACTIVE[nType], 0)
	
	if PlayerFunLib:CheckTotalLevel(150,"",">=") ~= 1 then
		return
	end
	local bResult = 1
	if nType == NUM_SONGJIN and self:CheckSongJinTime() == 0 then
		bResult = 0
	end
	-- ệĩ?ằÊơả?ÊơậÄÊơÁựàÄ21:00àaậẻẵd²ằÄĩẳÔằợ´ậẵ±Àứ
	if bResult == 0 then
		return
	end
	
	local nCount = self:GetTaskDaily(%TSK_TB_DAILY_ACTIVE[nType])
	if nCount > 0 then
		self:AddTaskDaily(%TSK_TB_NOW_DAILY_ACTIVE[nType], 1)
		self:AddTaskDaily(%TSK_TB_DAILY_ACTIVE[nType], -1)
	end
end

function pActivity:DoubleExp_YDBZ(nPoint)
	local nTask = %TSK_TB_NOW_DAILY_ACTIVE[%NUM_YDBZ]
	if self:GetTaskDaily(nTask) == 1 then
		nPoint = nPoint * 2
	end
	return nPoint
end

function pActivity:DoubleExp_ChuangGuan(nPoint)
	local nTask = %TSK_TB_NOW_DAILY_ACTIVE[%NUM_CHUANGGUAN]
	if self:GetTaskDaily(nTask) == 1 then
		nPoint = nPoint * 2
	end
	return nPoint
end

function pActivity:CheckSongJinTime()
	local nWeekDay = tonumber(GetLocalDate("%w"))
	local nHour = tonumber(GetLocalDate("%H"))
	local tbWeek = {1,2,4,6}
	local tbFuncHour = {20,21}
	local nAvai = 1
	for i=1, getn(tbWeek) do
		if nWeekDay == tbWeek[i] and (nHour == tbFuncHour[1] or nHour == tbFuncHour[2]) then
			nAvai = 0
		end
	end
	return nAvai
end

function pActivity:DoubleExp_Songjin(nPoint)
	local nTask = %TSK_TB_NOW_DAILY_ACTIVE[%NUM_SONGJIN]
	
	local nAvai = 1
	if self:GetTaskDaily(nTask) == 1 and self:CheckSongJinTime() == 1 then
		nPoint = nPoint * 2
	end
	return nPoint
end

function pActivity:ResetTSKNowActive(nType)
	self:SetTask(%TSK_TB_NOW_DAILY_ACTIVE[nType], 0)
end

pActivity.nPak = curpack()