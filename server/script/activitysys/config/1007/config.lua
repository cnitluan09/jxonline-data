Include("\\script\\activitysys\\config\\1007\\variables.lua")
tbConfig = {}

--Cách kiếm nguyên liệu trong các hoạt động
tbConfig[1] = --Tống kim 1000 điểm
{
	nId = 1,
	szMessageType = "FinishSongJin",
	szName = "Tống kim cao cấp 1000 điểm",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {-2,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{1000,">="} },
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{3000,"<"} },
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30153,1,0,0},nExpiredTime=nItemExpiredTime,},20,"Event_PNVN", "TongKim1000"} },
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "TongKim1000", "20 Hoàng Thạch", 1}},
	},
}

tbConfig[2] = --Tống kim 3000 điểm
{
	nId = 2,
	szMessageType = "FinishSongJin",
	szName = "Tống kim cao cấp 3000 điểm",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {-2,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{3000,">="} },
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30153,1,0,0},nExpiredTime=nItemExpiredTime,},40,"Event_PNVN", "TongKim3000"} },
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "TongKim3000", "40 Hoàng Thạch", 1}},
	},
}

tbConfig[3] =		--Vượt ải 17
{
	nId = 3,
	szMessageType = "Chuanguan",
	szName = "Vượt qua ải 17",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"17"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30153,1,0,0},nExpiredTime=nItemExpiredTime,},15,"Event_PNVN", "VuotAi17"} },
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "VuotAi17", "15 Hoàng Thạch", 1}},
	},
}

tbConfig[4] =  				--Vượt ải 28
{
	nId = 4,
	szMessageType = "Chuanguan",
	szName = "Vượt qua ải 28",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"28"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30153,1,0,0},nExpiredTime=nItemExpiredTime,},30,"Event_PNVN", "VuotAi28"} },
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "VuotAi28", "30 Hoàng Thạch", 1}},
	},
}

tbConfig[5] = --Thủy tặc đầu lĩnh
{
	nId = 5,
	szMessageType = "NpcOnDeath",
	szName = "Giết chết 1 thủy tặc đầu lĩnh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckBoatBoss",	{nil} },
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30153,1,0,0},nExpiredTime=nItemExpiredTime,},20,"Event_PNVN", "TieuDietThuyTacDauLinh"} },
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "TieuDietThuyTacDauLinh", "20 Hoàng Thạch", 1}},
	},
}

tbConfig[6] = --thuỷ tặc đại đầu lĩnh
{
	nId = 6,
	szMessageType = "NpcOnDeath",
	szName = "Tiêu diệt thuỷ tặc đại đầu lĩnh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
		{"NpcFunLib:CheckId",	{"1692"} },
		{"NpcFunLib:CheckInMap",	{"337,338,339"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30153,1,0,0},nExpiredTime=nItemExpiredTime,},30,"Event_PNVN", "TieuDietThuyTacDaiDauLinh"} },
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "TieuDietThuyTacDaiDauLinh", "30 Hoàng Thạch", 1}},
	},
}

tbConfig[7] = --Viêm đế - vượt ải thứ 10
{
	nId = 7,
	szMessageType = "YDBZguoguan",
	szName = "Vượt qua ải Viêm Đế thứ 10",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {10},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30153,1,0,0},nExpiredTime=nItemExpiredTime,},30,"Event_PNVN", "VuotAiViemDe10"} },
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "VuotAiViemDe10", "30 Hoàng Thạch", 1}},
	},
}
tbConfig[8] = --Boss Hoàng Kim
{
	nId = 8,
	szMessageType = "NpcOnDeath",
	szName = "Tiêu diệt boss Hoàng Kim",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckWorldBoss",	{nil} },
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30153,1,0,0},nExpiredTime=nItemExpiredTime,},30,"Event_PNVN", "TieuDietBossTheGioi"} },
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "TieuDietBossTheGioi", "30 Hoàng Thạch", 1}},
	},
}
tbConfig[9] = --boss sát thủ
{
	nId = 9,
	szMessageType = "NpcOnDeath",
	szName = "Nhiệm vụ sát thủ cấp 90",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
		{"NpcFunLib:CheckKillerdBoss",	{90} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30153,1,0,0},nExpiredTime=nItemExpiredTime,},5,"Event_PNVN", "TieuDietBossSátThủ"} },
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "TieuDietBossSatThu", "5 Hoàng Thạch", 1}},
	},
}

---Đối thoại với Npc
tbConfig[10] =
{
	nId = 10,
	szMessageType = "ClickNpc",
	szName = "Bấm vào Tiểu Phương",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Tiểu Phương"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Nộp Hoàng Thạch",12} },
		{"AddDialogOpt",	{"Hợp thành Băng Tinh Thạch",11} },
	},
}

tbConfig[11] = --Hợp thành Băng Tinh Thạch
{
	nId = 11,
	szMessageType = "CreateCompose",
	szName = "Hợp thành Băng Tinh Thạch",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Băng Tinh Thạch",1,1,1,0.02},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"Đẳng cấp của ngươi chưa đủ 150, không thể tham gia hoạt động này",">="} },
		{"PlayerFunLib:CheckFreeBagCell",	{5,"default"} },
		{"AddOneMaterial",	{"Hoàng Thạch",{tbProp={6,1,30153,-1,-1,-1},nExpiredTime=nItemExpiredTime,},1} },
		{"AddOneMaterial",	{"Thiên Tinh Thạch",{tbProp={6,1,30154,-1,-1,-1},nExpiredTime=nItemExpiredTime,},1} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30155,1,0,0},nExpiredTime=nItemExpiredTime,},1,"Event_PNVN", "GhepBangTinhThach"} },
		--{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "Hợp thành Băng Tinh Thạch", "1 Băng Tinh Thạch", 1}},
	},
}

tbConfig[12] = --Nộp vật phẩm Hoàng Thạch
{
	nId = 12,
	szMessageType = "CreateCompose",
	szName = "Nộp vật phẩm Hoàng Thạch",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Nộp vật phẩm Hoàng Thạch",1,1,1,0.02},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"Đẳng cấp của ngươi chưa đủ 150, không thể tham gia hoạt động này",">="} },
		{"ThisActivity:HandInHoangThachLimit", {nil}},
		{"AddOneMaterial",	{"Hoàng Thạch",{tbProp={6,1,30153,-1,-1,-1},nExpiredTime=nItemExpiredTime,},1} },		
	},
	tbActition = 
	{
		{"ThisActivity:HandInHoangThach", {nil}},
	},
}

tbConfig[13] = --sử dụng Băng Tinh Thạch
{
	nId = 13,
	szMessageType = "ItemScript",
	szName = "Sử dụng Băng Tinh Thạch",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,30155,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:VnCheckInCity", {"default"}},
		{"PlayerFunLib:CheckTotalLevel",	{150,"Đẳng cấp của ngươi không đủ, không thể sử dụng vật phẩm",">="} },
		{"PlayerFunLib:CheckFreeBagCell",	{5,"default"} },		
		{"ThisActivity:UseBTT_Limit", {nil}},
	},
	tbActition = 
	{
		{"ThisActivity:Use_BTT", {nil}},		
	},
}
