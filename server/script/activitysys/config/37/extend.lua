Include("\\script\\activitysys\\config\\37\\head.lua")
Include("\\script\\activitysys\\config\\37\\variables.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\log.lua")


function pActivity:AddInitNpc()
	local tbNpcPos = {
		[1] = {176,1566,2944,},
		[2] = {78,1572,3232,},
		[3] = {162,1588,3145,},
	}
	local tbNpc = {	
			szName = "Ông Già Noel", 
			nLevel = 95,
			nNpcId = 1880,
			nIsboss = 0,
			szScriptPath = "\\script\\activitysys\\npcdailog.lua",
	}
	for i=1,getn(tbNpcPos) do
		local nMapId, nPosX, nPosY = unpack(tbNpcPos[i])
		basemission_CallNpc(tbNpc, nMapId, nPosX * 32, nPosY * 32)	
	end
end

function pActivity:YDBZ_GiveStar(YDBZ_mission_match, nTeam)
	local pidx,nj
	local tbPlayer = {}
	local nPlayerCount = 0
	local nOldPlayer = PlayerIndex
	
	for nj = 1, 10 do
		idx , pidx = GetNextPlayer(YDBZ_mission_match, idx, nTeam )
		if pidx > 0 then
			PlayerIndex = pidx
			if PlayerFunLib:CheckTotalLevel(150, "", ">=") == 1 then
				nPlayerCount = nPlayerCount + 1
				tbPlayer[nPlayerCount] = {pidx, 1}
			end
		end
		
		if idx == 0 then
			break;
		end
	end 
	
	for nj = 1, nPlayerCount do
		CallPlayerFunction(tbPlayer[nj][1], PlayerFunLib.GetItem, PlayerFunLib, ITEM_XMAS_STAR, 1, EVENT_LOG_TITLE, "YDBZ_GiveStar")
	end	
end

-- 上线领取裤子
function pActivity:GiveXmasTrousers()
	local nDate = self:GetTask(TSK_LAST_ONLINEDATA)
	local nNowDate = tonumber(GetLocalDate("%Y%m%d"))
	local nHour = 0
	local nCurrentOnLineTime = 0
	local nLastOnLineTime = 0
	local nCount = 0
	if nDate == nNowDate then	-- 最近一次记录的时间和领取时间是同一天
		nLastOnLineTime = self:GetTask(TSK_LAST_ONLINETIME)
		nCurrentOnLineTime = GetGameTime()
		-- 根据时间差可获得的圣诞裤子的个数
		nHour = floor((nCurrentOnLineTime - nLastOnLineTime) / 60 / 60)
		nCurrentOnLineTime = nLastOnLineTime + nHour * 60 * 60
	else -- 最近一次记录时间和领取的时候不是同一天
		local nCurrentH = tonumber(GetLocalDate("%H"))
		local nCurrentM = tonumber(GetLocalDate("%M"))
		local nCurrentS = tonumber(GetLocalDate("%S"))
		nHour = nCurrentH 
		nCurrentOnLineTime = GetGameTime() - nCurrentM * 60 - nCurrentS
	end
	
	nCount = nHour * 10
	if nCount <= 0 then
		Msg2Player("Khoảng cách nhận lần trước, thời gian trên mạng của ngươi chưa đủ 1 giờ, không thể nhận")
		return 
	end
	local nMaxCount = 50 -  self:GetTaskDaily(TSK_XMAS_TROUSERS_DAILY)
	nMaxCount = min(nMaxCount, nCount)
	if nMaxCount <= 0 then
		Msg2Player("Hôm nay ngươi không thể nhận nữa, ngày mai hãy quay lại.")
		return 
	end
	
	if PlayerFunLib:CheckFreeBagCell(1,"default") ~= 1 then
		return
	end
	
	-- 更新领取的时间
	self:SetTask(TSK_LAST_ONLINETIME,nCurrentOnLineTime)
	self:SetTask(TSK_LAST_ONLINEDATA,nNowDate)

	PlayerFunLib:GetItem(ITEM_XMAS_TROUSERS,nMaxCount, EVENT_LOG_TITLE, "GiveXmasTrousers")
	--Hoạt động 3 - modified by DinhHQ - 20111215
	local tbPumpkinPie = {szName="Bánh bí đỏ",tbProp={6,1,30166,1,0,0},nExpiredTime=20120101,}
	PlayerFunLib:GetItem(tbPumpkinPie,floor(nMaxCount/10)*40, EVENT_LOG_TITLE, "GivePumpkinPie")
	self:AddTaskDaily(TSK_XMAS_TROUSERS_DAILY, nMaxCount)
