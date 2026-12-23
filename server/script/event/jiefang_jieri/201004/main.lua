Include("\\script\\lib\\composeex.lua")
Include("\\script\\global\\itemset.lua")
Include("\\script\\item\\class\\virtualitem.lua")

if (FreedomEvent2010 == nil) then
	FreedomEvent2010 = {}
end

FreedomEvent2010.START_DATE = 20100426
FreedomEvent2010.END_DATE = 20100607
FreedomEvent2010.END_DATE1 = 20100531

FreedomEvent2010.tbBuyItem = 
{
	["Hạt Thiên Tuế"] =  
	{
		tbFormula = 
		{
			szComposeTitle = format("Hoạt động ươm mầm hạnh phúc \t Mua %s", "Hạt Thiên Tuế"),
			nWidth = 1,
			nHeight = 1,
			nFreeItemCellLimit = 1,
			tbMaterial = {{nJxb = 1000000, nCount=1}},
			tbProduct = {szName = "Hạt Thiên Tuế", tbProp = {6,1,2294,1,0,0}, nExpiredTime = 20100531},
		},
		pCompos = nil;
	},
	["Túi Phân Bón"] =  
	{
		tbFormula = 
		{
			szComposeTitle = format("Hoạt động ươm mầm hạnh phúc \t Mua %s", "Túi Phân Bón"),
			nWidth = 1,
			nHeight = 1,
			nFreeItemCellLimit = 0.02,
			tbMaterial = {{nJxb = 150000, nCount=1}},
			tbProduct = {szName = "Túi Phân Bón", tbProp = {6,1,2295,1,0,0}, nExpiredTime = 20100531},
		},
		pCompos = nil;
	},
	["Thùng Nước"] =  
	{
		tbFormula = 
		{
			szComposeTitle = format("Hoạt động ươm mầm hạnh phúc \t Mua %s", "Thùng Nước"),
			nWidth = 1,
			nHeight = 1,
			nFreeItemCellLimit = 0.02,
			tbMaterial = {{nJxb = 150000, nCount=1}},
			tbProduct = {szName = "Thùng Nước", tbProp = {6,1,2296,1,0,0}, nExpiredTime = 20100531},
		},
		pCompos = nil;
	},
	["Thuốc Trừ Sâu"] =  
	{
		tbFormula = 
		{
			szComposeTitle = format("Hoạt động ươm mầm hạnh phúc \t Mua %s", "Thuốc Trừ Sâu"),
			nWidth = 1,
			nHeight = 1,
			nFreeItemCellLimit = 0.02,
			tbMaterial = {{nJxb = 150000, nCount=1}},
			tbProduct = {szName = "Thuốc Trừ Sâu", tbProp = {6,1,2297,1,0,0}, nExpiredTime = 20100531},
		},
		pCompos = nil;
	},
	["Cuộn Vải Hảo Hạng"] =  
	{
		tbFormula = 
		{
			szComposeTitle = format("Hoạt động tấm áo chiến sỹ \t Mua%s", "Cuộn Vải Hảo Hạng"),
			nWidth = 1,
			nHeight = 1,
			nFreeItemCellLimit = 0.02,
			tbMaterial = {{nJxb = 40000, nCount=1}},
			tbProduct = {szName = "Cuộn Vải Hảo Hạng", tbProp = {6,1,2302,1,0,0}, nExpiredTime = 20100531},
		},
		pCompos = nil;
	},
	["Chiếc Mũ Chiến Sĩ"] =  
	{
		tbFormula = 
		{
			szComposeTitle = format("Hoạt động tấm áo chiến sỹ\tĐổi %s", "Chiếc Mũ Chiến Sĩ"),
			nWidth = 1,
			nHeight = 1,
			nFreeItemCellLimit = 0.02,
			tbMaterial = 
			{
				{szName = "Hộp Kim Chỉ", tbProp = {6,1,2300,1,0,0}, nCount = 2},
				{szName = "Cuộn Vải", tbProp = {6,1,2301,1,0,0}, nCount = 1},
			},
			tbProduct = {szName = "Chiếc Mũ Chiến Sĩ", tbProp = {6,1,2304,1,0,0}, nExpiredTime = 20100607},
		},
		pCompos = nil;
	},
	["Đôi Giày Bộ Đội"] =  
	{
		tbFormula = 
		{
			szComposeTitle = format("Hoạt động tấm áo chiến sỹ\tĐổi %s", "Đôi Giày Bộ Đội"),
			nWidth = 1,
			nHeight = 1,
			nFreeItemCellLimit = 0.02,
			tbMaterial = 
			{
				{szName = "Hộp Kim Chỉ", tbProp = {6,1,2300,1,0,0}, nCount = 2},
				{szName = "Cuộn Vải Hảo Hạng", tbProp = {6,1,2302,1,0,0}, nCount = 1},
			},
			tbProduct = {szName = "Đôi Giày Bộ Đội", tbProp = {6,1,2305,1,0,0}, nExpiredTime = 20100607},
		},
		pCompos = nil;
	},
	["Tấm áo Chiến Sĩ"] =  
	{
		tbFormula = 
		{
			szComposeTitle = format("Hoạt động tấm áo chiến sỹ\tĐổi %s", "Tấm áo Chiến Sĩ"),
			nWidth = 1,
			nHeight = 1,
			nFreeItemCellLimit = 0.02,
			tbMaterial = 
			{
				{szName = "Hộp Kim Chỉ", tbProp = {6,1,2300,1,0,0}, nCount = 2},
				{szName = "Cuộn Vải Thượng Hạng", tbProp = {6,1,2303,1,0,0}, nCount = 1},
			},
			tbProduct = {szName = "Tấm áo Chiến Sĩ", tbProp = {6,1,2306,1,0,0}, nExpiredTime = 20100607},
		},
		pCompos = nil;
	},
	["Chiếc võng Trường Sơn 1"] =  
	{
		tbFormula = 
		{
			szComposeTitle = format("Hoạt động tấm áo chiến sỹ\tĐổi %s", "Chiếc võng Trường Sơn"),
			nWidth = 1,
			nHeight = 1,
			nFreeItemCellLimit = 0.02,
			tbMaterial = 
			{
				{szName = "Huyền Tinh Khoáng Thạch (cấp 5) ", tbProp = {6,1,147,5,0,0}, nCount = 5},
				tbVirtualItemClass:new(tbCrystalSet, 1, "Thủy Tinh"),
				{szName = "Ba lô Con Cóc", tbProp = {6,1,2308,1,0,0}, nCount = 1},
			},
			tbProduct = {szName = "Chiếc võng Trường Sơn", tbProp = {6,1,2307,1,0,0}, nExpiredTime = 20100607},
		},
		pCompos = nil;
	},
	["Chiếc võng Trường Sơn 2"] =  
	{
		tbFormula = 
		{
			szComposeTitle = format("Hoạt động tấm áo chiến sỹ\tĐổi %s", "Chiếc võng Trường Sơn"),
			nWidth = 1,
			nHeight = 1,
			nFreeItemCellLimit = 0.02,
			tbMaterial = 
			{
				{szName = "Huyền Tinh Khoáng Thạch (cấp 6) ", tbProp = {6,1,147,6,0,0}, nCount = 3},
				tbVirtualItemClass:new(tbCrystalSet, 1, "Thủy Tinh"),
				{szName = "Ba lô Con Cóc", tbProp = {6,1,2308,1,0,0}, nCount = 1},
			},
			tbProduct = {szName = "Chiếc võng Trường Sơn", tbProp = {6,1,2307,1,0,0}, nExpiredTime = 20100607},
		},
		pCompos = nil;
	},
	["Chiếc võng Trường Sơn 3"] =  
	{
		tbFormula = 
		{
			szComposeTitle = format("Hoạt động tấm áo chiến sỹ\tĐổi %s", "Chiếc võng Trường Sơn"),
			nWidth = 1,
			nHeight = 1,
			nFreeItemCellLimit = 0.02,
			tbMaterial = 
			{
				{szName = "Huyền Tinh Khoáng Thạch (cấp 7) ", tbProp = {6,1,147,7,0,0}, nCount = 2},
				tbVirtualItemClass:new(tbCrystalSet, 1, "Thủy Tinh"),
				{szName = "Ba lô Con Cóc", tbProp = {6,1,2308,1,0,0}, nCount = 1},
			},
			tbProduct = {szName = "Chiếc võng Trường Sơn", tbProp = {6,1,2307,1,0,0}, nExpiredTime = 20100607},
		},
		pCompos = nil;
	},
	["Chiếc võng Trường Sơn 4"] =  
	{
		tbFormula = 
		{
			szComposeTitle = format("Hoạt động tấm áo chiến sỹ\tĐổi %s", "Chiếc võng Trường Sơn"),
			nWidth = 1,
			nHeight = 1,
			nFreeItemCellLimit = 0.02,
			tbMaterial = 
			{
				{szName = "Huyền Tinh Khoáng Thạch (cấp 8) ", tbProp = {6,1,147,8,0,0}, nCount = 1},
				tbVirtualItemClass:new(tbCrystalSet, 1, "Thủy Tinh"),
				{szName = "Ba lô Con Cóc", tbProp = {6,1,2308,1,0,0}, nCount = 1},
			},
			tbProduct = {szName = "Chiếc võng Trường Sơn", tbProp = {6,1,2307,1,0,0}, nExpiredTime = 20100607},
		},
		pCompos = nil;
	},
	["Nhất Kỷ Càn Khôn Phù"] =  
	{
		tbFormula = 
		{
			szComposeTitle = format("Bé long\tĐổi %s", "Nhất Kỷ Càn Khôn Phù"),
			nWidth = 1,
			nHeight = 1,
			nFreeItemCellLimit = 1,
			tbMaterial = 
			{
				{szName = "Ngũ Hành Kỳ Thạch", tbProp = {6,1,2125,-1,-1,0}, nCount = 300},
			},
			tbProduct = 
			{
				szName = "Nhất Kỷ Càn Khôn Phù",
				[1]	= {szName = "Nhất Kỷ Càn Khôn Phù", tbProp = {6,1,2126,1,0,0}, nExpiredTime = 30*24*60}, --change item expired time to 30days - Modified by DinhHQ - 20110428
				[2] = 
				{
					pFun = function (self, nCount, szLogTilte)
						szAllNews = format("Cao thủ <color=yellow>%s<color> đã nhận được <color=green>%d<color> [<color=yellow>%s<color>], giang hồ từ đây dậy sóng trở lại", GetName(), 1, "Nhất Kỷ Càn Khôn Phù");
						LG_ApplyDoScript(1, "", "", "\\script\\event\\msg2allworld.lua", "battle_msg2allworld", szAllNews , "", "")
					end
				},
			},
		},
		pCompos = nil;
	},
	["Mặt nạ quỷ ảnh"] =  
	{
		tbFormula = 
		{
			szComposeTitle = format("Bé long\tĐổi %s", "Mặt nạ quỷ ảnh"),
			nWidth = 1,
			nHeight = 1,
			nFreeItemCellLimit = 1,
			tbMaterial = 
			{
				{szName = "Ngũ Hành Kỳ Thạch", tbProp = {6,1,2125,-1,-1,0}, nCount = 3},
			},
			tbProduct = {szName = "Mặt nạ quỷ ảnh", tbProp = {0,11,455,1,0,0}, nExpiredTime = 10080},
		},
		pCompos = nil;
	},
	["Mặt nạ cửu mệnh"] =  
	{
		tbFormula = 
		{
			szComposeTitle = format("Bé long\tĐổi %s", "Mặt nạ cửu mệnh"),
			nWidth = 1,
			nHeight = 1,
			nFreeItemCellLimit = 1,
			tbMaterial = 
			{
				{szName = "Ngũ Hành Kỳ Thạch", tbProp = {6,1,2125,-1,-1,0}, nCount = 5},
			},
			tbProduct = {szName = "Mặt nạ cửu mệnh", tbProp = {0,11,454,1,0,0}, nExpiredTime = 10080},
		},
		pCompos = nil;
	},
}

