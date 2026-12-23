IncludeLib("SETTING")
Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\lib\\awardtemplet.lua")
-- [stripped post-SHXT] Include("\\script\\vng_lib\\bittask_lib.lua")
-- [stripped post-SHXT] Include("\\script\\vng_feature\\checkinmap.lua")
Include("\\script\\activitysys\\config\\1005\\variables.lua")
Include("\\script\\lib\\log.lua")
-- [stripped post-SHXT] Include("\\script\\vng_lib\\VngTransLog.lua")
tbPVLB_Award = {}
tbPVLB_Award.Award = {
	--Chưa trùng sinh
	[0] = {		
		[1] = { --lv 1-9
			tbItem = {
				{szName="Tiên Thảo Lộ ",tbProp={6,1,71,1,0,0},nCount=5, nBindState = -2},
				{szName="Ngân lượng",nJxb=100000,nCount=1},
				{szName="Thần Hành Phù",tbProp={6,1,1266,1,0,0},nCount=1,nExpiredTime=43200, nBindState = -2},
			},
			tbBitTask = tbBITTASK_AWARD_0_1,
			strLog = "PhanThuongTS0_LVL1_9",
		},
		[2] = {
			nLevel = 150,
			tbItem = {
				{szName = "Thương Lang Chi Bảo", tbProp={6,1,30146,1,0,0}, nCount = 1, nBindState = -2,nExpiredTime=10080},
				{szName="Chiếu Dạ Ngọc Sư Tử ",tbProp={0,10,5,5,0,0},nCount=1, nBindState = -2},
				{szName="Bí quyết kỹ năng cấp 120",tbProp={6,1,1125,1,0,0},nCount=1, nBindState = -2},
				{szName="Tống Kim Chiêu Binh Lệnh",tbProp={6,1,30083,1,0,0},nCount=3, nBindState = -2, nExpiredTime = 10080},
				{szName = "Sát thủ giản (cấp 90)", tbProp = {6, 1, 400, 90,0,0}, nCount = 2, nExpiredTime = 10080, nBindState = -2, nExpiredTime = 10080},
				{szName="Ngân lượng",nJxb=500000,nCount=1},
			},
			tbBitTask = tbBITTASK_AWARD_0_2,
			strLog = "PhanThuongTS0_LVL10_149",
		},		
	},
	--ts 1
	[1] = {
		[1] = {
			nLevel = 50,
			tbBitTask = tbBITTASK_AWARD_1_1,
			strLog = "PhanThuongTS1_LVL10_49",
		},
		[2] = {			
			tbItem = {
				{szName="Tụ Lực Ngưng Thần Tán",tbProp={6,1,30142,1,0,0},nCount=1, nExpiredTime = 86400},
			},
			tbBitTask = tbBITTASK_AWARD_1_2,
			strLog = "PhanThuongTS1_LVL150_159",
		},		
	},
	--ts 2
	[2] = {
		[1] = {
			nLevel = 50,
			tbBitTask = tbBITTASK_AWARD_2_1,
			strLog = "PhanThuongTS2_LVL10_49",
		},
		[2] = {
			tbItem = {				
				{
					[1]={szName="Đồ Phổ Tử Mãng Khôi",tbProp={6,1,2714,1,0,0},nCount=8,nRate=12.5, nBindState = -2},
					[2]={szName="Đồ Phổ Tử Mãng Y",tbProp={6,1,2715,1,0,0},nCount=8,nRate=12.5, nBindState = -2},
					[3]={szName="Đồ Phổ Tử Mãng Hài",tbProp={6,1,2716,1,0,0},nCount=8,nRate=15, nBindState = -2},
					[4]={szName="Đồ Phổ Tử Mãng Yêu Đái",tbProp={6,1,2717,1,0,0},nCount=8,nRate=15, nBindState = -2},
					[5]={szName="Đồ Phổ Tử Mãng Hộ Uyển",tbProp={6,1,2718,1,0,0},nCount=8,nRate=15, nBindState = -2},
					[6]={szName="Đồ Phổ Tử Mãng Hạng Liên",tbProp={6,1,2719,1,0,0},nCount=8,nRate=15, nBindState = -2},
					[7]={szName="Đồ Phổ Tử Mãng Bội",tbProp={6,1,2720,1,0,0},nCount=8,nRate=15, nBindState = -2},
					szName = "Bộ Đồ phổ Tử Mãng ngẫu nhiên (trừ vũ khí và nhẫn)", nCount = 1,
				},
				{szName="Tử Mãng Lệnh",tbProp={6,1,2350,1,0,0},nCount=1, nBindState = -2},
			},
			tbBitTask = tbBITTASK_AWARD_2_2,
			strLog = "PhanThuongTS2_LVL151_159",
		},	
		[3] = {
			tbItem = {
				{
					[1]={szName="Đồ Phổ Tử Mãng Khôi",tbProp={6,1,2714,1,0,0},nCount=8,nRate=12.5, nBindState = -2},
					[2]={szName="Đồ Phổ Tử Mãng Y",tbProp={6,1,2715,1,0,0},nCount=8,nRate=12.5, nBindState = -2},
					[3]={szName="Đồ Phổ Tử Mãng Hài",tbProp={6,1,2716,1,0,0},nCount=8,nRate=15, nBindState = -2},
					[4]={szName="Đồ Phổ Tử Mãng Yêu Đái",tbProp={6,1,2717,1,0,0},nCount=8,nRate=15, nBindState = -2},
					[5]={szName="Đồ Phổ Tử Mãng Hộ Uyển",tbProp={6,1,2718,1,0,0},nCount=8,nRate=15, nBindState = -2},
					[6]={szName="Đồ Phổ Tử Mãng Hạng Liên",tbProp={6,1,2719,1,0,0},nCount=8,nRate=15, nBindState = -2},
					[7]={szName="Đồ Phổ Tử Mãng Bội",tbProp={6,1,2720,1,0,0},nCount=8,nRate=15, nBindState = -2},
					szName = "Bộ Đồ phổ Tử Mãng ngẫu nhiên (trừ vũ khí và nhẫn)", nCount = 1,
				},
				{szName="Tử Mãng Lệnh",tbProp={6,1,2350,1,0,0},nCount=1, nBindState = -2},				
			},
			tbBitTask = tbBITTASK_AWARD_2_3,
			strLog = "PhanThuongTS2_LVL171",
		},
		[4] = {
			tbItem = {
				{szName = "Điểm Kinh Nghiệm", nExp=4e9},			
			},
			tbBitTask = tbBITTASK_AWARD_2_4,
			strLog = "PhanThuongTS2_LVL175",
		},
		[5] = {
			tbItem = {
				{szName = "Điểm Kinh Nghiệm", nExp=3e9},			
			},
			tbBitTask = tbBITTASK_AWARD_2_5,
			strLog = "PhanThuongTS2_LVL176",
		},
		[6] = {
			tbItem = {
				{szName = "Điểm Kinh Nghiệm", nExp=2e9},			
			},
			tbBitTask = tbBITTASK_AWARD_2_6,
			strLog = "PhanThuongTS2_LVL177",
		},
		[7] = {
			tbItem = {
				{szName = "Điểm Kinh Nghiệm", nExp=1e9},			
			},
			tbBitTask = tbBITTASK_AWARD_2_7,
			strLog = "PhanThuongTS2_LVL178",
		},
	},
	--ts 3
	[3] = {
		[1] = {
			tbItem = {
				{szName = "Tử Mãng Chi Bảo", tbProp={6,1,30147,1,0,0}, nCount = 1, nBindState = -2,nExpiredTime=10080},
			},
			tbBitTask = tbBITTASK_AWARD_3_1,
			strLog = "PhanThuongTS3_LVL150",
		},		
	},
}
tbPVLB_Award.tbTransLog = {strFolder = "201109_EventPhongVanLenhBai/", nPromID = 11, nResult = 1}