end


function pActivity:CheckRandom(nSuccess, szFailLog)
	local rcur=random(1,100)
	if rcur <= nSuccess then
		return 1
	else
		Msg2Player("Thật đáng tiếc, lần hợp thành này đã thất bại, xin hãy thử lại!")
		szFailLog = szFailLog or ""
		%tbLog:PlayerActionLog(szFailLog, EVENT_LOG_TITLE)
		return 0
	end
end

-- 合成圣诞礼盒
function pActivity:ComposeXmasGift(nCount)
	for i=1,nCount do
		local nSuccess = 70
		if self:CheckRandom(nSuccess,"GhepHopQuaNoelThatBai") == 1 then
			PlayerFunLib:GetItem({szName = "Hộp quà giáng sinh", tbProp={6,1,3080,1,0,0},nExpiredTime=20120101,},1, EVENT_LOG_TITLE, "GhepHopQuaNoelThanhCong")
		end
	end
end

-- 合成圣诞老人（小）
function pActivity:ComposeXmasPerson_S(nCount)
	for i=1,nCount do
	--Change request Event Noel - Modified by DinhHQ - 20111129
		local nSuccess = 70
		if self:CheckRandom(nSuccess, "GhepNguoiTuyet(nho)ThatBai") == 1 then
			PlayerFunLib:GetItem({szName = "Ông Già Noel (nhỏ)", tbProp={6,1,3077,1,0,0},nExpiredTime=20120101,},1, EVENT_LOG_TITLE, "GhepNguoiTuyet(nho)ThanhCong")
		end
	end
end

function pActivity:GiveItemAward(tbAward, tbComposeLog, szLogAction, nTaskId)
	tbAwardTemplet:Give(tbAward, 1 , {EVENT_LOG_TITLE, szLogAction})
	local nCount = self:GetTask(nTaskId) + 1
	self:SetTask(nTaskId, nCount)
	if tbComposeLog[nCount] then
		tbLog:PlayerActionLog(tbComposeLog[nCount], EVENT_LOG_TITLE)
	end
end

function pActivity:UseXmasPerson_S()
	local tbAward = 
	{
		[1]={nExp=2000000,},
	}
	local tbUseLog = {
		[500] = "SuDung500LanNguoiTuyet(nho)",
		[1000] = "SuDung1000LanNguoiTuyet(nho)",
		}

	self:GiveItemAward(tbAward, tbUseLog, "UseXmasPerson_S", TSK_XMAS_PERSON_S_LIMIT)
end

function pActivity:UseXmasPerson_M()
	local tbAward = 
	{
		[1]={szName="Huyền Tinh Khoáng Thạch ",tbProp={6,1,147,1,0,0},},
		[2]={nExp_tl=1,},
	}
	local tbUseLog = {
		[50] = "SuDung50LanNguoiTuyet(trung)",
		[100] = "SuDung100LanNguoiTuyet(trung)",
		[150] = "SuDung150LanNguoiTuyet(trung)",
		[200] = "SuDung200LanNguoiTuyet(trung)",
		}
	
	self:GiveItemAward(tbAward, tbUseLog, "SuDungNguoiTuyet(trung)NhanVatPham", TSK_XMAS_PERSON_M_LIMIT)