FreedomEvent2010.tbSongjinSoldier =
{
	{szName="Túi Phân Bón", tbProp={6,1,2295,1,0,0}, nRate=33, nExpiredTime = 20100531},
	{szName="Thùng Nước", tbProp={6,1,2296,1,0,0}, nRate=33, nExpiredTime = 20100531},
	{szName="Thuốc Trừ Sâu", tbProp={6,1,2297,1,0,0}, nRate=34, nExpiredTime = 20100531},
}

FreedomEvent2010.tbMonsterDrop =
{
	{
		{szName="Túi Dụng Cụ", tbProp={6,1,2299,1,0,0}, nRate=1.2, nExpiredTime = 20100531},
	},
}

FreedomEvent2010.tbSoldierToolBag =
{
	{szName="Hộp Kim Chỉ", tbProp={6,1,2300,1,0,0}, nRate=70, nExpiredTime = 20100531},
	{szName="Cuộn Vải", tbProp={6,1,2301,1,0,0}, nRate=30, nExpiredTime = 20100531},
}

FreedomEvent2010.tbClothExp =
{
	exp=
	{
		30,
		40,
		60,
		80,
		200,
	},
	rate=
	{
		24,
		67,
		5,
		3,
		1,
	},
}

FreedomEvent2010.tbClothAwardSpecial =
{
	{szName="Chiếc gậy Trường Sơn", tbProp={6,1,2298,1,0,0}, nRate=35.8, nExpiredTime = 20100607, pFun=function() LG_ApplyDoScript(1, "", "", "\\script\\event\\msg2allworld.lua", "battle_msg2allworld", format("Chúc mừng <color=yellow>%s<color> đã nhận được <color=yellow>%s<color>",GetName(),"Chiếc gậy Trường Sơn") , "", "") local szTong, nTongId = GetTongName() if(szTong ~= nil and szTong ~= "") then Msg2Tong(nTongId, format("Chúc mừng <color=yellow>%s<color> đã nhận được <color=yellow>%s<color>",GetName(),"Chiếc gậy Trường Sơn")) end end},
	{szName="Thép Tinh Luyện(cấp 5)", tbProp={6,1,2293,5,0,0}, nRate=20, nExpiredTime = 20100607},
	{szName="Tăng mão kim bài", tbProp={6,1,2203,1,0,0}, nRate=3,},
	{szName="U lung kim bài", tbProp={6,1,2204,1,0,0}, nRate=2,},
	{szName="Ma sát kim bài", tbProp={6,1,2205,1,0,0}, nRate=2,},
	{szName="Địch khái kim bài", tbProp={6,1,2206,1,0,0}, nRate=3,},
	{szName="Hám Thiên Kim Bài", tbProp={6,1,2237,1,0,0}, nRate=6,},
	{szName="Thiên Quang Kim Bài", tbProp={6,1,2238,1,0,0}, nRate=4,},
	{szName="Tân Bích Hải Kim Bài", tbProp={6,1,2239,1,0,0}, nRate=3,},
	{szName="Vô Ma Kim Bài", tbProp={6,1,2240,1,0,0}, nRate=8,},
	{szName="Lăng Nhạc Kim Bài", tbProp={6,1,2241,1,0,0}, nRate=8,},
	{szName="Sương Tinh Kim Bài", tbProp={6,1,2242,1,0,0}, nRate=4,},
	{szName="Kim Quang Bắc Kinh Chi Mộng", tbProp={0,197},nQuality=1, nRate=0.1,pFun=function() LG_ApplyDoScript(1, "", "", "\\script\\event\\msg2allworld.lua", "battle_msg2allworld", format("Chúc mừng <color=yellow>%s<color> đã nhận được <color=yellow>%s<color>",GetName(),"Kim Quang Bắc Kinh Chi Mộng") , "", "") local szTong, nTongId = GetTongName() if(szTong ~= nil and szTong ~= "") then Msg2Tong(nTongId, format("Chúc mừng <color=yellow>%s<color> đã nhận được <color=yellow>%s<color>",GetName(),"Kim Quang Bắc Kinh Chi Mộng")) end end},
	{szName="Kim Quang Nhã Điển Chi Hồn", tbProp={0,202},nQuality=1, nRate=0.1,pFun=function() LG_ApplyDoScript(1, "", "", "\\script\\event\\msg2allworld.lua", "battle_msg2allworld", format("Chúc mừng <color=yellow>%s<color> đã nhận được <color=yellow>%s<color>",GetName(),"Kim Quang Nhã Điển Chi Hồn") , "", "") local szTong, nTongId = GetTongName() if(szTong ~= nil and szTong ~= "") then Msg2Tong(nTongId, format("Chúc mừng <color=yellow>%s<color> đã nhận được <color=yellow>%s<color>",GetName(),"Kim Quang Nhã Điển Chi Hồn")) end end},
	{szName="Thần bí khoáng thạch", tbProp={6,1,398,1,0,0}, nRate=1,pFun=function() LG_ApplyDoScript(1, "", "", "\\script\\event\\msg2allworld.lua", "battle_msg2allworld", format("Chúc mừng <color=yellow>%s<color> đã nhận được <color=yellow>%s<color>",GetName(),"Thần bí khoáng thạch") , "", "") local szTong, nTongId = GetTongName() if(szTong ~= nil and szTong ~= "") then Msg2Tong(nTongId, format("Chúc mừng <color=yellow>%s<color> đã nhận được <color=yellow>%s<color>",GetName(),"Thần bí khoáng thạch")) end end},

}

