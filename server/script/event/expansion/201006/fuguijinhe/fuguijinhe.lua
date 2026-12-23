Include("\\script\\event\\expansion\\201006\\fuguijinhe\\head.lua")

--------------------Task--------------------
tbJinhe_tsk = TaskManager:Create(1, 2);
tbJinhe_tsk.TSK_BETNUM_1_4 = 1;
tbJinhe_tsk.TSK_BETNUM_5_8 = 2;
tbJinhe_tsk.TSK_BETNUM_9_12 = 3;
tbJinhe_tsk.TSK_BETNUM_13_16 = 4;
tbJinhe_tsk.TSK_BETNUM_17_20 = 5;
tbJinhe_tsk.TSK_BET_CUR_DATE = 6;
tbJinhe_tsk.TSK_BET_CUR_COUNT = 7;
tbJinhe_tsk.TSK_BET_DAILY_SPEC_AWARD = 8;
tbJinhe_tsk.TSK_BET_LAST_DATE = 9;
tbJinhe_tsk.TSK_BET_LAST_COUNT = 10;
tbJinhe_tsk.TSK_LAST_BETNUM_1_4 = 11;
tbJinhe_tsk.TSK_LAST_BETNUM_5_8 = 12;
tbJinhe_tsk.TSK_LAST_BETNUM_9_12 = 13;
tbJinhe_tsk.TSK_LAST_BETNUM_13_16 =14;
tbJinhe_tsk.TSK_LAST_BETNUM_17_20 = 15;
tbJinhe_tsk.TSK_BET_DAILY_NORMAL_AWARD = 16;
tbJinhe_tsk.TSK_BET_TOTAL_SPEC_AWARD = 17;

tbJinhe_tsk.nCurBetDate = 0;
tbJinhe_tsk.nLastBetDate = 0;

function tbJinhe_tsk:ResetTaskForDay()
	local nCurDate = self:GetTask(self.TSK_BET_CUR_DATE)
	local nCurCount = self:GetTask(self.TSK_BET_CUR_COUNT)

	if (nCurDate ~= self.nCurBetDate or nCurDate == 0) then
		-- 新的一轮,上一轮结果已经出来
		
		if (nCurDate == self.nLastBetDate and self.nLastBetDate ~= 0) then
			--保存上一轮投的数字
			self:SetTask(self.TSK_BET_LAST_DATE, nCurBetDate)
			self:SetTask(self.TSK_BET_LAST_COUNT, nCurCount)
			self:SetTask(self.TSK_BET_DAILY_SPEC_AWARD, 0)
			self:SetTask(self.TSK_BET_DAILY_NORMAL_AWARD, 0)
			
			self:SetTask(self.TSK_LAST_BETNUM_1_4, self:GetTask(self.TSK_BETNUM_1_4))
			self:SetTask(self.TSK_LAST_BETNUM_5_8, self:GetTask(self.TSK_BETNUM_5_8))
			self:SetTask(self.TSK_LAST_BETNUM_9_12, self:GetTask(self.TSK_BETNUM_9_12))
			self:SetTask(self.TSK_LAST_BETNUM_13_16, self:GetTask(self.TSK_BETNUM_13_16))
			self:SetTask(self.TSK_LAST_BETNUM_17_20, self:GetTask(self.TSK_BETNUM_17_20))
		else
			self:SetTask(self.TSK_BET_LAST_DATE, self.nLastBetDate)
			self:SetTask(self.TSK_BET_LAST_COUNT, 0)
			self:SetTask(self.TSK_BET_DAILY_SPEC_AWARD, 0)
			self:SetTask(self.TSK_BET_DAILY_NORMAL_AWARD, 0)
			
			self:SetTask(self.TSK_LAST_BETNUM_1_4, 0)
			self:SetTask(self.TSK_LAST_BETNUM_5_8, 0)
			self:SetTask(self.TSK_LAST_BETNUM_9_12, 0)
			self:SetTask(self.TSK_LAST_BETNUM_13_16, 0)
			self:SetTask(self.TSK_LAST_BETNUM_17_20, 0)
		end
		
		self:SetTask(self.TSK_BET_CUR_DATE, self.nCurBetDate)
		self:SetTask(self.TSK_BET_CUR_COUNT, 0)
		self:SetTask(self.TSK_BETNUM_1_4, 0)
		self:SetTask(self.TSK_BETNUM_5_8, 0)
		self:SetTask(self.TSK_BETNUM_9_12, 0)
		self:SetTask(self.TSK_BETNUM_13_16, 0)
		self:SetTask(self.TSK_BETNUM_17_20, 0)
	end