end

function pActivity:UseXmasPerson_L()
	local tbAward = 
	{
		[1]={nExp=10e6,},
		[2]={
			{szName="Kim Ô Lệnh",tbProp={6,1,2349,1,0,0},nCount=1,nRate=0.04},
			{szName="Kim Ô Kim Bài",tbProp={6,1,3001,1,0,0},nCount=1,nRate=0.3},
			{szName="Đồ Phổ Kim Ô Khôi",tbProp={6,1,2982,1,0,0},nCount=1,nRate=0.2},
			{szName="Đồ Phổ Kim Ô Y",tbProp={6,1,2983,1,0,0},nCount=1,nRate=0.2},
			{szName="Đồ Phổ Kim Ô Hài",tbProp={6,1,2984,1,0,0},nCount=1,nRate=0.2},
			{szName="Đồ Phổ Kim Ô Yêu Đái",tbProp={6,1,2985,1,0,0},nCount=1,nRate=0.2},
			{szName="Đồ Phổ Kim Ô Hộ Uyển",tbProp={6,1,2986,1,0,0},nCount=1,nRate=0.1},
			{szName="Đồ Phổ Kim Ô Hạng Liên",tbProp={6,1,2987,1,0,0},nCount=1,nRate=0.2},
			{szName="Đồ Phổ Kim Ô Bội",tbProp={6,1,2988,1,0,0},nCount=1,nRate=0.2},
			{szName="Đồ Phổ Kim Ô Thượng Giới",tbProp={6,1,2989,1,0,0},nCount=1,nRate=0.1},
			{szName="Đồ Phổ Kim Ô Hạ Giới",tbProp={6,1,2990,1,0,0},nCount=1,nRate=0.1},
			{szName="Đồ Phổ Kim Ô Khí Giới",tbProp={6,1,2991,1,0,0},nCount=1,nRate=0.05},
			{szName="Kim Hoa Chi Bảo",tbProp={6,1,3002,1,0,0},nCount=1,nRate=0.2},
			{szName="Phỉ Thúy Chi Bảo",tbProp={6,1,3003,1,0,0},nCount=1,nRate=0.1},
			{szName="Phong Vân Chi Bảo",tbProp={6,1,3004,1,0,0},nCount=1,nRate=0.02},
			{szName="Hồng bao An khang",tbProp={6,1,2105,1,0,0},nCount=1,nRate=0.1},
			{szName="Hồng bao Sum vầy",tbProp={6,1,2104,1,0,0},nCount=1,nRate=0.1},
			{szName="Tống Kim Chiêu Binh Lệnh",tbProp={6,1,30083,1,0,0},nCount=2,nRate=2},
			{szName="Hỗn Nguyên Linh Lộ",tbProp={6,1,2312,1,0,0},nCount=1,nRate=2},
			{szName="Hải long châu",tbProp={6,1,2115,1,0,0},nCount=1,nRate=2},
			{szName="Hồi thiên tái tạo lễ bao",tbProp={6,1,2527,1,0,0},nCount=1,nRate=2},
			{szName="Hoàng Kim ấn (Cường hóa)",tbProp={0,3211},nCount=1,nRate=0.1,nQuality = 1,nExpiredTime=10080,},
			{szName="Hoàng Kim ấn (Nhược hóa)",tbProp={0,3221},nCount=1,nRate=0.1,nQuality = 1,nExpiredTime=10080,},
			{szName="Càn Khôn Song Tuyệt Bội",tbProp={6,1,2219,1,0,0},nCount=1,nRate=0.1,nExpiredTime=43200},
			{szName="Đại lực hoàn lễ bao",tbProp={6,1,2517,1,0,0},nCount=1,nRate=2,nExpiredTime=43200},
			{szName="Phi tốc hoàn lễ bao",tbProp={6,1,2520,1,0,0},nCount=1,nRate=2,nExpiredTime=43200},
			{szName="Ngũ Hành Kỳ Thạch",tbProp={6,1,2125,1,0,0},nCount=1,nRate=20},
			{szName="Sát Thủ Giản lễ hộp",tbProp={6,1,2339,1,0,0},nCount=1,nRate=2},
			{szName="Càn Khôn Tạo Hóa Đan (đại) ",tbProp={6,1,215,1,0,0},nCount=5,nRate=3},
			{szName="Tử Mãng Chi Bảo (Nón)",tbProp={6,1,30140,1,0,0},nCount=1,nRate=0.1,tbParam={1,0,0,0,0,0}},
			{szName="Tử Mãng Chi Bảo (áo)",tbProp={6,1,30140,1,0,0},nCount=1,nRate=0.1,tbParam={5,0,0,0,0,0}},
			{szName="Tử Mãng Chi Bảo (Hạng Liên)",tbProp={6,1,30140,1,0,0},nCount=1,nRate=0.1,tbParam={0,0,0,0,0,0}},
			{szName="Tử Mãng Chi Bảo (Ngọc Bội)",tbProp={6,1,30140,1,0,0},nCount=1,nRate=0.1,tbParam={8,0,0,0,0,0}},
			{szName="Tử Mãng Chi Bảo (Giầy)",tbProp={6,1,30140,1,0,0},nCount=1,nRate=0.1,tbParam={7,0,0,0,0,0}},
			{szName="Tử Mãng Chi Bảo (Bao Tay)",tbProp={6,1,30140,1,0,0},nCount=1,nRate=0.1,tbParam={3,0,0,0,0,0}},
			{szName="Tử Mãng Chi Bảo (Nhẫn Trên)",tbProp={6,1,30140,1,0,0},nCount=1,nRate=0.07,tbParam={2,0,0,0,0,0}},
			{szName="Tử Mãng Chi Bảo (Nhẫn Dưới)",tbProp={6,1,30140,1,0,0},nCount=1,nRate=0.07,tbParam={9,0,0,0,0,0}},
			{szName="Tử Mãng Chi Bảo (Đai Lưng)",tbProp={6,1,30140,1,0,0},nCount=1,nRate=0.1,tbParam={4,0,0,0,0,0}},
			{szName="Tử Mãng Chi Bảo (Vũ Khí)",tbProp={6,1,30140,1,0,0},nCount=1,nRate=0.07,tbParam={6,0,0,0,0,0}},
			{szName = "Điểm Kinh Nghiệm", nExp=8000000,nRate=35},
			{szName = "Điểm Kinh Nghiệm", nExp=10000000,nRate=16},
			{szName = "Điểm Kinh Nghiệm", nExp=15000000,nRate=6},
			{szName = "Điểm Kinh Nghiệm", nExp=20000000,nRate=1.37},
			{szName = "Điểm Kinh Nghiệm", nExp=50000000,nRate=0.5},
			{szName = "Điểm Kinh Nghiệm", nExp=100000000,nRate=0.5},
			{szName = "Điểm Kinh Nghiệm", nExp=200000000,nRate=0.01},
		},		
	}
	local tbUseLog = {
		[50] = "SuDung50LanNguoiTuyet(lon)",
		[100] = "SuDung100LanNguoiTuyet(lon)",
		[200] = "SuDung200LanNguoiTuyet(lon)",
		[300] = "SuDung300LanNguoiTuyet(lon)",
		[400] = "SuDung400LanNguoiTuyet(lon)",
		[500] = "SuDung500LanNguoiTuyet(lon)",
		[600] = "SuDung600LanNguoiTuyet(lon)",
		[700] = "SuDung700LanNguoiTuyet(lon)",
		[800] = "SuDung800LanNguoiTuyet(lon)",	
		}
	local tbExtAward = {
		[50] = {nExp=20000000,},
		[100] = {nExp=20000000,},
		[200] = {nExp=20000000,},
		[300] = {nExp=20000000,},
		[400] = {nExp=30000000,},
		[500] = {nExp=40000000,},
		[600] = {nExp=50000000,},
		[700] = {nExp=60000000,},
		[800] = {nExp=100000000,},
	}
	--Bổ sung phần thưởng đạt mốc sử dụng người tuyết lớn - Modified By DinhHQ - 20111129
	local nCount = self:GetTask(TSK_XMAS_PERSON_L_LIMIT) + 1
	if tbExtAward[nCount] then
		tbAwardTemplet:Give(tbExtAward[nCount], 1 , {EVENT_LOG_TITLE, tbUseLog[nCount]})
	end
	self:GiveItemAward(tbAward, {}, "SuDungNguoiTuyet(lon)NhanVatPham", TSK_XMAS_PERSON_L_LIMIT)	
