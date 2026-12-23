Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\log.lua")
-- [stripped post-SHXT] Include("\\script\\vng_feature\\checkinmap.lua")
Include("\\script\\activitysys\\config\\1005\\check_func.lua")
-- [stripped post-SHXT] Include("\\script\\vng_lib\\VngTransLog.lua")
PhongVanLenhBai2011 = {}
PhongVanLenhBai2011.TASK_DAILY_AWARD_TIMES1 = 3090
PhongVanLenhBai2011.TASK_DAILY_AWARD_TIMES2 = 3091
PhongVanLenhBai2011.TASK_DAILY_WEEKEND_AWARD = 3092
PhongVanLenhBai2011.TASK_COUNT_DAILY_AWARD_TIMES1 = 3093
PhongVanLenhBai2011.TASK_COUNT_DAILY_AWARD_TIMES2 = 3094
PhongVanLenhBai2011.TASK_COUNT_WEEKEND_AWARD = 3095
PhongVanLenhBai2011.tbAwardDaily1 = 
{
	[1]  =
	{
		{szName = "Sát thủ giản (cấp 90)", tbProp = {6, 1, 400, 90,0,0}, nCount = 1, nExpiredTime = 10080, nBindState = -2},
		{szName = "Anh Hùng Thiếp", tbProp = {6, 1, 1604,1,0,0}, nCount = 1, nExpiredTime = 10080, nBindState = -2},
		{szName = "Thiên Long Lệnh", tbProp = {6, 1, 2256,1,0,0}, nCount = 1, nExpiredTime = 10080, nBindState = -2},
		{szName = "Quả Huy Hoàng (cao) ", tbProp = {6, 1, 906,1,0,0}, nCount = 3, nExpiredTime = 10080, nBindState = -2},
		{szName = "Tống Kim Phi Tốc hoàn", tbProp = {6, 1, 190,1,0,0}, nCount = 50, nExpiredTime = 43200, nBindState = -2},
		{szName = "Lệnh bài ", tbProp = {6, 1, 157,1,0,0}, nCount = 50, nExpiredTime = 43200, nBindState = -2},
	},
	[2] =
	{
		{szName = "Ngân Lượng", nJxb =1000000, nRate = 34, nCount = 1},
		{szName = "Ngân Lượng", nJxb =2000000, nRate = 33, nCount = 1},
		{szName = "Ngân Lượng", nJxb =3000000, nRate = 33, nCount = 1},
	},
	[3] =
	{
		{szName = "Tiên Thảo Lộ ", tbProp = {6,1,71,1,0,0}, nCount = 5, nRate = 50, nBindState = -2},
		{szName = "Tiên Thảo Lộ đặc biệt", tbProp = {6,1,1181,1,0,0}, nCount = 5, nRate = 50, nBindState = -2},
	},
	[4] =
	{
		{szName = "Bách Niên Trân Lộ", tbProp = {6,1,2266,1,0,0}, nCount = 1, nRate =34, nExpiredTime = 10080, nBindState = -2},
		{szName = "Thiên Niên Trân Lộ", tbProp = {6,1,2267,1,0,0}, nCount = 1, nRate =33, nExpiredTime = 10080, nBindState = -2},
		{szName = "Vạn Niên Trân Lộ", tbProp = {6,1,2268,1,0,0}, nCount = 1, nRate =33, nExpiredTime = 10080, nBindState = -2},
	},
}

