------------------------------------------------------------------------------------------------
--Author: NgaVN
--Des: Event Phụ Nữ Việt Nam
--Date: 2011-10-13
------------------------------------------------------------------------------------------------
Include("\\script\\activitysys\\config\\1007\\head.lua")
Include("\\script\\lib\\log.lua")
-- [stripped post-SHXT] Include("\\script\\vng_lib\\bittask_lib.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\activitysys\\config\\1007\\variables.lua")

--Phần thưởng Kinh nghiệm
local tbUseBTT_AdditionalAward = {
	[50] 		= {szName = "Điểm kinh nghiệm", nExp=5000000},
	[100] 	= {szName = "Điểm kinh nghiệm", nExp=5000000},
	[200] 	= {szName = "Điểm kinh nghiệm", nExp=5000000},
	[300] 	= {szName = "Điểm kinh nghiệm", nExp=10000000},
	[400] 	= {szName = "Điểm kinh nghiệm", nExp=10000000},
	[500] 	= {szName = "Điểm kinh nghiệm", nExp=10000000},
	[600] 	= {szName = "Điểm kinh nghiệm", nExp=15000000},
	[700] 	= {szName = "Điểm kinh nghiệm", nExp=15000000},
	[800] 	= {szName = "Điểm kinh nghiệm", nExp=20000000},
	[900] 	= {szName = "Điểm kinh nghiệm", nExp=25000000},
	[1000] 	= {szName = "Điểm kinh nghiệm", nExp=50000000},
}

--local tbLogUseIceCrystals = {
--	[500] = "NopVatPhamHoangThach500Lan",
--	[1000] = "NopVatPhamHoangThach1000Lan",
--	[1500] = "NopVatPhamHoangThach1500Lan",	
--	[1500] = "NopVatPhamHoangThach2000Lan",		
--}