end

function pActivity:UseXmasGift()
	local tbAward = 
	{
		[1]={nExp=1e6,},		
	}
	local tbUseLog = {
		[1000] = "SuDung1000HopQuaNoel",
		}
		
	self:GiveItemAward(tbAward, tbUseLog, "UseXmasGift", TSK_XMAS_GIFT_LIMIT)	
end

function pActivity:UseXmasCake()
	local tbAward = 
	{
		nExp=500000,
	}
	local tbUseLog = {
		[1000] = "SuDung1000BanhGiangSinh",
		}
		
	self:GiveItemAward(tbAward, tbUseLog, "UseXmasCake", TSK_XMAS_CAKE_LIMIT)	
end

function pActivity:PlayerOnLogin()
	local nDate = self:GetTask(TSK_LAST_ONLINEDATA)
	local nNowDate = tonumber(GetLocalDate("%Y%m%d"))
	local nCount = 0
	if nDate ~= nNowDate then	-- 与最近记录不是同一天
		nCurrentOnLineTime = GetGameTime()
		self:SetTask(TSK_LAST_ONLINETIME,nCurrentOnLineTime)
		self:SetTask(TSK_LAST_ONLINEDATA,nNowDate)
	end
end

function pActivity:CheckTimeGetCompensation()
	local nNowDate = tonumber(GetLocalDate("%Y%m%d%H%M"))
	if nNowDate < 201112020900 or nNowDate >= 201112040000 then
		Talk(1, "", "Xin thứ lỗi, hiện tại đã qua thời gian nhận thưởng")
		return nil
	end
	return 1