FreedomEvent2010.tbClothAwardNormal =
{
	{szName="Ba lô Con Cóc", tbProp={6,1,2308,1,0,0}, nRate=18, nExpiredTime = 20100607},
	{szName="Ngũ Hành Kỳ Thạch", tbProp={6,1,2125,1,0,0}, nRate=20},
	{szName="Chiếc gậy Trường Sơn", tbProp={6,1,2298,1,0,0}, nRate=10, nExpiredTime = 20100607, pFun=function() LG_ApplyDoScript(1, "", "", "\\script\\event\\msg2allworld.lua", "battle_msg2allworld", format("Chúc mừng <color=yellow>%s<color> đã nhận được <color=yellow>%s<color>",GetName(),"Chiếc gậy Trường Sơn") , "", "") local szTong, nTongId = GetTongName() if(szTong ~= nil and szTong ~= "") then Msg2Tong(nTongId, format("Chúc mừng <color=yellow>%s<color> đã nhận được <color=yellow>%s<color>",GetName(),"Chiếc gậy Trường Sơn")) end end},
	{szName="Tiên Thảo Lộ đặc biệt", tbProp={6,1,1181,1,0,0}, nRate=2},
	{szName="Thiết La Hán", tbProp={6,1,23,1,0,0}, nRate=5},
	{szName="Bàn Nhược Tâm Kinh", tbProp={6,1,12,1,0,0}, nRate=2},
	{szName="Thép Tinh Luyện(cấp 3)", tbProp={6,1,2293,3,0,0}, nRate=8, nExpiredTime = 20100607},
	{szName="Thép Tinh Luyện(cấp 4)", tbProp={6,1,2293,4,0,0}, nRate=5, nExpiredTime = 20100607},
	{szName="Thép Tinh Luyện(cấp 5)", tbProp={6,1,2293,5,0,0}, nRate=1, nExpiredTime = 20100607},
	{szName="Tăng mão kim bài", tbProp={6,1,2203,1,0,0}, nRate=0.5,},
	{szName="U lung kim bài", tbProp={6,1,2204,1,0,0}, nRate=0.3,},
	{szName="Ma sát kim bài", tbProp={6,1,2205,1,0,0}, nRate=0.3,},
	{szName="Địch khái kim bài", tbProp={6,1,2206,1,0,0}, nRate=0.5,},
	{szName="Hám Thiên Kim Bài", tbProp={6,1,2237,1,0,0}, nRate=1,},
	{szName="Thiên Quang Kim Bài", tbProp={6,1,2238,1,0,0}, nRate=1,},
	{szName="Tân Bích Hải Kim Bài", tbProp={6,1,2239,1,0,0}, nRate=0.6,},
	{szName="Vô Ma Kim Bài", tbProp={6,1,2240,1,0,0}, nRate=1.2,},
	{szName="Lăng Nhạc Kim Bài", tbProp={6,1,2241,1,0,0}, nRate=1.2,},
	{szName="Sương Tinh Kim Bài", tbProp={6,1,2242,1,0,0}, nRate=0.8,},
	{szName="Khiêu chiến Lễ bao", tbProp={6,1,2006,1,0,0}, nRate=11.26},
	{szName="Kim Quang Bắc Kinh Chi Mộng", tbProp={0,197},nQuality=1, nRate=0.02,pFun=function() LG_ApplyDoScript(1, "", "", "\\\\script\\event\\msg2allworld.lua", "battle_msg2allworld", format("Chúc mừng <color=yellow>%s<color> đã nhận được <color=yellow>%s<color>",GetName(),"Kim Quang Bắc Kinh Chi Mộng") , "", "") local szTong, nTongId = GetTongName() if(szTong ~= nil and szTong ~= "") then Msg2Tong(nTongId, format("Chúc mừng <color=yellow>%s<color> đã nhận được <color=yellow>%s<color>",GetName(),"Kim Quang Bắc Kinh Chi Mộng")) end end},
	{szName="Kim Quang Nhã Điển Chi Hồn", tbProp={0,202},nQuality=1, nRate=0.02,pFun=function() LG_ApplyDoScript(1, "", "", "\\script\\event\\msg2allworld.lua", "battle_msg2allworld", format("Chúc mừng <color=yellow>%s<color> đã nhận được <color=yellow>%s<color>",GetName(),"Kim Quang Nhã Điển Chi Hồn") , "", "") local szTong, nTongId = GetTongName() if(szTong ~= nil and szTong ~= "") then Msg2Tong(nTongId, format("Chúc mừng <color=yellow>%s<color> đã nhận được <color=yellow>%s<color>",GetName(),"Kim Quang Nhã Điển Chi Hồn")) end end},
	{szName="Thần bí khoáng thạch", tbProp={6,1,398,1,0,0}, nRate=0.3,pFun=function() LG_ApplyDoScript(1, "", "", "\\script\\event\\msg2allworld.lua", "battle_msg2allworld", format("Chúc mừng <color=yellow>%s<color> đã nhận được <color=yellow>%s<color>",GetName(),"Thần bí khoáng thạch") , "", "") local szTong, nTongId = GetTongName() if(szTong ~= nil and szTong ~= "") then Msg2Tong(nTongId, format("Chúc mừng <color=yellow>%s<color> đã nhận được <color=yellow>%s<color>",GetName(),"Thần bí khoáng thạch")) end end},
	{szName="Huyền Tinh Khoáng Thạch (cấp 6) ", tbProp={6,1,147,6,0,0}, nRate=5},
	{szName="Huyền Tinh Khoáng Thạch (cấp 7) ", tbProp={6,1,147,7,0,0}, nRate=3},
	{szName="Huyền Tinh Khoáng Thạch (cấp 8) ", tbProp={6,1,147,8,0,0}, nRate=2},
}