--Phần thưởng Item
local tbUseBTT_ItemAward = {
	[1] = {szName="Đồ phổ Tử Mãng Phát Quán",				tbProp	= {6,1,2714,1,0,0}, nCount=1,nRate= 1},
	[2] = {szName="Đồ phổ Tử Mãng Kim Khải",					tbProp	= {6,1,2715,1,0,0}, nCount=1,nRate=1},
	[3] = {szName = "Đồ Phổ Tử Mãng Yêu Đái", 				tbProp = {6,1,2717,1,0,0}, nCount=1, nRate = 1},	
	[4] = {szName = "Đồ Phổ Tử Mãng Hộ Uyển", 				tbProp = {6,1,2718,1,0,0}, nCount=1, nRate = 1},
	[5] = {szName = "Đồ Phổ Tử Mãng Bội", 						tbProp = {6,1,2720,1,0,0}, nCount=1, nRate = 1},
	[6] = {szName = "Đồ Phổ Tử Mãng Hài", 						tbProp = {6,1,2716,1,0,0}, nCount=1, nRate = 1},		
	[7] = {szName = "Đồ Phổ Tử Mãng Hạng Liên", 			tbProp = {6,1,2719,1,0,0}, nCount=1, nRate = 1},
	[8] = {szName = "Đồ Phổ Tử Mãng Thượng Giới Chỉ", 	tbProp = {6,1,2721,1,0,0}, nCount=1, nRate = 0.5},
	[9] = {szName = "Đồ Phổ Tử Mãng Hạ Giới Chỉ", 			tbProp = {6,1,2722,1,0,0}, nCount=1, nRate = 0.5},
	[10] = {szName = "Đồ Phổ Tử Mãng Khí Giới", 				tbProp = {6,1,2723,1,0,0}, nCount=1, nRate = 0.5},
	[11] = {szName="Tử Mãng Lệnh	",									tbProp = {6,1,2350,1,0,0},nCount=1, nRate=0.2},
	[12] = {szName="Huyền Viên Lệnh",									tbProp = {6,1,2351,1,0,0},nCount=1, nRate=0.3},
	[13] = {szName="Kim Ô Lệnh", 											tbProp = {6,1,2349,1,0,0}, nCount=1, nRate = 0.01},	
	[14] = {szName="Thương Lang Lệnh",								tbProp = {6,1,2352,1,0,0},nCount=1,nRate=0.5},
	[15] = {szName="Vân Lộc Lệnh",										tbProp = {6,1,2353,1,0,0},nCount=1,nRate=1},
	[16] = {szName="Thanh Câu Lệnh",									tbProp = {6,1,2369,1,0,0},nCount=1,nRate=1},
	[17] = {szName="Ngũ Hành Kỳ Thạch",							tbProp = {6,1,2125,1,0,0},nCount=1,nRate=25},
	[18] = {szName="Tống kim chiêu binh lệnh",					tbProp = {6,1,30083,1,0,0},nCount=1,nRate=3, nExpiredTime=10080},
	[19] = {szName="Tống Kim Chiêu Binh Lễ Bao",				tbProp = {6,1,30084,1,0,0},nCount=1,nRate=1, nExpiredTime=10080},
	[20] = {szName="Long Huyết Hoàn",								tbProp = {6,1,2117,1,0,0},nCount=1,nRate=1},  --20111019
	[21] = {szName="Sát Thủ Giản lễ hộp",							tbProp = {6,1,2339,1,0,0},nCount=1,nRate=2},  --20111019
	[22] = {szName="Ngọc Quán",											tbProp = {6,1,2311,1,0,0},nCount=1,nRate=1},
	[23] = {szName="Mảnh bản đồ sơn hà xã tắc (1000 mảnh)", tbProp = {6,1,2514,1,0,0}, nCount=1, nRate=3},
	[24] = {szName="Mạc Bắc Truyền Tống Lệnh",				tbProp = {6,1,1448,1,0,0},nCount=1,nRate=2},	--20111019
	[25] = {szName="Lệnh Bài Vi Sơn Đảo Lễ Bao",			tbProp = {6,1,2525,1,1,0},nCount=1,nRate=2},		--20111019   - Lệnh Bài Vi Sơn Đảo Lễ Bao				
	[26] = {szName="Ngọc Trùng Luyện",							tbProp = {6,1,30104,1,0,0},nCount=1,nRate=0.3},
	[27] = {szName = "Kim Hoa Chi Bảo", 							tbProp = {6,1,3002,1,0,0},nCount=1,nRate=0.1},
	[28] = {szName="Tiên Thảo Lộ đặc biệt",						tbProp = {6,1,1181,1,0,0},nCount=1,nRate=6.74},  --20111019
	[29] = {szName="Hải long châu",									tbProp = {6,1,2115,1,0,0},nCount=1,nRate=1},		--20111019
	[30] = {szName = "Đồ Phổ Kim Ô Khôi", 							tbProp = {6,1,2982,1,0,0}, nCount=1,nRate=0.05},
	[31] = {szName="Đồ Phổ Kim Ô Y",								tbProp = {6,1,2983,1,0,0},nCount=1,nRate = 0.05},
	[32] = {szName="Đồ Phổ Kim Ô Hài",								tbProp = {6,1,2984,1,0,0},nCount=1,nRate = 0.01},	
	[33] = {szName="Đồ Phổ Kim Ô Yêu Đái",						tbProp = {6,1,2985,1,0,0},nCount=1, nRate = 0.01},
	[34] = {szName="Đồ Phổ Kim Ô Hộ Uyển",						tbProp = {6,1,2986,1,0,0},nCount=1, nRate = 0.01},
	[35] = {szName="Đồ Phổ Kim Ô Hạng Liên",					tbProp = {6,1,2987,1,0,0},nCount=1, nRate = 0.05},
	[36] = {szName="Đồ Phổ Kim Ô Bội",								tbProp = {6,1,2988,1,0,0},nCount=1, nRate = 0.05},
	[37] = {szName="Đồ Phổ Kim Ô Thượng Giới",				tbProp = {6,1,2989,1,0,0},nCount=1, nRate = 0.04},
	[38] = {szName="Đồ Phổ Kim Ô Hạ Giới",						tbProp = {6,1,2990,1,0,0},nCount=1, nRate = 0.04},
	[39] = {szName="Đồ Phổ Kim Ô Khí Giới",						tbProp = {6,1,2991,1,0,0},nCount=1, nRate = 0.04},
	[40] = {szName = "Điểm Kinh Nghiệm", 							nExp=5000000, nRate = 15},
	[41] = {szName = "Điểm Kinh Nghiệm", 							nExp=10000000, nRate = 10},
	[42] = {szName = "Điểm Kinh Nghiệm", 							nExp=20000000, nRate = 2},
	[43] = {szName="Hành Hiệp Lệnh",						        tbProp = {6,1,2566,1,0,0},nCount=1, nRate = 10},   --20111019
	[44] = {szName="Quả Hoàng Kim",						            tbProp={6,1,907,1,0,0},nCount=1,nRate=1, nExpiredTime=10080},            --20111019
	[45] = {szName="Hộp quả huy hoàng",					    	tbProp={6,1,1075,1,0,0},nCount=1, nRate = 2, nExpiredTime=10080},       --20111019
}
	