end
--Hoạt động thứ 3 - Modified By DinhHQ - 20111215
function pActivity:CheckTimeGetFreeExp()
	local nNowDate = tonumber(GetLocalDate("%Y%m%d%H%M"))
	if nNowDate < 201112240000 or nNowDate >= 201112252400 then
		Talk(1, "", "Xin thứ lỗi, hiện tại không phải là thời gian nhận thưởng")
		return nil
	end
	return 1
end

function pActivity:UseXmasPerson_Pink()
	local nUsedCount = GetTask(2916)
	local nCurCount = nUsedCount + 1
	if nCurCount > 1500 then
		Talk(1, "", "Sử dụng vật phẩm đạt giới hạn, không thể sử dụng thêm.")
		return nil
	end
	SetTask(2916, nCurCount)	
	if GetTask(2916) ~= nCurCount then
		return nil
	end
	local tbExpAward = {
		[1] = {szName = "Điểm kinh nghiệm", nExp = 6e6},
		[2] = {{szName="Ngôi Sao",tbProp={6,1,3081,1,0,0},nCount=1,nRate=40, nExpiredTime = 20120101},},
	}
	tbAwardTemplet:Give(tbExpAward, 1 , {EVENT_LOG_TITLE, "SuDungOngGiaNoelHong"})
	local tbBonusAward = {
		[100] = {{szName = "Điểm kinh nghiệm không cộng dồn", nExp = 5e6}, "PhanThuongSuDung100OngGiaNoelHong"},
		[200] = {{szName = "Điểm kinh nghiệm không cộng dồn", nExp = 10e6}, "PhanThuongSuDung200OngGiaNoelHong"},
		[300] = {{szName = "Điểm kinh nghiệm không cộng dồn", nExp = 10e6}, "PhanThuongSuDung300OngGiaNoelHong"},
		[400] = {{szName = "Điểm kinh nghiệm không cộng dồn", nExp = 20e6}, "PhanThuongSuDung400OngGiaNoelHong"},
		[500] = {{szName = "Điểm kinh nghiệm không cộng dồn", nExp = 20e6}, "PhanThuongSuDung500OngGiaNoelHong"},
		[600] = {{szName = "Điểm kinh nghiệm không cộng dồn", nExp = 20e6}, "PhanThuongSuDung600OngGiaNoelHong"},
		[700] = {{szName = "Điểm kinh nghiệm không cộng dồn", nExp = 20e6}, "PhanThuongSuDung700OngGiaNoelHong"},
		[800] = {{szName = "Điểm kinh nghiệm không cộng dồn", nExp = 30e6}, "PhanThuongSuDung800OngGiaNoelHong"},
		[900] = {{szName = "Điểm kinh nghiệm không cộng dồn", nExp = 30e6}, "PhanThuongSuDung900OngGiaNoelHong"},
		[1000] = {{szName = "Mặt nạ Vương Giả", tbProp = {0,11,561,1,0,0}, nExpiredTime = 20160, nCount=1}, "PhanThuongSuDung1000OngGiaNoelHong"},
		[1100] = {{szName = "Điểm kinh nghiệm không cộng dồn", nExp = 40e6}, "PhanThuongSuDung1100OngGiaNoelHong"},
		[1200] = {{szName = "Điểm kinh nghiệm không cộng dồn", nExp = 40e6}, "PhanThuongSuDung1200OngGiaNoelHong"},
		[1300] = {{szName = "Điểm kinh nghiệm không cộng dồn", nExp = 40e6}, "PhanThuongSuDung1300OngGiaNoelHong"},
		[1400] = {{szName = "Điểm kinh nghiệm không cộng dồn", nExp = 50e6}, "PhanThuongSuDung1400OngGiaNoelHong"},
		[1500] = {{szName="Kim Ô Lệnh",tbProp={6,1,2349,1,0,0},nCount=1}, "PhanThuongSuDung1500OngGiaNoelHong"},
	}
	if tbBonusAward[nCurCount] then
		tbAwardTemplet:Give(tbBonusAward[nCurCount][1], 1 , {EVENT_LOG_TITLE, tbBonusAward[nCurCount][2]})
		Msg2Player(format("Chúc mừng các hạ sử dụng đến %d vật phẩm Ông già Noel hồng, nhận được phần thưởng %s", nCurCount, tbBonusAward[nCurCount][1].szName))
	end
	local tbItemAward = {
		{szName="Kim Ô Lệnh",tbProp={6,1,2349,1,0,0},nCount=1,nRate=0.1},
		{szName="Kim Ô Kim Bài",tbProp={6,1,3001,1,0,0},nCount=1,nRate=0.3},
		{szName="Đồ Phổ Kim Ô Khôi",tbProp={6,1,2982,1,0,0},nCount=1,nRate=0.2},
		{szName="Đồ Phổ Kim Ô Y",tbProp={6,1,2983,1,0,0},nCount=1,nRate=0.2},
		{szName="Đồ Phổ Kim Ô Hài",tbProp={6,1,2984,1,0,0},nCount=1,nRate=0.2},
		{szName="Đồ Phổ Kim Ô Yêu Đái",tbProp={6,1,2985,1,0,0},nCount=1,nRate=0.2},
		{szName="Đồ Phổ Kim Ô Hộ Uyển",tbProp={6,1,2986,1,0,0},nCount=1,nRate=0.1},
		{szName="Đồ Phổ Kim Ô Hạng Liên",tbProp={6,1,2987,1,0,0},nCount=1,nRate=0.2},
		{szName="Đồ Phổ Kim Ô Bội",tbProp={6,1,2988,1,0,0},nCount=1,nRate=0.2},
		{szName="Đồ Phổ Kim Ô Thượng Giới",tbProp={6,1,2989,1,0,0},nCount=1,nRate=0.1},
		{szName="Đồ Phổ Kim Ô Hạ Giới",tbProp={6,1,2990,1,0,0},nCount=1,nRate=0.1},
		{szName="Đồ Phổ Kim Ô Khí Giới",tbProp={6,1,2991,1,0,0},nCount=1,nRate=0.05},
		{szName="Kim Hoa Chi Bảo",tbProp={6,1,3002,1,0,0},nCount=1,nRate=0.3},
		{szName="Phỉ Thúy Chi Bảo",tbProp={6,1,3003,1,0,0},nCount=1,nRate=0.2},
		{szName="Phong Vân Chi Bảo",tbProp={6,1,3004,1,0,0},nCount=1,nRate=0.03},
		{szName="Anh Hùng Thiếp",tbProp={6,1,1604,1,0,0},nCount=1,nRate=1,nExpiredTime=43200},
		{szName="Bạch Câu Hoàn đặc biệt",tbProp={6,1,1157,1,0,0},nCount=1,nRate=1,nExpiredTime=43200},
		{szName="Kích Công Trợ Lực Hoàn",tbProp={6,1,2952,1,0,0},nCount=1,nRate=1.2},
		{szName="Ngọc Quán",tbProp={6,1,2311,1,0,0},nCount=1,nRate=1.5},
		{szName="Phiên Vũ ",tbProp={0,10,7,1,0,0},nCount=1,nRate=0.1,nExpiredTime=259200},
		{szName="Phiên Vũ ",tbProp={0,10,7,1,0,0},nCount=1,nRate=0.1,nExpiredTime=129600},
		{szName="Âm Dương Hoạt Huyết Đơn",tbProp={6,1,2953,1,0,0},nCount=1,nRate=1.2},
		{szName="Hồi thiên tái tạo lễ bao",tbProp={6,1,2527,1,0,0},nCount=1,nRate=1.6},
		{szName="Hoàng Kim ấn (Cường hóa)",tbProp={0,3211},nCount=1,nRate=0.1,nQuality = 1,nExpiredTime=10080,},
		{szName="Hoàng Kim ấn (Nhược hóa)",tbProp={0,3221},nCount=1,nRate=0.11,nQuality = 1,nExpiredTime=10080,},
		{szName="Càn Khôn Song Tuyệt Bội",tbProp={6,1,2219,1,0,0},nCount=1,nRate=0.1,nExpiredTime=43200},
		{szName="Ngũ Hành Kỳ Thạch",tbProp={6,1,2125,1,0,0},nCount=1,nRate=20},
		{szName = "Điểm Kinh Nghiệm", nExp=5000000,nRate=40},
		{szName = "Điểm Kinh Nghiệm", nExp=8000000,nRate=13},
		{szName = "Điểm Kinh Nghiệm", nExp=10000000,nRate=10},
		{szName = "Điểm Kinh Nghiệm", nExp=15000000,nRate=5},
		{szName = "Điểm Kinh Nghiệm", nExp=20000000,nRate=1},
		{szName = "Điểm Kinh Nghiệm", nExp=50000000,nRate=0.5},
		{szName = "Điểm Kinh Nghiệm", nExp=100000000,nRate=0.01},
	}
	tbAwardTemplet:Give(tbItemAward, 1 , {EVENT_LOG_TITLE, "SuDungOngGiaNoelHong"})
	
end

pActivity.nPak = curpack()