PhongVanLenhBai2011.tbAwardDaily2 =
{
	[1] =
	{
		{szName = "Phú Quý Cẩm Hạp", tbProp = {6, 1, 2402,1,0,0}, nCount = 1, nExpiredTime = 10080, nBindState = -2},
		{szName = "Ngọc Quán", tbProp = {6, 1, 2311,1,0,0}, nCount = 1, nExpiredTime = 10080, nBindState = -2},
		{szName = "Lệnh bài ", tbProp = {6, 2, 1020,1,0,0}, nCount = 40, nExpiredTime = 10080, nBindState = -2, CallBack = function (nItemIndex) SetItemMagicLevel(nItemIndex, 1, random(211,216)) end},
		{szName = "Mộc nhân", tbProp = {6, 1, 2969,1,0,0}, nCount = 40, nExpiredTime = 10080, nBindState = -2},
	},
	[2] =
	{
		{szName = "Long Huyết Hoàn", tbProp = {6,1,2117,1,0,0}, nCount = 1, nRate =20, nExpiredTime = 10080, nBindState = -2},
		{szName = "Hải Long Châu", tbProp = {6,1,2115,1,0,0}, nCount = 1, nRate =20, nExpiredTime = 10080, nBindState = -2},
		{szName = "Lệnh Bài Thủy Tặc", tbProp = {6,1,2745,1,0,0}, nCount = 1, nRate =20, nExpiredTime = 10080, nBindState = -2},
		{szName = "Thiên Bảo Khố Lệnh", tbProp = {6,1,2813,1,0,0}, nCount = 1, nRate =20, nExpiredTime = 10080, nBindState = -2},
		{szName = "Viêm Đế Lệnh", tbProp = {6,1,1617,1,0,0}, nCount = 1, nRate =20, nExpiredTime = 10080, nBindState = -2},
	},
}

PhongVanLenhBai2011.tbWeekendAward = 
{
	[1] =
	{
		{szName = "Hoàng Kim ấn Cấp 3 (Cường hóa)", tbProp = {0,3207}, nRate = 17, nQuality = 1, nExpiredTime = 10080, nBindState = -2},
		{szName = "Hoàng Kim ấn Cấp 4 (Cường hóa)", tbProp = {0,3208}, nRate = 17, nQuality = 1, nExpiredTime = 10080, nBindState = -2},
		{szName = "Hoàng Kim ấn Cấp 5 (Cường hóa)", tbProp = {0,3209}, nRate = 16, nQuality = 1, nExpiredTime = 10080, nBindState = -2},
		{szName = "Hoàng Kim ấn Cấp 3 (Nhược hóa)", tbProp = {0,3217}, nRate = 17, nQuality = 1, nExpiredTime = 10080, nBindState = -2},
		{szName = "Hoàng Kim ấn Cấp 4 (Nhược hóa)", tbProp = {0,3218}, nRate = 17, nQuality = 1, nExpiredTime = 10080, nBindState = -2},
		{szName = "Hoàng Kim ấn Cấp 5 (Nhược hóa)", tbProp = {0,3219}, nRate = 16, nQuality = 1, nExpiredTime = 10080, nBindState = -2},
	},
	[2] =
	{
		{szName = "Quả Hoàng Kim", tbProp = {6, 1,907,1,0,0}, nCount = 1, nExpiredTime = 10080, nBindState = -2},
		{szName = "Hỗn Nguyên Linh Lộ", tbProp = {6, 1,2312,1,0,0}, nCount = 1, nExpiredTime = 10080, nBindState = -2},
		{szName = "Mảnh bản đồ sơn hà xã tắc (1000 mảnh)", tbProp = {6, 1,2514,1,0,0}, nCount = 1, nExpiredTime = 10080, nBindState = -2},
		{szName = "Mặt nạ Nguyên soái", tbProp = {0, 11,447,1,0,0}, nCount = 1, nExpiredTime = 10080, nBindState = -2},
	},
	[3] =
	{
		{szName = "Bạch Câu hoàn", tbProp = {6, 1, 74, 1, 0, 0}, nCount = 1, nExpiredTime = 10080, nRate = 34, nBindState = -2},
		{szName = "Đại Bạch Câu hoàn", tbProp = {6, 1, 130, 1, 0, 0}, nCount = 1, nExpiredTime = 10080, nRate = 33, nBindState = -2},
		{szName = "Bạch Câu Hoàn đặc biệt", tbProp = {6, 1, 1157, 1, 0, 0}, nCount = 1, nExpiredTime = 10080, nRate = 33, nBindState = -2},
	},
	[4] =
	{
		{szName = "Bạch Câu Hoàn kỹ năng", tbProp = {6, 1, 1372,1,0,0}, nRate = 34, nCount = 1, nExpiredTime = 10080, nBindState = -2},
		{szName = "Đại Bạch Câu hoàn (Kỹ năng) ", tbProp = {6, 1, 977,1,0,0}, nRate = 33, nCount = 1, nExpiredTime = 10080, nBindState = -2},
		{szName = "Bạch Câu Hoàn kỹ năng đặc biệt", tbProp = {6, 1, 1182,1,0,0}, nRate = 33, nCount = 1, nExpiredTime = 10080, nBindState = -2},
	},
	[5] =
	{
		{szName = "Tứ Hải Tiêu Diêu Đơn Lễ Hộp", tbProp = {6, 1, 2398,1,0,0}, nCount = 1, nRate = 34, nExpiredTime = 10080, nBindState = -2},
		{szName = "Cửu Thiên Vân Du Đơn Lễ Hộp", tbProp = {6, 1, 2400,1,0,0}, nCount = 1, nRate = 33, nExpiredTime = 10080, nBindState = -2},
		{szName = "Ngũ Châu Lăng Không Đơn Lễ Hộp", tbProp = {6, 1, 2399,1,0,0}, nCount = 1, nRate = 33, nExpiredTime = 10080, nBindState = -2},
	},
	[6] =
	{
		{szName = "Bách Niên Huy Hoàng quả", tbProp = {6, 1, 2269,1,0,0}, nCount = 1, nRate = 34, nExpiredTime = 10080, nBindState = -2},
		{szName = "Thiên Niên Huy Hoàng quả", tbProp = {6, 1, 2270,1,0,0}, nCount = 1, nRate = 33, nExpiredTime = 10080, nBindState = -2},
		{szName = "Vạn Niên Huy Hoàng quả", tbProp = {6, 1, 2271,1,0,0}, nCount = 1, nRate = 33, nExpiredTime = 10080, nBindState = -2},

	},
} 

