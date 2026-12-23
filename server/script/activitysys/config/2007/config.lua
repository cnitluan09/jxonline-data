---------------Youtube PGaming---------------
Include("\\script\\activitysys\\config\\2007\\variables.lua")
local nYear  = tonumber(date("%y"));
local nTime = "20"..nYear.."0801"
tbConfig = {}
tbConfig[1] =
{
	nId = 1,
	szMessageType = "ServerStart",
	szName = "Init Npc",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ThisActivity:InitNpc",	{nil} },
	},
}
tbConfig[2] = 
{
	nId = 2,
	szMessageType = "NpcOnDeath",
	szName = "Đánh quái rớt nguyên liệu",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{	
		{"NpcFunLib:CheckInMap",	{"321,322,75,227,340,93"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"NpcFunLib:DropSingleItem",	{{tbProp={6,1,30131,1,0,0},nExpiredTime=nTime,},1,"2"} },
	},
}
tbConfig[3] = --Tống kim 1000 điểm
{
	nId = 3,
	szMessageType = "FinishSongJin",
	szName = "Tống kim cao cấp 1000 điểm",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {-2,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{1000,">="} },
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{3000,"<"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30132,1,0,0},nExpiredTime=nTime,},20,"EventVuLanBaoHieu\tTongKim1000"} },
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "TongKim1000", "20 Nụ Hoa Hồng Đỏ", 1}},
	},
}
tbConfig[4] = --Tống kim 3000 điểm
{
	nId = 4,
	szMessageType = "FinishSongJin",
	szName = "Tống kim cao cấp 3000 điểm",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {-2,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{3000,">="} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30132,1,0,0},nExpiredTime=nTime,},40,"EventVuLanBaoHieu\tTongKim3000"} },
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "TongKim3000", "40 Nụ Hoa Hồng Đỏ", 1}},
	},
}
tbConfig[5] =
{
	nId = 5,
	szMessageType = "Chuanguan",
	szName = "Vượt qua ải 17",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"17"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30132,1,0,0},nExpiredTime=nTime,},15,"EventVuLanBaoHieu\tVuotAi17"} },
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "VuotAi17", "15 Nụ Hoa Hồng Đỏ", 1}},
	},
}
tbConfig[6] =
{
	nId = 6,
	szMessageType = "Chuanguan",
	szName = "Vượt qua ải 28",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"28"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30132,1,0,0},nExpiredTime=nTime,},25,"EventVuLanBaoHieu\tVuotAi28"} },
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "VuotAi28", "25 Nụ Hoa Hồng Đỏ", 1}},
	},
}
tbConfig[7] = --Thủy tặc đầu lĩnh
{
	nId = 7,
	szMessageType = "NpcOnDeath",
	szName = "Giết chết 1 thủy tặc đầu lĩnh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckBoatBoss",	{nil} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30132,1,0,0},nExpiredTime=nTime,},10,"EventVuLanBaoHieu\tTieuDietThuyTacDauLinh"} },
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "TieuDietThuyTacDauLinh", "10 Nụ Hoa Hồng Đỏ", 1}},
	},
}
tbConfig[8] = --thuỷ tặc đại đầu lĩnh
{
	nId = 8,
	szMessageType = "NpcOnDeath",
	szName = "Tiêu diệt thuỷ tặc đại đầu lĩnh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
		{"NpcFunLib:CheckId",	{"1692"} },
		{"NpcFunLib:CheckInMap",	{"337,338,339"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30132,1,0,0},nExpiredTime=nTime,},20,"EventVuLanBaoHieu\tTieuDietThuyTacDaiDauLinh"} },
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "TieuDietThuyTacDaiDauLinh", "20 Nụ Hoa Hồng Đỏ", 1}},
	},
}
tbConfig[9] = --Viêm đế
{
	nId = 9,
	szMessageType = "YDBZguoguan",
	szName = "Vượt qua ải Viêm Đế thứ 10",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {10},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30132,1,0,0},nExpiredTime=nTime,},30,"EventVuLanBaoHieu\tVuotAiViemDe10"} },
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "VuotAiViemDe10", "30 Nụ Hoa Hồng Đỏ", 1}},
	},
}
tbConfig[10] = --Boss thế giới
{
	nId = 10,
	szMessageType = "NpcOnDeath",
	szName = "Tiêu diệt boss thế giới",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckWorldBoss",	{nil} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30132,1,0,0},nExpiredTime=nTime,},50,"EventVuLanBaoHieu\tTieuDietBossTheGioi"} },
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "TieuDietBossTheGioi", "50 Nụ Hoa Hồng Đỏ", 1}},
	},
}
tbConfig[11] = --boss sát thủ
{
	nId = 11,
	szMessageType = "NpcOnDeath",
	szName = "Nhiệm vụ sát thủ cấp 90",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
		{"NpcFunLib:CheckKillerdBoss",	{90} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30132,1,0,0},nExpiredTime=nTime,},5,"EventVuLanBaoHieu\tTieuDietBossSátThủ"} },
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "TieuDietBossSatThu", "5 Nụ Hoa Hồng Đỏ", 1}},
	},
}
----add dòng đối thoại npc
tbConfig[12] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 12,
	szMessageType = "ClickNpc",
	szName = "Bấm vào Chưởng Đăng Cung Nữ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Chưởng Đăng Cung Nữ"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Ta muốn đổi Cửu Tiên Ngự Yến",13} },		
	},
}
----Ghép nguyên liệu
tbConfig[13] = --đổi Cửu Tiên Ngự Yến
{
	nId = 13,
	szMessageType = "CreateCompose",
	szName = "Đổi Cửu Tiên Ngự Yến",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Cửu Tiên Ngự Yến",1,1,1,0.02},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"Đẳng cấp của ngươi không đủ, lần sau hãy đến nhé!",">="} },
		{"AddOneMaterial",	{"Nụ Hoa Hồng Đỏ",{tbProp={6,1,30132,-1,-1,-1},nExpiredTime=nTime,},1} },
	},
	tbActition = 
	{
		{"ThisActivity:GiveRedRoseBud", {nil}},		
	},
}
tbConfig[14] = --Đối thoại Mục Kiều Liên
{
	nId = 14,
	szMessageType = "ClickNpc",
	szName = "Bấm vào Mục Kiều Liên",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Mục Kiều Liên"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Hợp thành Thúy Tựu Hồ Tiên",15} },
		{"AddDialogOpt",	{"Tặng Hoa Hồng Đỏ",16} },
		{"AddDialogOpt",	{"Tặng Cửu Tiên Ngự Yến",18} },
	},
}
tbConfig[15] = --đổi Thúy Tựu Hồ Tiên
{
	nId = 15,
	szMessageType = "CreateCompose",
	szName = "Đổi Thúy Tựu Hồ Tiên",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Thúy Tựu Hồ Tiên",1,1,1,0.02},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"Đẳng cấp của ngươi không đủ, lần sau hãy đến nhé!",">="} },
		{"AddOneMaterial",	{"Hoa Hồng Đỏ",{tbProp={6,1,30131,-1,-1,-1},nExpiredTime=nTime,},5} },
		{"AddOneMaterial",	{"Cửu Tiên Ngự Yến",{tbProp={6,1,30128,-1,-1,-1},nExpiredTime=nTime,},1} },
		{"AddOneMaterial",	{"Hải Vị Bồng Lai",{tbProp={6,1,30129,-1,-1,-1},nExpiredTime=nTime,},1} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30130,1,0,0},nExpiredTime=nTime,},1,"EventVuLanBaoHieu\tGhepThuyTuuHoTien"} },
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "GhepThuyTuuHoTien", "1 Thúy Tựu Hồ Tiên", 1}},
	},
}
tbConfig[16] = --tặng hoa hồng
{
	nId = 16,
	szMessageType = "CreateCompose",
	szName = "Tặng Hoa Hồng Đỏ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Tặng Hoa Hồng Đỏ",1,1,1,0.02},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"Đẳng cấp của ngươi không đủ, lần sau hãy đến nhé!",">="} },
		{"AddOneMaterial",	{"Hoa Hồng Đỏ",{tbProp={6,1,30131,-1,-1,-1},nExpiredTime=nTime,},1} },
		{"ThisActivity:CheckGiveRedRoseLimit", {nil}},
	},
	tbActition = 
	{
		{"ThisActivity:GiveRedRose", {nil}},
	},
}
tbConfig[17] = --sử dụng Thúy Tựu Hồ Tiên
{
	nId = 17,
	szMessageType = "ItemScript",
	szName = "Sử dụng Thúy Tựu Hồ Tiên",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,30130,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"Đẳng cấp của ngươi không đủ, không thể sử dụng vật phẩm",">="} },
		{"PlayerFunLib:VnCheckInCity", {"default"}},
		{"PlayerFunLib:CheckFreeBagCell",	{1,"default"} },
		{"ThisActivity:TTHT_Limit", {nil}},
	},
	tbActition = 
	{
		{"ThisActivity:Use_TTHT", {nil}},		
	},
}
tbConfig[18] = --tặng Cửu Tiên Ngự Yến
{
	nId = 18,
	szMessageType = "CreateCompose",
	szName = "Tặng Cửu Tiên Ngự Yến",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Tặng Cửu Tiên Ngự Yến",1,1,1,0.02},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"Đẳng cấp của ngươi không đủ, lần sau hãy đến nhé!",">="} },
		{"ThisActivity:GiveCuuTienLimit", {nil}},
		{"AddOneMaterial",	{"Cửu Tiên Ngự Yến",{tbProp={6,1,30128,-1,-1,-1},nExpiredTime=nTime,},1} },		
	},
	tbActition = 
	{
		{"ThisActivity:GiveCuuTien", {nil}},
	},
}
tbConfig[19] = --?ằáửẽáẵÚ
{
	nId = 19,
	szMessageType = "NpcOnDeath",
	szName = "´òạệàôÂọểaÍã",
	nStartDate = nil, 
        nEndDate = nil, 
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckNormalMonster",	{"10,20,30,40,50,60,70,80"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"NpcFunLib:DropSingleItem",	{{tbProp={6,1,30131,1,0,0},nExpiredTime=nTime,},1,"2"} },
	},
}
tbConfig[20] = --?ằáửẽáẵÚ
{
	nId = 20,
	szMessageType = "NpcOnDeath",
	szName = "´òạệàôÂọÁôÅº±u",
	nStartDate = nil, 
        nEndDate = nil, 
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckNormalMonster",	{"90"} },
		{"NpcFunLib:CheckInMap",	{"322,321,144,124,93"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"NpcFunLib:DropSingleItem",	{{tbProp={6,1,30131,1,0,0},nExpiredTime=nTime,},1,"2"} },
	},
}
tbConfig[21] = --一个细节
{
	nId = 21,
	szMessageType = "ClickNpc",
	szName = "click lingfan",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Hàng rong"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"default",">="} },
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Mua Hải Vị Bồng Lai",22} },
	},
}
tbConfig[22] = --一个细节
{
	nId = 22,
	szMessageType = "CreateCompose",
	szName = "buy basket",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Mua Hải Vị Bồng Lai",1,1,1,0.02,0,50},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"default",">="} },
		{"AddOneMaterial",	{"Ngân lượng",{nJxb=1},300000} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,30129,1,0,0},},1,"[Event_Mừng Sinh Nhật VLTK] [Bánh Sinh Nhật]"} },
	},
}