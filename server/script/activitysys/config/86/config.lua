Include("\\script\\activitysys\\config\\86\\variables.lua")
tbConfig = {}

tbConfig[1] = --一个细节
{
	nId = 1,
	szMessageType = "Chuanguan",
	szName = "闯关过第28关",
	nStartDate = 201802060000,
	nEndDate  = 201803100000,
	tbMessageParam = {"28"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
--		{"PlayerFunLib:GetItem",	{{tbProp={4,417,1,1,0,0,0},nBindState = -2},2,"Event_QuocKhanhVN","VuotAi28NhanTienDong"}},
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1652,1,0,0},nExpiredTime=20180310,},20,"Event_QuocKhanhVN","VuotAi28NhanTienDong"}},		
		{"tbVngTransLog:Write", {strQK_TranslogFolder, nQK_PromotionID, "VuotAi28", "20 Túi Mừng Xuân", 1}},
	},
}
tbConfig[2] = --一个细节
{
	nId = 2,
	szMessageType = "NpcOnDeath",
	szName = "风陵渡杀死水贼头领",
	nStartDate = 201802060000,
	nEndDate  = 201803100000,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
		{"NpcFunLib:CheckBoatBoss",	{nil} },
	},
	tbActition = 
	{
--		{"PlayerFunLib:GetItem",	{{tbProp={4,417,1,1,0,0,0},nBindState = -2},1,"Event_QuocKhanhVN","TieuDietThuyTacDauLinhNhanDayThung"}},
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1652,1,0,0},nExpiredTime=20180310,},10,"Event_QuocKhanhVN","TieuDietThuyTacDauLinhNhanDayThung"}},
		{"tbVngTransLog:Write", {strQK_TranslogFolder, nQK_PromotionID, "10 Túi Mừng Xuân", 1}},
	},
}

tbConfig[3] = --一个细节
{
	nId = 3,
	szMessageType = "YDBZguoguan",
	szName = "炎帝闯过第十关",
	nStartDate = 201802060000,
	nEndDate  = 201803100000,
	tbMessageParam = {10},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
--		{"PlayerFunLib:GetItem",	{{tbProp={4,417,1,1,0,0,0},nBindState = -2},5,"Event_QuocKhanhVN","VuotAiViemDe10NhanDayThung"} },
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1652,1,0,0},nExpiredTime=20180310,},50,"Event_QuocKhanhVN","VuotAiViemDe10NhanDayThung"} },		
		{"tbVngTransLog:Write", {strQK_TranslogFolder, nQK_PromotionID, "20 Túi Mừng Xuân", 1}},
	},
}

