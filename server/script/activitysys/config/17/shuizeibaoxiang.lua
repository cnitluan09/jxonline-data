Include("\\script\\activitysys\\config\\17\\head.lua")
-- Include("\\script\\activitysys\\config\\17\\config.lua")
-- [stripped post-SHXT] Include("\\script\\vng_event\\change_request_baoruong\\exp_award.lua")

pActivity.tbAward = {}
pActivity.tbAward["shuizeibaoxiang"] = 
{	
	{szName="Đồ Phổ Tử Mãng Khôi",tbProp={6,1,2714,1,0,0},nCount=1,nRate=0.3},
	{szName="Đồ Phổ Tử Mãng Y",tbProp={6,1,2715,1,0,0},nCount=1,nRate=0.3},
	{szName="Đồ Phổ Tử Mãng Yêu Đái",tbProp={6,1,2717,1,0,0},nCount=1,nRate=0.3},
	{szName="Đồ Phổ Tử Mãng Hộ Uyển",tbProp={6,1,2718,1,0,0},nCount=1,nRate=0.3},
	{szName="Đồ Phổ Tử Mãng Hạng Liên",tbProp={6,1,2719,1,0,0},nCount=1,nRate=0.03},
	{szName="Đồ Phổ Tử Mãng Bội",tbProp={6,1,2720,1,0,0},nCount=1,nRate=1.8},
	{szName="Đồ Phổ Tử Mãng Hài",tbProp={6,1,2716,1,0,0},nCount=1,nRate=1.8},
	{szName="Đồ Phổ Tử Mãng Thượng Giới Chỉ",tbProp={6,1,2721,1,0,0},nCount=1,nRate=0.03},
	{szName="Đồ Phổ Tử Mãng Hạ Giới Chỉ",tbProp={6,1,2722,1,0,0},nCount=1,nRate=0.03},
	{szName="Đồ Phổ Tử Mãng Khí Giới",tbProp={6,1,2723,1,0,0},nCount=1,nRate=0.03},
	{szName="Tử Mãng Lệnh",tbProp={6,1,2350,1,0,0},nCount=1,nRate=0.3},
	{szName="Huyền Viên Lệnh",tbProp={6,1,2351,1,0,0},nCount=1,nRate=1},
	{szName="Mặt nạ Nguyên soái",tbProp={0,11,447,1,0,0},nCount=1,nRate=2,nExpiredTime=10080},
	{szName="Hải long châu",tbProp={6,1,2115,1,0,0},nCount=1,nRate=2,nExpiredTime=10080},
	{szName="Bách Niên Trân Lộ",tbProp={6,1,2266,1,0,0},nCount=1,nRate=2,nExpiredTime=10080},
	{szName="Vạn Niên Trân Lộ",tbProp={6,1,2268,1,0,0},nCount=1,nRate=2,nExpiredTime=10080},
	{szName="Thiên Niên Trân Lộ",tbProp={6,1,2267,1,0,0},nCount=1,nRate=1,nExpiredTime=10080},
	{szName="Thần Hành Phù",tbProp={6,1,1266,1,0,0},nCount=1,nRate=1,nExpiredTime=10080},
	
	{szName="Điểm kinh nghiệm 1", 
				pFun = function (tbItem, nItemCount, szLogTitle)
					%tbvng_ChestExpAward:ExpAward(3000000, "Bảo Rương Thủy Tặc")
				end,
				nRate = 25,
	},
	{szName="Điểm kinh nghiệm 2", 
				pFun = function (tbItem, nItemCount, szLogTitle)
					%tbvng_ChestExpAward:ExpAward(5000000, "Bảo Rương Thủy Tặc")
				end,
				nRate = 17.78,
	},
	{szName="Điểm kinh nghiệm 3", 
				pFun = function (tbItem, nItemCount, szLogTitle)
					%tbvng_ChestExpAward:ExpAward(8000000, "Bảo Rương Thủy Tặc")
				end,
				nRate = 7,
	},
	{szName="Điểm kinh nghiệm 4", 
				pFun = function (tbItem, nItemCount, szLogTitle)
					%tbvng_ChestExpAward:ExpAward(12000000, "Bảo Rương Thủy Tặc")
				end,
				nRate = 4,
	},
	{szName="Điểm kinh nghiệm 5", 
				pFun = function (tbItem, nItemCount, szLogTitle)
					%tbvng_ChestExpAward:ExpAward(15000000, "Bảo Rương Thủy Tặc")
				end,
				nRate = 2,
	},
	{szName="Điểm kinh nghiệm 6", 
				pFun = function (tbItem, nItemCount, szLogTitle)
					%tbvng_ChestExpAward:ExpAward(20000000, "Bảo Rương Thủy Tặc")
				end,
				nRate = 1,
	},
	
	{szName="Tiên Thảo Lộ đặc biệt",tbProp={6,1,1181,1,0,0},nCount=1,nRate=4},
	{ szName = "Hoàng Kim ấn (Cường hóa)", tbProp = {0,3205}, nRate = 4, nExpiredTime = 10080, nQuality = 1, nCount = 1},
	{ szName = "Hoàng Kim ấn (Cường hóa)", tbProp = {0,3206}, nRate = 3, nExpiredTime = 10080, nQuality = 1, nCount = 1},
	{ szName = "Hoàng Kim ấn (Cường hóa)", tbProp = {0,3207}, nRate = 2, nExpiredTime = 10080, nQuality = 1, nCount = 1},
	{ szName = "Hoàng Kim ấn (Cường hóa)", tbProp = {0,3208}, nRate = 1.5, nExpiredTime = 10080, nQuality = 1, nCount = 1},
	{ szName = "Hoàng Kim ấn (Cường hóa)", tbProp = {0,3209}, nRate = 1, nExpiredTime = 10080, nQuality = 1, nCount = 1},
	{ szName = "Hoàng Kim ấn (Nhược hóa)", tbProp = {0,3215}, nRate = 4, nExpiredTime = 10080, nQuality = 1, nCount = 1},
	{ szName = "Hoàng Kim ấn (Nhược hóa)", tbProp = {0,3216}, nRate = 3, nExpiredTime = 10080, nQuality = 1, nCount = 1},
	{ szName = "Hoàng Kim ấn (Nhược hóa)", tbProp = {0,3217}, nRate = 2, nExpiredTime = 10080, nQuality = 1, nCount = 1},
	{ szName = "Hoàng Kim ấn (Nhược hóa)", tbProp = {0,3218}, nRate = 1.5, nExpiredTime = 10080, nQuality = 1, nCount = 1},
	{ szName = "Hoàng Kim ấn (Nhược hóa)", tbProp = {0,3219}, nRate = 1, nExpiredTime = 10080, nQuality = 1, nCount = 1},
}
