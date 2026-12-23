Include("\\script\\event\\other\\jilixinwanjia\\200908\\head.lua")
Include("\\script\\global\\seasonnpc.lua");
Include("\\script\\lib\\awardtemplet.lua")

tbJILIWanJia0908.tbData = 
{
	[1] = 
	{
		nLevel = 30,
		pLimit = function ()
			return  GetLastFactionNumber() > -1, "Cần phải gia nhập môn phái"
		end,
		tbAward = 
		{
			{nExp_tl = 16e6},
			{szName="Hồng bao Sơ nhập", tbProp={6, 1, 2101, 1, 0, 0}, nExpiredTime = 20090923},
		}
	},
	[2] = 
	{
		nLevel = 70,
		pLimit = function ()
			return GetTong() ~= nil and GetTong() ~= "", "Các hạ vẫn chưa gia nhập bang hội"
		end,
		tbAward = 
		{
			{nExp_tl = 2e8},
			{szName="Hồng bao May mắn", tbProp={6, 1, 2102, 1, 0, 0}, nExpiredTime = 20090923},
		}
	},
	[3] = 
	{
		nLevel = 100,
		pLimit = function ()
			return GetLeadLevel() >= 30 and GetTask(151) >= 1000, "Cần điểm thống soái 30 trở lên và phúc duyên 1000"
		end,
		tbAward = 
		{
			{nExp_tl = 11e8},
			{szName="Hồng bao Phú quý", tbProp={6, 1, 2103, 1, 0, 0}, nExpiredTime = 20090923},
		}
	},
	[4] = 
	{
		nLevel = 125,
		pLimit = function ()
			return GetTask(2463) > 0, "Cần phải học kỹ năng cấp 120"
		end,
		tbAward = 
		{
			{nExp_tl = 14e8},
			{szName="Hồng bao Sum vầy", tbProp={6, 1, 2104, 1, 0, 0}},
		}
	},
	[5] = 
	{
		nLevel = 140,
		pLimit = function ()
			return GetRepute() > 455 and tl_counttasklinknum(1) >= 300, "Đạt 455 danh vọng và hoàn thành 300 nhiệm vụ dã tẩu."
		end,
		tbAward = 
		{
			{nExp_tl = 42e8},
			{szName="Hồng bao An khang", tbProp={6, 1, 2105, 1, 0, 0}},
		}
	},
}

function tbJILIWanJia0908:DailogMain()
	
	
--	if not tbJILIWanJia0908:IsActDate() then
--		return Talk(1, "", "Hoạt động đã kết thúc.")
--	end
	
	local nDay = tonumber(GetLocalDate("%Y%m%d"))
	if nDay >= 20090923 then
		return Talk(1, "", "Hoạt động đã kết thúc.")
	end
	
	tbSay = 
	{
		"Đại hiệp muốn nhận phần thưởng nào?",
		"Ta đến nhận phần thưởng cấp 30/#tbJILIWanJia0908:GetAwardById(1)",
		"Ta đến nhận phần thưởng cấp 70/#tbJILIWanJia0908:GetAwardById(2)",
		"Ta đến nhận phần thưởng cấp 100/#tbJILIWanJia0908:GetAwardById(3)",
		"Ta đến nhận phần thưởng cấp 125/#tbJILIWanJia0908:GetAwardById(4)",
		"Ta đến nhận phần thưởng cấp 140/#tbJILIWanJia0908:GetAwardById(5)",
		"Kết thúc đối thoại/OnCancel"
		
	}
	CreateTaskSay(tbSay)
end

function tbJILIWanJia0908:GetAwardById(nId)
	local tbAwardData = self.tbData[nId]
	if self.tbTask:GetAwardState(nId) == 1 then
		return Talk(1, "", "Đại hiệp đã nhận phần thưởng này rồi.")
	end
	
	
	local nResult, szFailMsg = self:IsPlayerEligible()
	if not nResult then
		return Talk(1, "", szFailMsg)
	end
	
	if CalcFreeItemCellCount() < 1 then 
		return Talk(1, "",  format("Chỗ trống hành trang không đủ %d chỗ, hãy sắp xếp lại.", 1))
	end
	
	if GetLevel() < tbAwardData.nLevel then
		return Talk(1, "", format("Đại hiệp không đủ cấp %d.", tbAwardData.nLevel))
	end

	local nResult, szFailMsg = tbAwardData.pLimit()
	if not nResult then
		return Talk(1, "", szFailMsg)
	end
	
	tbAwardTemplet:GiveAwardByList(tbAwardData.tbAward, "jili xin wanjia")
	
	self.tbTask:SetAwardState(nId, 1)
end