tbConfig[4] = --一个细节
{
	nId = 4,
	szMessageType = "NpcOnDeath",
	szName = "杀死黄金BOSS",
	nStartDate = 201802060000,
	nEndDate  = 201803100000,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
		{"NpcFunLib:CheckWorldBoss",	{nil} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1652,1,0,0},nExpiredTime=20180310,},50,"Event_QuocKhanhVN","TieuDietBossTheGioi"} },
		{"tbVngTransLog:Write", {strQK_TranslogFolder, nQK_PromotionID, "TieuDietBossTheGioi", "20 Túi Mừng Xuân", 1}},
	},
}
tbConfig[5] = --一个细节
{
	nId = 5,
	szMessageType = "NpcOnDeath",
	szName = "fenglingdu_bigboatboss",
	nStartDate = 201802060000,
	nEndDate  = 201803100000,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{90,"",">="} },
		{"NpcFunLib:CheckId",	{"1692"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1652,1,0,0},nExpiredTime=20180310,},10,"Event_QuocKhanhVN","TieuDietThuyTacDauLinhNhanDayThung"}},
		{"tbVngTransLog:Write", {strQK_TranslogFolder, nQK_PromotionID, "10 Túi Mừng Xuân", 1}},
	},
}
tbConfig[6] = --一个细节
{
	nId = 6,
	szMessageType = "FinishSongJin",
	szName = "Tống kim cao cấp kết thúc tặng lưới đánh cá (thắng)",
	nStartDate = 201802060000,
	nEndDate  = 201803100000,
	tbMessageParam = {1,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{1000,">="} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1652,1,0,0},nExpiredTime=20180310,},20,"[Hoạt động trung thu] [Tống Kim sản sinh lưới đánh cá]"} },
		{"tbVngTransLog:Write", {strQK_TranslogFolder, nQK_PromotionID, "20 Túi Mừng Xuân", 1}},
	},
}
tbConfig[7] = --一个细节
{
	nId = 7,
	szMessageType = "FinishSongJin",
	szName = "Tống kim cao cấp kết thúc tặng lưới đánh cá (hòa)",
	nStartDate = 201802060000,
	nEndDate  = 201803100000,
	tbMessageParam = {0,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{1000,">="} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1652,1,0,0},nExpiredTime=20180310,},15,"[Hoạt động trung thu] [Tống Kim sản sinh lưới đánh cá]"} },
		{"tbVngTransLog:Write", {strQK_TranslogFolder, nQK_PromotionID, "15 Túi Mừng Xuân", 1}},		
	},
}
tbConfig[8] = --一个细节
{
	nId = 8,
	szMessageType = "FinishSongJin",
	szName = "Tống kim cao cấp kết thúc tặng lưới đánh cá (thua)",
	nStartDate = 201802060000,
	nEndDate  = 201803100000,
	tbMessageParam = {-1,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{1000,">="} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1652,1,0,0},nExpiredTime=20180310,},10,"[Hoạt động trung thu] [Tống Kim sản sinh cần câu cá]"} },
		{"tbVngTransLog:Write", {strQK_TranslogFolder, nQK_PromotionID, "10 Túi Mừng Xuân", 1}},		
	},
}
tbConfig[9] = --一个细节
{
	nId = 9,
	szMessageType = "ClickNpc",
	szName = "Vạn Lộc",
	nStartDate = 201802060000,
	nEndDate  = 201803100000,
	tbMessageParam = {"Vạn Lộc"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Hợp Thành Bánh Chưng",16} },
		{"AddDialogOpt",	{"Đổi Thủy Tinh Lấy Vật Phẩm Event",10} },		
	},
}
tbConfig[10] = --一个细节
{
	nId = 10,
	szMessageType = "CreateDialog",
	szName = "Đổi quà noel",
	nStartDate = 201802060000,
	nEndDate  = 201803100000,
	tbMessageParam = {"<npc>Các hạ muốn đổi loại nào?"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Đổi Tử Thủy Tinh",11} },
		{"AddDialogOpt",	{"Đổi Tử Lam Tinh",12} },
		{"AddDialogOpt",	{"Đổi Tử Lục Tinh",13} },
		{"AddDialogOpt",	{"Đổi Tử Tinh Hồng Bảo Thạch",14} },
		{"AddDialogOpt",	{"Đổi Hành Hiệp Lệnh",15} },	
	},
}


tbConfig[11] = --一个细节
{
	nId = 11,
	szMessageType = "CreateCompose",
	szName = "Hợp thành Trả Cá Thường",
	nStartDate = 201802060000,
	nEndDate  = 201803100000,
	tbMessageParam = {"Trả Cá Thường",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"1 Tử Thủy Tinh",{tbProp={4,239,1,1,0,0,0},},1} },
		{"lib:CheckDay",	{20180106, 20180310, "Thời hạn đổi đã kết thúc"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,4688,1,0,0},nExpiredTime=20180310,},1,"[Hoạt động Túi Mừng Xuân]"} },
	},
}

tbConfig[12] = --一个细节
{
	nId = 12,
	szMessageType = "CreateCompose",
	szName = "Hợp thành Trả Cá Thường",
	nStartDate = 201802060000,
	nEndDate  = 201803100000,
	tbMessageParam = {"Trả Cá Thường",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"1 Lam Thủy Tinh",{tbProp={4,238,1,1,0,0,0},},1} },
		{"lib:CheckDay",	{20180106, 20180310, "Thời hạn đổi đã kết thúc"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,4688,1,0,0},nExpiredTime=20180310,},1,"[Hoạt động Túi Mừng Xuân]"} },
	},
}

tbConfig[13] = --一个细节
{
	nId = 13,
	szMessageType = "CreateCompose",
	szName = "Hợp thành Trả Cá Thường",
	nStartDate = 201802060000,
	nEndDate  = 201803100000,
	tbMessageParam = {"Trả Cá Thường",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"1 Lục Thủy Tinh",{tbProp={4,240,1,1,0,0,0},},1} },
		{"lib:CheckDay",	{20180106, 20180310, "Thời hạn đổi đã kết thúc"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,4688,1,0,0},nExpiredTime=20180310,},1,"[Hoạt động Túi Mừng Xuân]"} },
	},
}

