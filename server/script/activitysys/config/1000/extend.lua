Include("\\script\\activitysys\\config\\1000\\head.lua")
Include("\\script\\lib\\log.lua")
-- [stripped post-SHXT] Include("\\script\\vng_lib\\taskweekly_lib.lua")
-- [stripped post-SHXT] Include("\\script\\vng_lib\\bittask_lib.lua")
Include("\\script\\lib\\awardtemplet.lua")

local nYellowDaisyMaxCount = 1000

local tbGiveDaisyTaskInfo =
{
	nTaskID = 2712,
	nStartBit = 1,
	nBitCount = 12,
	nMaxValue = 1000
}
local tbGourdUseTaskInfo =
{
	nTaskID = 2712,
	nStartBit = 13,
	nBitCount = 12,
	nMaxValue = 1000
}
--local tbSteelHeartWineUseTaskInfo =
--{
--	nTaskID = 2712,
--	nStartBit = 25,
--	nBitCount = 6,
--	nMaxValue = 5
--}
local tbGiveDaisy_AdditionalAward = {
	[500] = {szName = "Điểm kinh nghiệm", nExp=5000000},
	[1000] = {szName = "Điểm kinh nghiệm", nExp=10000000},
}
local tbUseGourd_AdditionalAward = {
	[50] = {szName = "Điểm kinh nghiệm", nExp=3000000},
	[100] = {szName = "Điểm kinh nghiệm", nExp=6000000},
	[200] = {szName = "Điểm kinh nghiệm", nExp=8000000},
	[300] = {szName = "Điểm kinh nghiệm", nExp=10000000},
	[400] = {szName = "Điểm kinh nghiệm", nExp=12000000},
	[500] = {szName = "Điểm kinh nghiệm", nExp=14000000},
	[600] = {szName = "Điểm kinh nghiệm", nExp=16000000},
	[700] = {szName = "Điểm kinh nghiệm", nExp=18000000},
	[800] = {szName = "Điểm kinh nghiệm", nExp=20000000},
	[900] = {szName = "Điểm kinh nghiệm", nExp=25000000},
	[1000] = {szName = "Điểm kinh nghiệm", nExp=30000000},
}
local tbUseWine_ExpAward = {
	[1] = {szName = "Điểm kinh nghiệm", nExp=2000000},
	[2] = {szName = "Điểm kinh nghiệm", nExp=3000000},
	[3] = {szName = "Điểm kinh nghiệm", nExp=4000000},
	[4] = {szName = "Điểm kinh nghiệm", nExp=5000000},
	[5] = {szName = "Điểm kinh nghiệm", nExp=6000000},
	[6] = {szName = "Điểm kinh nghiệm", nExp=6000000},
	[7] = {szName = "Điểm kinh nghiệm", nExp=7000000},
	[8] = {szName = "Điểm kinh nghiệm", nExp=8000000},
	[9] = {szName = "Điểm kinh nghiệm", nExp=9000000},
	[10] = {szName = "Điểm kinh nghiệm", nExp=10000000},
}