function tbPVLB_Award:GetAwardIDx()
	local nTransLife = ST_GetTransLifeCount()
	--local nAwardIdx = 0
	if nTransLife < 0 or nTransLife >= 4 then
		return nil, nil
	end
	local nLevel = GetLevel()
	if nTransLife == 0 then
		if nLevel >= 1 and nLevel <= 9 then
			return nTransLife, 1;
		end
		if nLevel >= 10 and nLevel <= 149 then
			return nTransLife, 2;
		end		
	elseif nTransLife == 1 then
		if nLevel >= 10 and nLevel <= 49 then
			return nTransLife, 1;
		end
		if nLevel >= 150 and nLevel <= 159 then
			return nTransLife, 2;
		end
	elseif nTransLife == 2 then
		if nLevel >= 10 and nLevel <= 49 then
			return nTransLife, 1;
		end
		if nLevel >= 151 and nLevel <= 159 then
			return nTransLife, 2;
		end
		if nLevel == 171 then
			return nTransLife, 3;
		end
		if nLevel == 175 then
			return nTransLife, 4;
		end
		if nLevel == 176 then
			return nTransLife, 5;
		end
		if nLevel == 177 then
			return nTransLife, 6;
		end
		if nLevel == 178 then
			return nTransLife, 7;
		end
	elseif nTransLife == 3 then
		if nLevel == 150 then
			return nTransLife, 1;
		end	
	end
	return nil, nil;