end

function tbJinhe_tsk:GetCurBetNum(nNum)
	self:ResetTaskForDay();
	local nValue = 0;
	if (nNum >= 1 and nNum <= 4) then
		nValue = self:GetTask(self.TSK_BETNUM_1_4);
		nValue = GetByte(nValue, nNum);
	elseif (nNum >= 5 and nNum <= 8) then
		nValue = self:GetTask(self.TSK_BETNUM_5_8);
		nValue = GetByte(nValue, nNum - 4);
	elseif (nNum >= 9 and nNum <= 12) then
		nValue = self:GetTask(self.TSK_BETNUM_9_12);
		nValue = GetByte(nValue, nNum - 8);
	elseif (nNum >= 13 and nNum <= 16) then
		nValue = self:GetTask(self.TSK_BETNUM_13_16);
		nValue = GetByte(nValue, nNum - 12);
	elseif (nNum >= 17 and nNum <= 20) then
		nValue = self:GetTask(self.TSK_BETNUM_17_20);
		nValue = GetByte(nValue, nNum - 16);
	end
	return nValue;
end

function tbJinhe_tsk:SetCurBetNum(nNum, nNumValue)
	self:ResetTaskForDay();
	local nValue = 0;
	if (nNum >= 1 and nNum <= 4) then
		nValue = self:GetTask(self.TSK_BETNUM_1_4);
		nValue = SetByte(nValue, nNum, nNumValue);
		self:SetTask(self.TSK_BETNUM_1_4, nValue);
	elseif (nNum >= 5 and nNum <= 8) then
		nValue = self:GetTask(self.TSK_BETNUM_5_8);
		nValue = SetByte(nValue, nNum - 4, nNumValue);
		self:SetTask(self.TSK_BETNUM_5_8, nValue);
	elseif (nNum >= 9 and nNum <= 12) then
		nValue = self:GetTask(self.TSK_BETNUM_9_12);
		nValue = SetByte(nValue, nNum - 8, nNumValue);
		self:SetTask(self.TSK_BETNUM_9_12, nValue);
	elseif (nNum >= 13 and nNum <= 16) then
		nValue = self:GetTask(self.TSK_BETNUM_13_16);
		nValue = SetByte(nValue, nNum - 12, nNumValue);
		self:SetTask(self.TSK_BETNUM_13_16, nValue);
	elseif (nNum >= 17 and nNum <= 20) then
		nValue = self:GetTask(self.TSK_BETNUM_17_20);
		nValue = SetByte(nValue, nNum - 16, nNumValue);
		self:SetTask(self.TSK_BETNUM_17_20, nValue);
	end
end

function tbJinhe_tsk:GetLastBetNum(nNum)
	self:ResetTaskForDay();
	local nValue = 0;
	if (nNum >= 1 and nNum <= 4) then
		nValue = self:GetTask(self.TSK_LAST_BETNUM_1_4);
		nValue = GetByte(nValue, nNum);
	elseif (nNum >= 5 and nNum <= 8) then
		nValue = self:GetTask(self.TSK_LAST_BETNUM_5_8);
		nValue = GetByte(nValue, nNum - 4);
	elseif (nNum >= 9 and nNum <= 12) then
		nValue = self:GetTask(self.TSK_LAST_BETNUM_9_12);
		nValue = GetByte(nValue, nNum - 8);
	elseif (nNum >= 13 and nNum <= 16) then
		nValue = self:GetTask(self.TSK_LAST_BETNUM_13_16);
		nValue = GetByte(nValue, nNum - 12);
	elseif (nNum >= 17 and nNum <= 20) then
		nValue = self:GetTask(self.TSK_LAST_BETNUM_17_20);
		nValue = GetByte(nValue, nNum - 16);
	end
	return nValue;