function FreedomEvent2010:IsActive()
	local now = tonumber(GetLocalDate("%Y%m%d"));
	if (now >= self.END_DATE or now < self.START_DATE) then
		return 0;
	end
	return 1;
end

function FreedomEvent2010:IsActive1()
	local now = tonumber(GetLocalDate("%Y%m%d"));
	if (now >= self.END_DATE1 or now < self.START_DATE) then
		return 0;
	end
	return 1;
end

function FreedomEvent2010:LingFanSoldierItemDlg()
	local now = tonumber(GetLocalDate("%Y%m%d"));
	local tbSay = {};
	tbSay[1] = "Chào mừng ngày đất nước được giải phóng!";
	if (now < self.END_DATE1) then
		tinsert(tbSay, format("Mua [%s]/#FreedomEvent2010:BuyItem('%s')","Cuộn Vải Hảo Hạng","Cuộn Vải Hảo Hạng"));
	end
	tinsert(tbSay, format("Đổi [%s]/#FreedomEvent2010:BuyCotDlg()","Chiếc võng Trường Sơn"));
	
	tinsert(tbSay, "Rời khỏi/OnExit");
	CreateTaskSay(tbSay);
end

function FreedomEvent2010:LingFanPlantItemDlg()
	local now = tonumber(GetLocalDate("%Y%m%d"));
	local tbSay = {};
	tbSay[1] = "Chào mừng ngày đất nước được giải phóng!";
	if (now < self.END_DATE1) then
		tinsert(tbSay, format("Mua [%s]/#FreedomEvent2010:BuyItem('%s')","Hạt Thiên Tuế","Hạt Thiên Tuế"));
		tinsert(tbSay, format("Mua [%s]/#FreedomEvent2010:BuyItem('%s')","Túi Phân Bón","Túi Phân Bón"));
		tinsert(tbSay, format("Mua [%s]/#FreedomEvent2010:BuyItem('%s')","Thùng Nước","Thùng Nước"));
		tinsert(tbSay, format("Mua [%s]/#FreedomEvent2010:BuyItem('%s')","Thuốc Trừ Sâu","Thuốc Trừ Sâu"));
	end
	
	tinsert(tbSay, "Rời khỏi/OnExit");
	CreateTaskSay(tbSay);