tbConfig[14] = --一个细节
{
	nId = 14,
	szMessageType = "CreateCompose",
	szName = "Hợp thành Trả Cá Thường",
	nStartDate = 201802060000,
	nEndDate  = 201803100000,
	tbMessageParam = {"Trả Cá Thường",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"1 Tinh Hồng Bảo Thạch",{tbProp={4,353,1,1,0,0,0},},1} },
		{"lib:CheckDay",	{20180106, 20180310, "Thời hạn đổi đã kết thúc"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,4688,1,0,0},nExpiredTime=20180310,},1,"[Hoạt động Túi Mừng Xuân]"} },
	},
}
tbConfig[15] = --一个细节
{
	nId = 15,
	szMessageType = "CreateCompose",
	szName = "Hợp thành Trả Cá Thường",
	nStartDate = 201802060000,
	nEndDate  = 201803100000,
	tbMessageParam = {"Trả Cá Thường",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Hành Hiệp Lệnh",{tbProp={6,1,2566,1,0,0},},10} },
		{"lib:CheckDay",	{20180106, 20180310, "Thời hạn đổi đã kết thúc"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,4688,1,0,0},nExpiredTime=20180310,},1,"[Hoạt động Túi Mừng Xuân]"} },
	},
}
tbConfig[16] = --一个细节
{
	nId = 16,
	szMessageType = "CreateDialog",
	szName = "Đổi quà noel",
	nStartDate = 201802060000,
	nEndDate  = 201803100000,
	tbMessageParam = {"<npc>Các hạ muốn đổi loại nào?"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
	{"AddDialogOpt",	{"Làm Bánh Chưng Thường",17} },
	{"AddDialogOpt",	{"Làm Bánh Chưng Thượng Hạng",18} },
	},
}

tbConfig[17] = --一个细节
{
	nId = 17,
	szMessageType = "CreateCompose",
	szName = "Đổi Hạt Thủy Tinh",
	nStartDate = 201802060000,
	nEndDate  = 201803100000,
	tbMessageParam = {"Đổi Hạt Thủy Tinh",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lá bánh",{tbProp={6,1,1653,1,0,0},},2} },
		{"AddOneMaterial",	{"Gạo nếp",{tbProp={6,1,1654,1,0,0},},2} },
		{"AddOneMaterial",	{"Đậu xanh",{tbProp={6,1,1655,1,0,0},},2} },
		{"AddOneMaterial",	{"Dây cói",{tbProp={6,1,1656,1,0,0},},2} },	
		{"lib:CheckDay",	{20180106, 20180310, "Thời hạn đổi đã kết thúc"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1663,1,0,0},nExpiredTime=20180310,},1,"[Hoạt động Noel] [Đổi Hạt Thủy Tinh]"} },
	},
}
tbConfig[18] = --一个细节
{
	nId = 18,
	szMessageType = "CreateCompose",
	szName = "Đổi Hạt Hoàng Kim",
	nStartDate = 201802060000,
	nEndDate  = 201803100000,
	tbMessageParam = {"Đổi Hạt Hoàng Kim",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lá bánh",{tbProp={6,1,1653,1,0,0},},2} },
		{"AddOneMaterial",	{"Gạo nếp",{tbProp={6,1,1654,1,0,0},},2} },
		{"AddOneMaterial",	{"Đậu xanh",{tbProp={6,1,1655,1,0,0},},2} },
		{"AddOneMaterial",	{"Dây cói",{tbProp={6,1,1656,1,0,0},},2} },
		{"AddOneMaterial",	{"Thịt heo",{tbProp={6,1,4688,1,0,0},},1} },
		{"lib:CheckDay",	{20180106, 20180310, "Thời hạn đổi đã kết thúc"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1662,1,0,0},nExpiredTime=20180310,},1,"[Hoạt động Noel] [Đổi Hạt Hoàng Kim]"} },
	},
}
tbConfig[19] = --一个细节
{
	nId = 19,
	szMessageType = "YDBZguoguan",
	szName = "Viêm Đế vượt qua ải thứ 10 nhận được Túi Giáng Sinh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {10},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1652,1,0,0},nExpiredTime=20180310,},20,"Event_QuocKhanhVN","VuotAi28NhanTienDong"}},		
		{"tbVngTransLog:Write", {strQK_TranslogFolder, nQK_PromotionID, "VuotAi28", "20 Túi Mừng Xuân", 1}},
	},
}