local tbUseWine_ItemAward = {
	{szName="Đồ Phổ Tử Mãng Hạng Liên",tbProp={6,1,2719,1,0,0},nCount=1,nRate=1},
	{szName="Đồ Phổ Tử Mãng Thượng Giới Chỉ",tbProp={6,1,2721,1,0,0},nCount=1,nRate=1},
	{szName="Đồ Phổ Tử Mãng Hạ Giới Chỉ",tbProp={6,1,2722,1,0,0},nCount=1,nRate=1},
	{szName="Đồ Phổ Tử Mãng Khí Giới",tbProp={6,1,2723,1,0,0},nCount=1,nRate=0.5},
	{szName="Tử Mãng Lệnh",tbProp={6,1,2350,1,0,0},nCount=1,nRate=0.5},
	{szName="Phi phong Kinh Lôi (Dịch chuyển tức thời)",tbProp={0,3470},nCount=1,nRate=0.5,nQuality = 1,nExpiredTime=20160,},
	{szName="Phi phong Kinh Lôi (Xác suất hóa giải sát thương)",tbProp={0,3471},nCount=1,nRate=0.5,nQuality = 1,nExpiredTime=20160,},
	{szName="Phi phong Kinh Lôi ( Trọng kích )",tbProp={0,3472},nCount=1,nRate=0.5,nQuality = 1,nExpiredTime=20160,},
	{szName="Hoàng Kim ấn (Cường hóa)",tbProp={0,3210},nCount=1,nRate=0.5,nQuality = 1,nExpiredTime=20160,},
	{szName="Hoàng Kim ấn (Nhược hóa)",tbProp={0,3220},nCount=1,nRate=0.5,nQuality = 1,nExpiredTime=20160,},
	{szName = "Sử dụng Thiết Tâm tửu không may mắn",
		pFun = function (nItemCount, szLogTitle)
			Msg2Player("Lần này không may mắn, ta phải thử thêm lần nữa")
		end,
		nRate = 93.5,
	}
}
local tbUseGourd_ItemAward = {
	{szName="Đồ Phổ Tử Mãng Khôi",tbProp={6,1,2714,1,0,0},nCount=1,nRate=0.3},
	{szName="Đồ Phổ Tử Mãng Y",tbProp={6,1,2715,1,0,0},nCount=1,nRate=0.3},
	{szName="Đồ Phổ Tử Mãng Yêu Đái",tbProp={6,1,2717,1,0,0},nCount=1,nRate=0.3},
	{szName="Đồ Phổ Tử Mãng Hộ Uyển",tbProp={6,1,2718,1,0,0},nCount=1,nRate=0.3},
	{szName="Đồ Phổ Tử Mãng Bội",tbProp={6,1,2720,1,0,0},nCount=1,nRate=0.3},
	{szName="Đồ Phổ Tử Mãng Hài",tbProp={6,1,2716,1,0,0},nCount=1,nRate=0.3},
	{szName="Đồ Phổ Tử Mãng Hạng Liên",tbProp={6,1,2719,1,0,0},nCount=1,nRate=0.1},
	{szName="Đồ Phổ Tử Mãng Thượng Giới Chỉ",tbProp={6,1,2721,1,0,0},nCount=1,nRate=0.1},
	{szName="Đồ Phổ Tử Mãng Hạ Giới Chỉ",tbProp={6,1,2722,1,0,0},nCount=1,nRate=0.1},
	{szName="Đồ Phổ Tử Mãng Khí Giới",tbProp={6,1,2723,1,0,0},nCount=1,nRate=0.1},
	{szName="Huyền Viên Lệnh",tbProp={6,1,2351,1,0,0},nCount=1,nRate=0.3},
	{szName="Tử Mãng Lệnh",tbProp={6,1,2350,1,0,0},nCount=1,nRate=0.1},
	{szName="Lệnh Bài Thủy Tặc",tbProp={6,1,2745,1,0,0},nCount=1,nRate=1,nExpiredTime=20160},
	{szName="Quả Hoàng Kim",tbProp={6,1,907,1,0,0},nCount=1,nRate=1, nExpiredTime = 10080},
	{szName="Sát Thủ Giản lễ hộp",tbProp={6,1,2339,1,0,0},nCount=1,nRate=1,nExpiredTime=20160},
	{szName="Mạc Bắc Truyền Tống Lệnh",tbProp={6,1,1448,1,0,0},nCount=1,nRate=1,nExpiredTime=20160},
	{szName="Hải long châu",tbProp={6,1,2115,1,0,0},nCount=1,nRate=1,nExpiredTime=20160},
	{szName="Huyền Thiên Cẩm Nang",tbProp={6,1,2355,1,0,0},nCount=1,nRate=1,nExpiredTime=20160},
	{szName="Long Huyết Hoàn",tbProp={6,1,2117,1,0,0},nCount=1,nRate=1,nExpiredTime=20160},
	{szName="Ngọc Quán",tbProp={6,1,2311,1,0,0},nCount=1,nRate=1},
	{szName="Hỗn Nguyên Linh Lộ",tbProp={6,1,2312,1,0,0},nCount=1,nRate=1},
	{szName="Hồng bao Sum vầy",tbProp={6,1,2104,1,0,0},nCount=1,nRate=0.1},
	{szName="Hồng bao An khang",tbProp={6,1,2105,1,0,0},nCount=1,nRate=0.1},
	{szName="Ngũ Hành Kỳ Thạch",tbProp={6,1,2125,1,0,0},nCount=1,nRate=41.6},
	{szName="Phi tốc hoàn lễ bao",tbProp={6,1,2520,1,0,0},nCount=1,nRate=10,nExpiredTime=20160},
	{szName="Đại lực hoàn lễ bao",tbProp={6,1,2517,1,0,0},nCount=1,nRate=10,nExpiredTime=20160},
	{szName="Ngọc Trùng Luyện",tbProp={6,1,30104,1,0,0},nCount=1,nRate=0.5},
	{szName="Phi phong Lăng Vân",tbProp={0,3465},nCount=1,nRate=0.4,nQuality = 1,nExpiredTime=20160,},
	{szName="Phi phong Tuyệt Thế",tbProp={0,3466},nCount=1,nRate=0.3,nQuality = 1,nExpiredTime=20160,},
	{szName="Phi phong cấp Phá Quân ( dịch chuyển tức thời )",tbProp={0,3467},nCount=1,nRate=0.2,nQuality = 1,nExpiredTime=20160,},
	{szName="Phi phong Ngao tuyết (Dịch chuyển tức thời)",tbProp={0,3468},nCount=1,nRate=0.1,nQuality = 1,nExpiredTime=20160,},
	{szName="Phi phong Ngạo Tuyết (Xác suất hóa giải sát thương)",tbProp={0,3469},nCount=1,nRate=0.1,nQuality = 1,nExpiredTime=20160,},
	{szName = "Điểm Kinh Nghiệm", nExp=7000000, nRate = 25},
}

