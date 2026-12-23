Include("\\script\\activitysys\\config\\1003\\head.lua")
Include("\\script\\lib\\log.lua")
-- [stripped post-SHXT] Include("\\script\\vng_lib\\bittask_lib.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\activitysys\\config\\1003\\variables.lua")

local tbUseTTHT_AdditionalAward = {
	[20] = {szName = "Điểm kinh nghiệm", nExp=2000000},
	[40] = {szName = "Điểm kinh nghiệm", nExp=4000000},
	[60] = {szName = "Điểm kinh nghiệm", nExp=6000000},
	[80] = {szName = "Điểm kinh nghiệm", nExp=8000000},
	[100] = {szName = "Điểm kinh nghiệm", nExp=10000000},
	[200] = {szName = "Điểm kinh nghiệm", nExp=12000000},
	[300] = {szName = "Điểm kinh nghiệm", nExp=14000000},
	[400] = {szName = "Điểm kinh nghiệm", nExp=16000000},
	[500] = {szName = "Điểm kinh nghiệm", nExp=18000000},
	[600] = {szName = "Điểm kinh nghiệm", nExp=20000000},
	[700] = {szName = "Điểm kinh nghiệm", nExp=20000000},
	[800] = {szName = "Điểm kinh nghiệm", nExp=20000000},
	[900] = {szName = "Điểm kinh nghiệm", nExp=20000000},
	[1000] = {szName = "Điểm kinh nghiệm", nExp=20000000},
	[1100] = {szName = "Điểm kinh nghiệm", nExp=25000000},
	[1200] = {szName = "Điểm kinh nghiệm", nExp=25000000},
	[1300] = {szName = "Điểm kinh nghiệm", nExp=25000000},
}

local tbUseTTHT_ItemAward = {
	{szName="Ngũ Hành Kỳ Thạch",tbProp={6,1,2125,1,0,0},nCount=1,nRate=26.35},
	{szName="Đồ Phổ Tử Mãng Khôi",tbProp={6,1,2714,1,0,0},nCount=1,nRate=0.3},
	{szName="Đồ Phổ Tử Mãng Y",tbProp={6,1,2715,1,0,0},nCount=1,nRate=0.3},
	{szName="Đồ Phổ Tử Mãng Yêu Đái",tbProp={6,1,2717,1,0,0},nCount=1,nRate=0.3},
	{szName="Đồ Phổ Tử Mãng Hộ Uyển",tbProp={6,1,2718,1,0,0},nCount=1,nRate=0.3},
	{szName="Đồ Phổ Tử Mãng Bội",tbProp={6,1,2720,1,0,0},nCount=1,nRate=0.3},
	{szName="Đồ Phổ Tử Mãng Hài",tbProp={6,1,2716,1,0,0},nCount=1,nRate=0.3},
	{szName="Đồ Phổ Tử Mãng Hạng Liên",tbProp={6,1,2719,1,0,0},nCount=1,nRate=0.3},
	{szName="Đồ Phổ Tử Mãng Thượng Giới Chỉ",tbProp={6,1,2721,1,0,0},nCount=1,nRate=0.15},
	{szName="Đồ Phổ Tử Mãng Hạ Giới Chỉ",tbProp={6,1,2722,1,0,0},nCount=1,nRate=0.15},
	{szName="Đồ Phổ Tử Mãng Khí Giới",tbProp={6,1,2723,1,0,0},nCount=1,nRate=0.15},
	{szName="Càn Khôn Song Tuyệt Bội",tbProp={6,1,2219,1,0,0},nCount=1,nRate=0.1,nExpiredTime=43200},
	{szName="Tử Mãng Lệnh",tbProp={6,1,2350,1,0,0},nCount=1,nRate=0.1},
	{szName="Hỗn Nguyên Linh Lộ",tbProp={6,1,2312,1,0,0},nCount=1,nRate=0.4},
	{szName="Thần Hành Phù",tbProp={6,1,1266,1,0,0},nCount=1,nRate=0.1,nExpiredTime=43200},
	{szName="Hồi thiên tái tạo lễ bao",tbProp={6,1,2527,1,0,0},nCount=1,nRate=1,nExpiredTime=20160},
	{szName="Bắc Đẩu truyền công thuật",tbProp={6,1,1672,1,0,0},nCount=1,nRate=0.3},
	{szName="Tiên Thảo Lộ đặc biệt",tbProp={6,1,1181,1,0,0},nCount=1,nRate=3},
	{szName="Thiên tinh bạch câu hoàn",tbProp={6,1,2183,1,0,0},nCount=1,nRate=0.3,nExpiredTime=20160},
	{szName="Bạch Câu Hoàn đặc biệt",tbProp={6,1,1157,1,0,0},nCount=1,nRate=0.3,nExpiredTime=20160},
	{szName="Sát Thủ Giản lễ hộp",tbProp={6,1,2339,1,0,0},nCount=1,nRate=0.5,nExpiredTime=20160},
	{szName="Phi tốc hoàn lễ bao",tbProp={6,1,2520,1,0,0},nCount=1,nRate=5,nExpiredTime=43200},
	{szName="Đại lực hoàn lễ bao",tbProp={6,1,2517,1,0,0},nCount=1,nRate=5,nExpiredTime=43200},
	{szName="Hải long châu",tbProp={6,1,2115,1,0,0},nCount=1,nRate=0.5,nExpiredTime=20160},
	{szName="Viêm Đế Lệnh",tbProp={6,1,1617,1,0,0},nCount=1,nRate=0.5,nExpiredTime=20160},
	{szName="Tống Kim Chiêu Binh Lễ Bao",tbProp={6,1,30084,1,0,0},nCount=1,nRate=0.5,nExpiredTime=20160},
	{szName = "Điểm Kinh Nghiệm", nExp=25000000,nRate=1},
	{szName = "Điểm Kinh Nghiệm", nExp=20000000,nRate=2},
	{szName = "Điểm Kinh Nghiệm", nExp=15000000,nRate=3},
	{szName = "Điểm Kinh Nghiệm", nExp=10000000,nRate=10},
	{szName = "Điểm Kinh Nghiệm", nExp=6000000,nRate=25},
	{szName="Dị Dung Bí Thuật",tbProp={6,1,2951,1,0,0},nCount=1,nRate=0.5,nExpiredTime=20160},
	{szName="Kích Công Trợ Lực Hoàn",tbProp={6,1,2952,1,0,0},nCount=1,nRate=1,nExpiredTime=20160},
	{szName="Âm Dương Hoạt Huyết Đơn",tbProp={6,1,2953,1,0,0},nCount=1,nRate=1,nExpiredTime=20160},
	{szName="Hoàn Hồn Đơn",tbProp={6,1,2837,1,0,0},nCount=1,nRate=5},
	{szName="Tiêu Diêu Tán",tbProp={6,1,2831,1,0,0},nCount=1,nRate=5},
}