function PhongVanLenhBai2011:ShowDialogDaily()
	--Kiểm tra nhập mã code Phong Van Lenh Bai
	--if tbPVLB_Check:IsNewPlayer() ~= 1 then
		--Talk(1, "", "Các hạ không đủ điều kiện tham gia chương trình.")
		--return
	--end
	local nDay = tonumber(date("%w"))
	local nTime =tonumber(GetLocalDate("%H%M"))
	local szTitle = "Phần thưởng hàng ngày"
	local tbOpt = {}
	
	if (nTime >= 0 and nTime <= 1400) then
		tinsert(tbOpt,  "Nhận phần thưởng hàng ngày/#PhongVanLenhBai2011:GetDailyAwardTimes1()")
	else
		tinsert(tbOpt,  "Nhận phần thưởng hàng ngày/#PhongVanLenhBai2011:GetDailyAwardTimes2()")
	end
	
	if (nDay == 5 or nDay == 6 or nDay == 0) then
		tinsert(tbOpt,  "Nhận phần thưởng cuối tuần/#PhongVanLenhBai2011:GetWeekendAward()")
	end
	tinsert(tbOpt,  "Không cần gì/#PhongVanLenhBai2011:Cancel()")
	
	Say(szTitle, getn(tbOpt), tbOpt)
end

function PhongVanLenhBai2011:GetDailyAwardTimes1()
	if PlayerFunLib:VnCheckInCity () ~= 1 then
		return
	end
	if (PlayerFunLib:CheckTransLifeCount(2,"Phải là nhân vật chuyển sinh lần 2 mới nhận được phần thưởng này","==") ~= 1) then
		return
	end
	
	 if (PlayerFunLib:CheckTaskDaily(self.TASK_DAILY_AWARD_TIMES1, 1, "Hôm nay đại hiệp đã nhận phần thưởng này rồi, ngày mai quay lại nhé!", "<") ~= 1)then
	 	return
	 end
	 
	local nGetAwardTimes = GetTask(self.TASK_COUNT_DAILY_AWARD_TIMES1)
	if (nGetAwardTimes >= 60) then
		Talk(1, "", "Phần thưởng này chỉ nhận được tối đa 60 lần!")
		return
	end
	
	if CalcFreeItemCellCount() < 59 then
		Talk(1, "", "Hành trang Đại hiệp không đủ 59 ô trống!")
		return
	end
	
	PlayerFunLib:AddTaskDaily(self.TASK_DAILY_AWARD_TIMES1, 1)
	SetTask(self.TASK_COUNT_DAILY_AWARD_TIMES1, nGetAwardTimes + 1)
	tbAwardTemplet:Give(self.tbAwardDaily1, 1, {"PhongVanLenhBai2011", "NhanThuongHangNgayLan1"})
	tbVngTransLog:Write("201109_EventPhongVanLenhBai/", 11, "NhanThuongHangNgayLan1", "N/A", 1)