--Function giới hạn nộp Hoàng Thạch
function pActivity:HandInHoangThachLimit(nCount)
	if %tbVNG_BitTask_Lib:isMaxBitTaskValue(%tbGiveHoangThachLimit) == 1 then
		Talk(1, "", "Ngươi tặng ta nhiều Hoàng Thạch rồi, số Hoàng Thạch này xin hãy nhận lại.");
		Msg2Player("Ngươi tặng ta nhiều Hoàng Thạch rồi, số Hoàng Thạch này xin hãy nhận lại.");
		return nil
	end
	local nTaskVal = %tbVNG_BitTask_Lib:getBitTask(%tbGiveHoangThachLimit)
	if (nTaskVal + nCount) > %nHoangThachMaxCount then
		Msg2Player(format("Số lượng vượt quá giới hạn, ngươi chỉ có thể nộp <color=yellow>%d <color>Hoàng Thạch nữa.", %nHoangThachMaxCount - nTaskVal))
		return nil
	end
	return 1
end

--Function nộp Hoàng Thạch
function pActivity:HandInHoangThach(nCount)		
	local tbAward = {szName = "Điểm kinh nghiệm", nExp=1000000};
	
	for i = 1, nCount do
		if %tbVNG_BitTask_Lib:isMaxBitTaskValue(%tbGiveHoangThachLimit) == 1 then
			return nil
		end
		%tbVNG_BitTask_Lib:addTask(%tbGiveHoangThachLimit, 1)
		tbAwardTemplet:Give(tbAward, 1, {"Event_PNVN", "NopVatPhamHoangThach"})
		tbVngTransLog:Write(%strTranLogFolder, %nPromotionID, "NopVatPhamHoangThach", "1000000 exp", 1)			
	end
	--Ghi Log	
end


--Function giới hạn
function pActivity:UseBTT_Limit()
	if %tbVNG_BitTask_Lib:isMaxBitTaskValue(%tbUseBTTLimit) == 1 then
		Talk(1, "", "Sử dụng vật phẩm đã đạt đến giới hạn, không thể sử dụng thêm")
		Msg2Player("Sử dụng vật phẩm đã đạt đến giới hạn, không thể sử dụng thêm");
		return nil
	end
	return 1
end

function pActivity:Use_BTT()
	local tbExpAward = {szName = "Điểm kinh nghiệm", nExp=6000000}
	%tbVNG_BitTask_Lib:addTask(%tbUseBTTLimit, 1)	
	--Phần thưởng kinh nghiệm
	tbAwardTemplet:Give(tbExpAward, 1, {"Event_PNVN", "SuDungBangTinhThachNhanKinhNghiem"});
	--Phần thưởng item
	local tbTranslog = {strFolder = %strTranLogFolder, nPromID = %nPromotionID, nResult = 1}	
	tbAwardTemplet:Give(%tbUseBTT_ItemAward, 1, {"Event_PNVN", "SuDungBangTinhThachNhanVatPham", tbTranslog});
	local nTaskVal = %tbVNG_BitTask_Lib:getBitTask(%tbUseBTTLimit);
	--Phần thưởng Kinh nghiệm vượt mức
	if %tbUseBTT_AdditionalAward[nTaskVal] then
		local tbTempAward = %tbUseBTT_AdditionalAward[nTaskVal]
		tbAwardTemplet:Give(tbTempAward, 1, {"Event_PNVN", format("SuDung%dLanBangTinhThach", nTaskVal)})
		%tbVngTransLog:Write(%strTranLogFolder, %nPromotionID, format("SuDung%dLanBangTinhThach", nTaskVal), tbTempAward.nExp.." Exp", 1)
		Msg2Player(format("<color=green>Chúc mừng bạn sử dụng vật phẩm %s %d lần, nhận được %d điểm kinh nghiệm<color>", "Băng Tinh Thạch", nTaskVal, tbTempAward.nExp))
	end
end