function pActivity:InitNpc()
	local tbNpcPos = {
		[1] = 
		{
			{176,1441,3277},			
		},		
	}
	local tbNpc = {
		[1] = {
			szName = "Mục Kiều Liên", 
			nLevel = 95,
			nNpcId = 342,
			nIsboss = 0,
			szScriptPath = "\\script\\activitysys\\npcdailog.lua",
			},		
	}
	for i=1,getn(tbNpc) do
		for j = 1, getn(tbNpcPos[i]) do
			local nMapId, nPosX, nPosY = unpack(tbNpcPos[i][j])
			basemission_CallNpc(tbNpc[i], nMapId, nPosX * 32, nPosY * 32)	
		end
	end
end

function pActivity:GiveRedRoseBud(nCount)
	local tbAward = {szName="Cửu Tiên Ngự Yến",tbProp={6,1,30128,1,0,0},nCount=1,nExpiredTime=%nItemExpiredTime}
	for i = 1, nCount do
		--phần thưởng kinh nghiệm
		if %tbVNG_BitTask_Lib:isMaxBitTaskValue(%tbGiveRedRoseBudLimit) ~= 1 then
			%tbVNG_BitTask_Lib:addTask(%tbGiveRedRoseBudLimit, 1)
			tbAwardTemplet:Give({szName = "Điểm kinh nghiệm", nExp=1000000}, 1, {"EventVuLanBaoHieu", "DoiNuHoaHongDoNhanKinhNghiem"})
		end		
		tbAwardTemplet:Give(tbAward, 1, {"EventVuLanBaoHieu", "DoiNuHoaHongDoNhanVatPham"})
		tbVngTransLog:Write(%strTranLogFolder, %nPromotionID, "Doi1NuHoaHongDo", "1 Cửu Tiên Ngự Yến", 1)
	end
end