function pActivity:VngCheckWeeklyTaskCount(nTaskID, nValue, strComparison, strFailMessage)
	local nResult = dostring("return "..%VngTaskWeekly:GetWeeklyCount(nTaskID)..strComparison..nValue)
	if not nResult then
		Talk(1, "", strFailMessage)
		return nil
	end
	return 1
end

function pActivity:VngAddWeeklyTaskCount(nTaskID, nValue)
	%VngTaskWeekly:AddWeeklyCount(nTaskID, nValue)
end

function pActivity:VngGiveDaisyLimit(nCount)
	if %tbVNG_BitTask_Lib:isMaxBitTaskValue(%tbGiveDaisyTaskInfo) == 1 then
		Talk(1, "", "Ngươi tặng ta nhiều hoa rồi, số hoa này xin hãy nhận lại.")
		return nil
	end
	local nTaskVal = %tbVNG_BitTask_Lib:getBitTask(%tbGiveDaisyTaskInfo)
	if (nTaskVal + nCount) > %nYellowDaisyMaxCount then
		Msg2Player(format("Số lượng vượt quá giới hạn, ngươi chỉ có thể tặng <color=yellow>%d <color>hoa cúc nữa.", %nYellowDaisyMaxCount - nTaskVal))
		return nil
	end
	return 1
end

function pActivity:VngGiveDaisy(nCount)
	local tbAward = {szName = "Điểm kinh nghiệm", nExp=1000000}
	for i = 1, nCount do
		%tbVNG_BitTask_Lib:addTask(%tbGiveDaisyTaskInfo, 1)
		tbAwardTemplet:Give(tbAward, 1, {"Event_MungPBM", "NopHoaCucVang"})
		
		--phần thưởng thêm khi nộp đủ 500, 1000 hoa cúc
		local nTaskVal = %tbVNG_BitTask_Lib:getBitTask(%tbGiveDaisyTaskInfo)
		if %tbGiveDaisy_AdditionalAward[nTaskVal] then
			local tbTempAward = %tbGiveDaisy_AdditionalAward[nTaskVal]
			tbAwardTemplet:Give(tbTempAward, 1, {"Event_MungPBM", format("Nop%dlanvatphamHoaCucVang", nTaskVal)})
		end
	end
end

function pActivity:VngGourdUseLimit()
	if %tbVNG_BitTask_Lib:isMaxBitTaskValue(%tbGourdUseTaskInfo) == 1 then
		Talk(1, "", "Sử dụng vật phẩm đã đạt đến giới hạn, không thể sử dụng thêm")
		return nil
	end
	return 1
end

function pActivity:VngUseGourd()
	local tbAward = {szName = "Điểm kinh nghiệm", nExp=7000000}
	%tbVNG_BitTask_Lib:addTask(%tbGourdUseTaskInfo, 1)	
	tbAwardTemplet:Give(tbAward, 1, {"Event_MungPBM", "SudungvatphamBinhHoLoPhongVanNhanPhanThuong"})
	--Phần thưởng item
	tbAwardTemplet:Give(%tbUseGourd_ItemAward, 1, {"Event_MungPBM", "SudungvatphamBinhHoLoPhongVanNhanPhanThuong"})
	--phần thưởng khi sử dụng vật phẩm đạt mốc
	local nTaskVal = %tbVNG_BitTask_Lib:getBitTask(%tbGourdUseTaskInfo)
		if %tbUseGourd_AdditionalAward[nTaskVal] then
			local tbTempAward = %tbUseGourd_AdditionalAward[nTaskVal]
			tbAwardTemplet:Give(tbTempAward, 1, {"Event_MungPBM", format("SuDung%dlanVatPhamBinhHoLoPhongVanPhongVan", nTaskVal)})
		end
end

function pActivity:VngUseSteelHeartWine()
	local nDailyCount = PlayerFunLib:GetTaskDailyCount(2711)	
	local tbAward = %tbUseWine_ExpAward[nDailyCount]
	if tbAward then
		tbAwardTemplet:Give(tbAward, 1, {"Event_MungPBM", "SudungvatphamPhongVanThietTamTuuNhanPhanThuong"})
	end
	tbAwardTemplet:Give(%tbUseWine_ItemAward, 1, {"Event_MungPBM", "SudungvatphamPhongVanThietTamTuuNhanPhanThuong"})	
end

function pActivity:VngCheckWeeklyFeatureMatchCount(nTaskID1, nTaskID2, nTaskID3)
	local nTongKim = %VngTaskWeekly:GetWeeklyCount(nTaskID1)
	local nVuotAi = %VngTaskWeekly:GetWeeklyCount(nTaskID2)
	local nViemDe = %VngTaskWeekly:GetWeeklyCount(nTaskID3)
	local strTittle = format("Tuần này các hạ đã hoàn thành:\n<color=yellow>\t\t\t%-6d<color> trận Tống Kim\n<color=yellow>\t\t\t%-6d<color> lần Vượt ải\n<color=yellow>\t\t\t%-6d<color> lần vượt ải Viêm Đế", nTongKim, nVuotAi, nViemDe)	
	Say(strTittle, 1, "Đóng/OnCancel")
end

function OnCancel()
end