end

function tbJinhe_tsk:SetLastBetNum(nNum, nNumValue)
	self:ResetTaskForDay();
	local nValue = 0;
	if (nNum >= 1 and nNum <= 4) then
		nValue = self:GetTask(self.TSK_LAST_BETNUM_1_4);
		nValue = SetByte(nValue, nNum, nNumValue);
		self:SetTask(self.TSK_LAST_BETNUM_1_4, nValue);
	elseif (nNum >= 5 and nNum <= 8) then
		nValue = self:GetTask(self.TSK_LAST_BETNUM_5_8);
		nValue = SetByte(nValue, nNum - 4, nNumValue);
		self:SetTask(self.TSK_LAST_BETNUM_5_8, nValue);
	elseif (nNum >= 9 and nNum <= 12) then
		nValue = self:GetTask(self.TSK_LAST_BETNUM_9_12);
		nValue = SetByte(nValue, nNum - 8, nNumValue);
		self:SetTask(self.TSK_LAST_BETNUM_9_12, nValue);
	elseif (nNum >= 13 and nNum <= 16) then
		nValue = self:GetTask(self.TSK_LAST_BETNUM_13_16);
		nValue = SetByte(nValue, nNum - 12, nNumValue);
		self:SetTask(self.TSK_LAST_BETNUM_13_16, nValue);
	elseif (nNum >= 17 and nNum <= 20) then
		nValue = self:GetTask(self.TSK_LAST_BETNUM_17_20);
		nValue = SetByte(nValue, nNum - 16, nNumValue);
		self:SetTask(self.TSK_LAST_BETNUM_17_20, nValue);
	end
end

function tbJinhe_tsk:GetCurBetCount()
	self:ResetTaskForDay()
	return self:GetTask(self.TSK_BET_CUR_COUNT);
end

function tbJinhe_tsk:SetCurBetCount(nCount)
	self:ResetTaskForDay()
	return self:SetTask(self.TSK_BET_CUR_COUNT, nCount);
end

function tbJinhe_tsk:AddCurBetCount(nCount)
	self:ResetTaskForDay()
	return self:AddTask(self.TSK_BET_CUR_COUNT, nCount);
end

function tbJinhe_tsk:GetLastBetCount()
	self:ResetTaskForDay()
	return self:GetTask(self.TSK_BET_LAST_COUNT);
end

function tbJinhe_tsk:SetLastBetCount(nCount)
	self:ResetTaskForDay()
	return self:SetTask(self.TSK_BET_LAST_COUNT, nCount);
end

function tbJinhe_tsk:AddLastBetCount(nCount)
	self:ResetTaskForDay()
	return self:AddTask(self.TSK_BET_LAST_COUNT, nCount);
end

function tbJinhe_tsk:GetSpecAwardCount()
	self:ResetTaskForDay()
	return self:GetTask(self.TSK_BET_DAILY_SPEC_AWARD);
end

function tbJinhe_tsk:SetSpecAwardCount(nCount)
	self:ResetTaskForDay()
	return self:SetTask(self.TSK_BET_DAILY_SPEC_AWARD, nCount);
end

function tbJinhe_tsk:AddSpecAwardCount(nCount)
	self:ResetTaskForDay()
	return self:AddTask(self.TSK_BET_DAILY_SPEC_AWARD, nCount);
end

function tbJinhe_tsk:GetNormalAwardCount()
	self:ResetTaskForDay()
	return self:GetTask(self.TSK_BET_DAILY_NORMAL_AWARD);