function pActivity:CheckGiveRedRoseLimit(nCount)
	if %tbVNG_BitTask_Lib:isMaxBitTaskValue(%tbGiveRedRoseLimit) == 1 then
		Talk(1, "", "Ngươi tặng ta nhiều hoa rồi, số hoa này xin hãy nhận lại.")
		return nil
	end
	local nTaskVal = %tbVNG_BitTask_Lib:getBitTask(%tbGiveRedRoseLimit)
	if (nTaskVal + nCount) > %nRedRoseMaxCount then
		Msg2Player(format("Số lượng vượt quá giới hạn, ngươi chỉ có thể tặng <color=yellow>%d <color>Hoa Hồng Đỏ nữa.", %nRedRoseMaxCount - nTaskVal))
		return nil
	end
	return 1
end

function pActivity:GiveRedRose(nCount)
	local tbAward = {szName = "Điểm kinh nghiệm", nExp=500000}
	for i = 1, nCount do
		if %tbVNG_BitTask_Lib:isMaxBitTaskValue(%tbGiveRedRoseLimit) == 1 then
			return nil
		end
		%tbVNG_BitTask_Lib:addTask(%tbGiveRedRoseLimit, 1)
		tbAwardTemplet:Give(tbAward, 1, {"EventVuLanBaoHieu", "TangHoaHongDo"})		
		tbVngTransLog:Write(%strTranLogFolder, %nPromotionID, "TangHoaHongDo", "500000 điểm kinh nghiệm", 1)
	end
end

function pActivity:TTHT_Limit()
	if %tbVNG_BitTask_Lib:isMaxBitTaskValue(%tbUseTTHTLimit) == 1 then
		Talk(1, "", "Sử dụng vật phẩm đã đạt đến giới hạn, không thể sử dụng thêm")
		return nil
	end
	return 1
end

function pActivity:Use_TTHT()
	local tbExpAward = {szName = "Điểm kinh nghiệm", nExp=5000000}
	%tbVNG_BitTask_Lib:addTask(%tbUseTTHTLimit, 1)	
	tbAwardTemplet:Give(tbExpAward, 1, {"EventVuLanBaoHieu", "SuDungThuyTuuHoTienNhanKinhNghiem"})
	--Phần thưởng item
	local tbTranslog = {strFolder = %strTranLogFolder, nPromID = %nPromotionID, nResult = 1}
	tbAwardTemplet:Give(%tbUseTTHT_ItemAward, 1, {"EventVuLanBaoHieu", "SuDungThuyTuuHoTienNhanVatPham", tbTranslog})
	--phần thưởng khi sử dụng vật phẩm đạt mốc
	local nTaskVal = %tbVNG_BitTask_Lib:getBitTask(%tbUseTTHTLimit)
		if %tbUseTTHT_AdditionalAward[nTaskVal] then
			local tbTempAward = %tbUseTTHT_AdditionalAward[nTaskVal]
			tbAwardTemplet:Give(tbTempAward, 1, {"EventVuLanBaoHieu", format("SuDung%dlanVatPhamThuyTuuHoTien", nTaskVal)})
		end
end

function pActivity:GiveCuuTienLimit(nCount)
	local nTaskVal = PlayerFunLib:GetTaskDailyCount(%TSK_GIVE_CUU_TIEN_NGU_YEN_DAILY)
	if not nTaskVal then
		return nil
	end
	if (nTaskVal + nCount) > %nGive_Cuu_Tien_Daily_Max_Count then
		Msg2Player(format("Số lượng vượt quá giới hạn, ngươi chỉ có thể tặng <color=yellow>%d <color>Cửu Tiên Ngự Yến nữa.", %nGive_Cuu_Tien_Daily_Max_Count - nTaskVal))
		return nil
	end
	return 1
end

function pActivity:GiveCuuTien(nCount)		
	local tbAward = {szName = "Điểm kinh nghiệm", nExp=1000000}
	PlayerFunLib:AddTaskDaily(%TSK_GIVE_CUU_TIEN_NGU_YEN_DAILY, nCount)
	for i = 1, nCount do		
		tbAwardTemplet:Give(tbAward, 1, {"EventVuLanBaoHieu", "TangCuuTienNguYen"})
		tbVngTransLog:Write(%strTranLogFolder, %nPromotionID, "TangCuuTienNguYen", "1000000 điểm kinh nghiệm", 1)
	end
	return 1
end