end

function PhongVanLenhBai2011:GetDailyAwardTimes2()
	if PlayerFunLib:VnCheckInCity () ~= 1 then
		return
	end
	if (PlayerFunLib:CheckTransLifeCount(2,"Phải là nhân vật chuyển sinh lần 2 mới nhận được phần thưởng này","==") ~= 1) then
		return
	end
	
	 if (PlayerFunLib:CheckTaskDaily(self.TASK_DAILY_AWARD_TIMES2, 1, "Hôm nay đại hiệp đã nhận phần thưởng này rồi, ngày mai quay lại nhé!", "<") ~= 1)then
	 	return
	 end
	 
	local nGetAwardTimes = GetTask(self.TASK_COUNT_DAILY_AWARD_TIMES2)
	if (nGetAwardTimes >= 60) then
		Talk(1, "", "Phần thưởng này chỉ nhận được tối đa 60 lần!")
		return
	end
	
	if CalcFreeItemCellCount() < 59 then
		Talk(1, "", "Hành trang Đại hiệp không đủ 59 ô trống!")
		return
	end
	
	PlayerFunLib:AddTaskDaily(self.TASK_DAILY_AWARD_TIMES2, 1)
	SetTask(self.TASK_COUNT_DAILY_AWARD_TIMES2, nGetAwardTimes + 1)
	
	local _ , nTongID = GetTongName()
	if (nTongID > 0) then
		AddContribution(2000)
		Msg2Player("Bạn nhận được 2000 điểm cống hiến bang hội")
--		WriteLog(date("%Y%m%d %H%M%S").."\t".."PhongVanLenhBai2011"..GetAccount().."\t"..GetName().."\t".."Nhận thưởng được 2000 điểm cống hiến bang hội")
		tbLog:PlayerActionLog("PhongVanLenhBai", "NhanThuongHangNgayLan2", "2000 điểm cống hiến bang hội")
	end
	
	tbAwardTemplet:Give(self.tbAwardDaily2, 1, {"PhongVanLenhBai2011", "NhanThuongHangNgayLan2"})
	tbVngTransLog:Write("201109_EventPhongVanLenhBai/", 11, "NhanThuongHangNgayLan2", "N/A", 1)
end

function PhongVanLenhBai2011:GetWeekendAward()
	if PlayerFunLib:VnCheckInCity () ~= 1 then
		return
	end
	if (PlayerFunLib:CheckTransLifeCount(2,"Phải là nhân vật chuyển sinh lần 2 mới nhận được phần thưởng này","==") ~= 1) then
		return
	end
	
	if (PlayerFunLib:CheckTaskDaily(self.TASK_DAILY_WEEKEND_AWARD, 1, "Hôm nay đại hiệp đã nhận phần thưởng này rồi, ngày mai quay lại nhé!", "<") ~= 1)then
	 	return
	 end
	
	local nGetAwardTimes = GetTask(self.TASK_COUNT_WEEKEND_AWARD)
	if (nGetAwardTimes >= 60) then
		Talk(1, "", "Phần thưởng này chỉ nhận được tối đa 60 lần!")
		return
	end
	
	if CalcFreeItemCellCount() < 59 then
		Talk(1, "", "Hành trang Đại hiệp không đủ 59 ô trống!")
		return
	end
	
	PlayerFunLib:AddTaskDaily(self.TASK_DAILY_WEEKEND_AWARD, 1)
	SetTask(self.TASK_COUNT_WEEKEND_AWARD, nGetAwardTimes + 1)
	tbAwardTemplet:Give(self.tbWeekendAward, 1, {"PhongVanLenhBai", "NhanThuongCuoiTuan"})
	tbVngTransLog:Write("201109_EventPhongVanLenhBai/", 11, "NhanThuongCuoiTuan", "N/A", 1)
end