end

function FreedomEvent2010:LiGuanEventItemDlg()
	local now = tonumber(GetLocalDate("%Y%m%d"));
	local tbSay = {};
	tbSay[1] = "Chào mừng ngày đất nước được giải phóng!";
	if (now < self.END_DATE1) then
		tinsert(tbSay, format("Đổi [%s]/#FreedomEvent2010:BuyItem('%s')","Chiếc Mũ Chiến Sĩ","Chiếc Mũ Chiến Sĩ"));
		tinsert(tbSay, format("Đổi [%s]/#FreedomEvent2010:BuyItem('%s')","Đôi Giày Bộ Đội","Đôi Giày Bộ Đội"));
		tinsert(tbSay, format("Đổi [%s]/#FreedomEvent2010:BuyItem('%s')","Tấm áo Chiến Sĩ","Tấm áo Chiến Sĩ"));
	end
	
	tinsert(tbSay, "Rời khỏi/OnExit");
	CreateTaskSay(tbSay);
end

function FreedomEvent2010:BuyCotDlg()
	local tbSay = {};
	tbSay[1] = "Có thể sử dụng 4 cách để đổi <enter>5huyền tinh khoáng thạch(cấp5)+1thủy tinh+1Ba lô Con Cóc<enter>3huyền tinh khoáng thạch(cấp6)+1thủy tinh+1Ba lô Con Cóc<enter>2huyền tinh khoáng thạch(cấp7)+1thủy tinh+1Ba lô Con Cóc<enter>1huyền tinh khoáng thạch(cấp8)+1thủy tinh+1Ba lô Con Cóc";
	tinsert(tbSay, format("Cách đổi 1/#FreedomEvent2010:BuyItem('%s')","Chiếc võng Trường Sơn 1"));
	tinsert(tbSay, format("Cách đổi 2/#FreedomEvent2010:BuyItem('%s')","Chiếc võng Trường Sơn 2"));
	tinsert(tbSay, format("Cách đổi 3/#FreedomEvent2010:BuyItem('%s')","Chiếc võng Trường Sơn 3"));
	tinsert(tbSay, format("Cách đổi 4/#FreedomEvent2010:BuyItem('%s')","Chiếc võng Trường Sơn 4"));
	tinsert(tbSay, "Rời khỏi/OnExit");
	CreateTaskSay(tbSay);