end

function tbJinhe_tsk:SetNormalAwardCount(nCount)
	self:ResetTaskForDay()
	return self:SetTask(self.TSK_BET_DAILY_NORMAL_AWARD, nCount);
end

function tbJinhe_tsk:AddNormalAwardCount(nCount)
	self:ResetTaskForDay()
	return self:AddTask(self.TSK_BET_DAILY_NORMAL_AWARD, nCount);
end

function tbJinhe_tsk:GetTotalSpecAwardCount()
	return self:GetTask(self.TSK_BET_TOTAL_SPEC_AWARD);
end

function tbJinhe_tsk:SetTotalSpecAwardCount(nCount)
	return self:SetTask(self.TSK_BET_TOTAL_SPEC_AWARD, nCount);
end

function tbJinhe_tsk:AddTotalSpecAwardCount(nCount)
	return self:AddTask(self.TSK_BET_TOTAL_SPEC_AWARD, nCount);
end

function tbJinhe_tsk:SetCurBetDate(nDate)
	self.nLastBetDate = self.nCurBetDate;
	self.nCurBetDate = nDate;
end

--------------------BetInfo--------------------
tbBetInfo = {}
tbBetInfo.nTotalBet = 0;
tbBetInfo.tbNormalNum = {};
tbBetInfo.tbSpecNum = {};
tbBetInfo.nStartDate = 20100709;
tbBetInfo.nEndDate = 20200822;
tbBetInfo.tbNormalAward =
{
	-- Điều Chỉnh Phú Quý Cẩm Hộp - Created by AnhHH  20110919
	{nExp_tl = 1000000},
	{szName="Xu Khóa", tbProp={4,417,1,1,0,0,0},nBindState = -2,nCount=50},	
--	{szName="Kim Bài", tbProp={6,1,1481,1,0,0}, nExpiredTime = 20080},

}

tbBetInfo.tbSpecAward =
{
	-- Điều Chỉnh Phú Quý Cẩm Hộp - Created by AnhHH  20110919
	{nExp_tl = 5000000},
	{szName="Xu Khóa", tbProp={4,417,1,1,0,0,0},nBindState = -2,nCount=500},
	{szName="Lệnh Bài Hoàng Kim", tbProp={6,1,4665,1,0,0},nCount=10},	
--	{szName="Thiên Long Lệnh", tbProp={6,1,2256,1,0,0}, nExpiredTime = 20080},
--	{szName="Nhất Kỷ Càn Khôn Phù", tbProp={6,1,2126,1,0,0}, nExpiredTime = 43200},
--	{szName="Bạch Cốt Lệnh", tbProp={6,1,2255,1,0,0}, nExpiredTime = 20080},

}

function tbBetInfo:IsActive()
	local nDate = tonumber(GetLocalDate("%Y%m%d"));
	local nTime = tonumber(GetLocalDate("%H%M%S"));
	local nNextDay = nDate;
	
	-- 这里要进行下一轮,获取第二天的日期
	if (nTime >= 221000) then
		nTime = Tm2Time(tonumber(GetLocalDate("%Y")), tonumber(GetLocalDate("%m")), tonumber(GetLocalDate("%d")))
		nTime = nTime + 24 * 60 * 60;
		local tbTM = Time2Tm(nTime);
		nNextDay = tbTM[1]*10000 + tbTM[2]*100 + tbTM[3];
	end
	
--	if (self.nStartDate <= nNextDay and nNextDay <= self.nEndDate) then
--		return 1;
--	end
	
	return 1;
end

function tbBetInfo:AddBetCount(nCount)
	local nAddCount = nCount or 1;
	self.nTotalBet = self.nTotalBet + nAddCount;
end

function tbBetInfo:SetTotalBetCount(nCount)
	self.nTotalBet = nCount;
end

function tbBetInfo:GetBetCount()
	return self.nTotalBet;