end

function tbPVLB_Award:MainDialog()
	local strTittle = "Phần thưởng hiện tại như sau:\n\n"
	local tbOpt = {}
	local n1, n2 = self:GetAwardIDx()
--	print(n1.." "..n2)
	if not n1 or not n2 then
		strTittle = strTittle.."\t\t\t\t<color=red>Không có phần thưởng nào<color>\n"
		tinsert(tbOpt, {"Đóng"})
		CreateNewSayEx(strTittle, tbOpt)
		return
	end
	local tbTempAward = self.Award[n1][n2]
	if not tbTempAward then
		strTittle = strTittle.."\t\t\t\t<color=red>Không có phần thưởng nào<color>\n"
		tinsert(tbOpt, {"Đóng"})
		CreateNewSayEx(strTittle, tbOpt)
		return
	end
	if tbTempAward.nLevel then
		strTittle = strTittle.."\t\t\t\t<color=yellow>Thăng đẳng cấp "..tbTempAward.nLevel.."<color>\n"
	end
	if tbTempAward.tbItem then
		local tb = tbTempAward.tbItem
		for i = 1, getn(tb) do
			if tb[i].szName == "Ngân lượng" then
				strTittle = strTittle.."\t\t\t\t<color=yellow>"..tb[i].nJxb.." "..tb[i].szName.."<color>\n"
			elseif tb[i].szName == "Điểm Kinh Nghiệm" then
				strTittle = strTittle.."\t\t\t\t<color=yellow>"..tb[i].nExp.." "..tb[i].szName.."<color>\n"
			else
				strTittle = strTittle.."\t\t\t\t<color=yellow>"..tb[i].nCount.." "..tb[i].szName.."<color>\n"
			end
		end
	end
	if tbVNG_BitTask_Lib:getBitTask(tbTempAward.tbBitTask) == 0 then
		tinsert(tbOpt, {"Nhận ngay", tbPVLB_Award.GetAward, {tbPVLB_Award, tbTempAward}})
	else
		strTittle = strTittle.."\n<color=red>Đã nhận thưởng<color>"
	end
	tinsert(tbOpt, {"Đóng"})
	CreateNewSayEx(strTittle, tbOpt)
end

function tbPVLB_Award:GetAward(tbAward)
	if PlayerFunLib:VnCheckInCity () ~= 1 then		
		return
	end
	if tbAward.tbItem and CalcFreeItemCellCount() < 59 then
		Talk(1, "", "Xin hãy dọn trống hành trang rồi hãy nhận thưởng.")
		return
	end		
	tbVNG_BitTask_Lib:setBitTask(tbAward.tbBitTask, 1)
	if tbAward.nLevel and tbAward.nLevel > GetLevel() then
		ST_LevelUp(tbAward.nLevel - GetLevel())
		tbLog:PlayerActionLog("PhongVanLenhBai", tbAward.strLog, "ThangDangCap: "..GetLevel())
	end	
	if tbAward.tbItem then
		tbAwardTemplet:Give(tbAward.tbItem, 1, {"PhongVanLenhBai", tbAward.strLog })
		if tbAward.strLog == "PhanThuongTS1_LVL150_159" then
			tbVngTransLog:Write("201109_EventPhongVanLenhBai/", 11, "N/A", "Tụ Lực Ngưng Thần Tán", 1)
		end
	end
	tbVngTransLog:Write("201109_EventPhongVanLenhBai/", 11, tbAward.strLog, "N/A", 1)
end