end

function FreedomEvent2010:LongerEventItemDlg()
	local tbSay = {};
	tbSay[1] = "<#><npc>Bé Long: Đại hiệp có thấy ta dễ thương không. ồ những viên đá này đẹp quá, đại hiệp muốn đổi lấy vật phẩm gì trong kho bảo vật của gia đình ta";
	tinsert(tbSay, format("Đổi [%s]/#FreedomEvent2010:BuyItem('%s')","Nhất Kỷ Càn Khôn Phù","Nhất Kỷ Càn Khôn Phù"));
	tinsert(tbSay, format("Đổi [%s]/#FreedomEvent2010:BuyItem('%s')","Mặt nạ quỷ ảnh","Mặt nạ quỷ ảnh"));
	tinsert(tbSay, format("Đổi [%s]/#FreedomEvent2010:BuyItem('%s')","Mặt nạ cửu mệnh","Mặt nạ cửu mệnh"));
	tinsert(tbSay, "Rời khỏi/OnExit");
	CreateTaskSay(tbSay);
end

function FreedomEvent2010:BuyItem(szItem)
	local tbItem = self.tbBuyItem[szItem];
	if (tbItem) then
		if (tbItem.pCompos == nil) then
			tbItem.pCompos = tbActivityCompose:new(tbItem.tbFormula, format("Mua [%s]", szItem));
		end
			tbItem.pCompos:ComposeDailog(1);
	end
end