end

function tbBetInfo:ClearNumInfo()
	self.tbNormalNum = {};
	self.tbSpecNum = {};
end

function tbBetInfo:IsNumExist(nValue)
	local bExsit = 0;
	local bSpec = 0;
	for i=1,getn(self.tbNormalNum) do
		if (self.tbNormalNum[i] == nValue) then
			bExsit = 1;
			break;
		end
	end
	
	if (bExsit == 0) then
		for i=1,getn(self.tbSpecNum) do
			if (self.tbSpecNum[i] == nValue) then
				bExsit = 1;
				bSpec = 1;
				break;
			end
		end
	end
	
	return bExsit, bSpec;
end

function tbBetInfo:AddNormalNum(nValue)
	--print("tbBetInfo:AddNormalNum", nValue)
	if (self:IsNumExist(nValue) == 0) then
		tinsert(self.tbNormalNum,nValue);
	end
end

function tbBetInfo:AddSpecNum(nValue)
	--print("tbBetInfo:AddSpecNum", nValue)
	if (self:IsNumExist(nValue) == 0) then
		tinsert(self.tbSpecNum,nValue);
	end
end

function tbBetInfo:GetNormalNumInfo()
	local szInfo = "";
	for i=1,getn(self.tbNormalNum) do
		szInfo = format("%s %d", szInfo, self.tbNormalNum[i]);
	end
	return szInfo;
end

function tbBetInfo:GetSpecNumInfo()
	local szInfo = "";
	for i=1,getn(self.tbSpecNum) do
		szInfo = format("%s %d", szInfo, self.tbSpecNum[i]);
	end
	return szInfo;
end

function tbBetInfo:GetCurBetNumInfo()
	local szInfo = "";
	local nCount = tbJinhe_tsk:GetCurBetCount()
	
	for i=1,nCount do
		szInfo = format("%s %d", szInfo, tbJinhe_tsk:GetCurBetNum(i));
	end
	return szInfo;
end

function tbBetInfo:GetLastBetNumInfo()
	local szInfo = "";
	local nCount = tbJinhe_tsk:GetLastBetCount()
	
	for i=1,nCount do
		szInfo = format("%s %d", szInfo, tbJinhe_tsk:GetLastBetNum(i));
	end
	return szInfo;
end

function tbBetInfo:Bet(nValue)
	if (self:IsActive() ~= 1) then
		return 0;
	end
	
	if (nValue < 10 or nValue > 99) then
		Talk(1,"","Chỉ được phép nhập từ số 10 đến 99.");
		return 0;
	end
	
	if ConsumeEquiproomItem(1, 6, 1, 2144, -1) ~= 1 then
		Talk(1,"","ủa, sao ta không thấy ngươi cầm cẩm hạp nhỉ, kiểm tra lại thử xem.");
		return 0;
	end
		
	tbJinhe_tsk:AddCurBetCount(1);
	local nCount = tbJinhe_tsk:GetCurBetCount();
	tbJinhe_tsk:SetCurBetNum(nCount, nValue);

	RemoteExecute("\\script\\event\\expansion\\201006\\fuguijinhe\\fuguijinhe.lua", "AddBetCount", 0);
	
	PlayerFunLib:AddExp(500000,0,format("fuguijinhe\tbet number%d",nValue));
	Msg2Player(format("Đã chọn <color=green>%d<color> đồng thời nhận được %d kinh nghiệm",nValue,500000))
	Msg2SubWorld("Chúc mừng cao thủ võ lâm <color=yellow>"..GetName().."<color> <color=red>  đã chọn một số thời gian<color=yellow> 8h30<color> thông báo kết quả nhận thưởng tại <color=yellow>Thần Tài <color>Ba Lăng Huyện và nhận được ở hoạt động này <color=yellow>5.00.000 <color>điểm kinh nghiệm.")
	return 1;
end

function tbBetInfo:UseJinhe()
	if (PlayerFunLib:CheckLevel(50, "default", ">=") ~= 1) then
		return 0;
	end
	
	local nCount = tbJinhe_tsk:GetCurBetCount();

	if (nCount >= 5) then
		Talk(1, "", format("Mỗi ngày chỉ được sử dụng %d lần, ngày mai hãy dùng tiếp.",5));
		return 0;
	end
	
	g_AskClientNumberEx(10, 99, "Nhập số 10-99", {self.Bet, {self}} );
	
	-- 在输入数字投注以后在删除物品
	return 0;
end

function tbBetInfo:AddNpc()
	local npcidx = AddNpc(1391, 1, SubWorldID2Idx(53), 1630 * 32, 3174 * 32, 1, "Thần Tài");
	SetNpcScript(npcidx, "\\script\\activitysys\\npcdailog.lua");
end

function tbBetInfo:Init()
	local nDate = tonumber(GetLocalDate("%Y%m%d"));
	local nTime = tonumber(GetLocalDate("%H%M%S"));
	local nNextDay = nDate;
	
	-- 这里要进行下一轮,获取第二天的日期
	if (nTime >= 221000) then
		nTime = Tm2Time(tonumber(GetLocalDate("%Y")), tonumber(GetLocalDate("%m")), tonumber(GetLocalDate("%d")))
		nTime = nTime + 24 * 60 * 60;
		local tbTM = Time2Tm(nTime);
		nNextDay = tbTM[1]*10000 + tbTM[2]*100 + tbTM[3];
	end

	tbJinhe_tsk.nCurBetDate = nNextDay;
	
	self:AddNpc();
end

function tbBetInfo:GetAwardCount()
	local nNorm = 0;
	local nSpec = 0;
	
	local nCount = tbJinhe_tsk:GetLastBetCount()
	
	for i=1,nCount do
		local bExsit, bSpec = self:IsNumExist(tbJinhe_tsk:GetLastBetNum(i));
		if (bExsit == 1) then
			if (bSpec == 1) then
				nSpec = nSpec + 1;
			else
				nNorm = nNorm + 1;
			end
		end
	end
	
	return nNorm, nSpec;
end

function tbBetInfo:CurBetInfo_dlg()
	local szTitle =  format("<npc>Đợt thi này có <color=green>%d<color> lần chọn, các hạ đã chọn <color=green>%d<color> lần số <enter><color=green>%s<color>", self.nTotalBet, tbJinhe_tsk:GetCurBetCount(), self:GetCurBetNumInfo());
	local tbOpt = {}
	tinsert(tbOpt, {"Ta đã biết rồi. "})
	CreateNewSayEx(szTitle, tbOpt);
end

function tbBetInfo:LastBetInfo_dlg()
	local nNorm, nSpec = self:GetAwardCount();
	local szTitle = "";
	
	if (getn(self.tbNormalNum) == 0 or getn(self.tbSpecNum) == 0)  then
		szTitle = "Hiện tại vẫn chưa có số may mắn";
	else
		szTitle =  format("<npc>Số may mắn lần trước<enter>Số thường: <color=green>%s<color><enter>Số đặc biệt: <color=green>%s<color><enter>Ngươi đã chọn số: <color=green>%s<color><enter>Đã chọn trúng <color=red>%d<color> số phổ thông, <color=red>%d<color> số đặc biệt<enter>Có thể nhận <color=red>%d<color> phần thưởng phổ thông, <color=red>%d<color> phần thưởng đặc biệt", self:GetNormalNumInfo(), self:GetSpecNumInfo(), self:GetLastBetNumInfo(), nNorm, nSpec, max(min(nNorm,20) - tbJinhe_tsk:GetNormalAwardCount(),0), max(min(nSpec, 1) - tbJinhe_tsk:GetSpecAwardCount(),0));
	end
	local tbOpt = {}
	tinsert(tbOpt, {"Ta đã biết rồi. "})
	CreateNewSayEx(szTitle, tbOpt);
end

function tbBetInfo:GetAward_dlg()
	local nNorm, nSpec = self:GetAwardCount();
	local szTitle = "";
	
	if (getn(self.tbNormalNum) == 0 or getn(self.tbSpecNum) == 0)  then
		szTitle = "Hiện tại vẫn chưa có số may mắn";
	else
		szTitle =  format("<npc>Số may mắn lần trước<enter>Số thường: <color=green>%s<color><enter>Số đặc biệt: <color=green>%s<color><enter>Ngươi đã chọn số: <color=green>%s<color><enter>Đã chọn trúng <color=red>%d<color> số phổ thông, <color=red>%d<color> số đặc biệt<enter>Có thể nhận <color=red>%d<color> phần thưởng phổ thông, <color=red>%d<color> phần thưởng đặc biệt", self:GetNormalNumInfo(), self:GetSpecNumInfo(), self:GetLastBetNumInfo(), nNorm, nSpec, max(min(nNorm,20) - tbJinhe_tsk:GetNormalAwardCount(), 0), max(min(nSpec, 1) - tbJinhe_tsk:GetSpecAwardCount(),0));
	end
	
	local tbOpt = 
		{
			{"Nhận phần thưởng phổ thông", tbBetInfo.GetNormalAward, {tbBetInfo}},
			{"Nhận phần thưởng đặc biệt", tbBetInfo.GetSpecAward, {tbBetInfo}},
			{"Để ta suy nghĩ lại"}
		}
	CreateNewSayEx(szTitle, tbOpt);
end

function tbBetInfo:GetNormalAward()
	local nNorm, nSpec = self:GetAwardCount();
	if ((nNorm - tbJinhe_tsk:GetNormalAwardCount()) <= 0) then
		Talk(1, "", "Ngươi đã hết cơ hội nhận thưởng");
		return
	end
	
	if (tbJinhe_tsk:GetNormalAwardCount() >= 20) then
		Talk(1, "", format("Mỗi một đợt mỗi nhân vật nhiều nhất chỉ nhận được %d lần thưởng",20));
		return
	end
	
	if (PlayerFunLib:CheckFreeBagCell(1, "default") ~= 1 ) then
		return
	end
	
	tbAwardTemplet:Give(self.tbNormalAward, 1, {"FuGuiJinHe", format("%s\t%s","Hoạt động phú quý","Phần thưởng phổ thông")});
	tbJinhe_tsk:AddNormalAwardCount(1);
end

function tbBetInfo:GetSpecAward()
	local nNorm, nSpec = self:GetAwardCount();
	if ((nSpec - tbJinhe_tsk:GetSpecAwardCount()) <= 0) then
		Talk(1, "", "Ngươi đã hết cơ hội nhận thưởng");
		return
	end
	
	if (tbJinhe_tsk:GetSpecAwardCount() >= 1) then
		Talk(1, "", format("Mỗi một đợt mỗi nhân vật nhiều nhất chỉ nhận được %d lần thưởng",1));
		return
	end
	
	-- Điều Chỉnh Phú Quý Cẩm Hộp - Created by AnhHH  20110919
--	if (tbJinhe_tsk:GetTotalSpecAwardCount() >= 12) then
--		Talk(1, "", format("Trong thời gian hoạt động mỗi nhân vật nhiều nhất chỉ được nhận %d lần thưởng",12));
--		return
--	end
	
	if (PlayerFunLib:CheckFreeBagCell(3, "default") ~= 1 ) then
		return
	end
	
	tbAwardTemplet:Give(self.tbSpecAward, 1,{"FuGuiJinHe", format("%s\t%s","Hoạt động phú quý","Phần thưởng đặc biệt")});
	tbJinhe_tsk:AddSpecAwardCount(1);
	
	-- Điều Chỉnh Phú Quý Cẩm Hộp - Created by AnhHH  20110919
--	tbJinhe_tsk:AddTotalSpecAwardCount(1);
end