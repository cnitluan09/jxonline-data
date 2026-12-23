---------------Youtube PGaming---------------
Include("\\script\\activitysys\\config\\2009\\variables.lua")
local nYear  = tonumber(date("%y"));
local nTime = "20"..nYear.."1001"
tbConfig = {}
tbConfig[1] = --Tống Kim 1000 Điểm
{
	nId = 1,
	szMessageType = "FinishSongJin",
	szName = "Tống Kim Cao Cấp 1000 Điểm",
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
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1494,1,0,0},},10,"[Event_Mừng Sinh Nhật VLTK] [tTongKim1000]"} },
	},
}
tbConfig[2] = --Tống Kim 3000 Điểm
{
	nId = 2,
	szMessageType = "FinishSongJin",
	szName = "Tống Kim Cao Cấp 3000 Điểm",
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
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1494,1,0,0},},20,"[Event_Mừng Sinh Nhật VLTK] [tTongKim3000]"} },
	},
}
tbConfig[3] =
{
	nId = 3,
	szMessageType = "Chuanguan",
	szName = "Vượt Qua ải 17 Giai Đoạn 1",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"17"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1494,1,0,0},},10,"[Event_Mừng Sinh Nhật VLTK] [tVuotAi17]"} },
	},
}
tbConfig[4] =
{
	nId = 4,
	szMessageType = "Chuanguan",
	szName = "Vượt Qua ải 28 Giai Đoạn 2",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"28"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1494,1,0,0},},20,"[Event_Mừng Sinh Nhật VLTK] [tVuotAi28]"} },
	},
}
tbConfig[5] = --Thủy Tặc Đầu Lĩnh
{
	nId = 5,
	szMessageType = "NpcOnDeath",
	szName = "Giết Chết 1 Thủy Tặc Đầu Lĩnh",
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
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1494,1,0,0},},10,"[Event_Mừng Sinh Nhật VLTK] [tTieuDietThuyTacDauLinh]"} },
	},
}
tbConfig[6] = --Thủy Tặc Đại Đầu Lĩnh
{
	nId = 6,
	szMessageType = "NpcOnDeath",
	szName = "Tiêu Diệt Thủy Tặc Đại Đầu Lĩnh",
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
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1494,1,0,0},},20,"[Event_Mừng Sinh Nhật VLTK] [tTieuDietThuyTacDaiDauLinh]"} },
	},
}
tbConfig[7] = --Viêm Đế
{
	nId = 7,
	szMessageType = "YDBZguoguan",
	szName = "Vượt Qua ải Viêm Đế Thứ 10",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {10},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1494,1,0,0},},25,"[Event_Mừng Sinh Nhật VLTK] [tVuotAiViemDe10]"} },
	},
}
tbConfig[8] = --Tin Su
{
	nId = 8,
	szMessageType = "FinishMail",
	szName = "Tin Su",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		--{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,4944,1,0,0},},20,"[Event_Mừng Sinh Nhật VLTK] [tTinSu10]"} },
	},
}
tbConfig[9] = --VưLMC
{
	nId = 9,
	szMessageType = "FinishVLMC_VNG",
	szName = "Hoàn Thành VLMC",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1494,1,0,0},},10,"[Event_Mừng Sinh Nhật VLTK] [tVLMC]"} },
	},
}
tbConfig[10] = --Boss Thế Giới
{
	nId = 10,
	szMessageType = "NpcOnDeath",
	szName = "Tiêu Diệt Boss Thế Giới",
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
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1494,1,0,0},},50,"[Event_Mừng Sinh Nhật VLTK] [tTieuDietBossTheGioi]"} },
	},
}
tbConfig[11] = --Boss Sát Thủ
{
	nId = 11,
	szMessageType = "NpcOnDeath",
	szName = "Nhiệm Vụ Sát Thủ Cấp 90",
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
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1494,1,0,0},},5,"[Event_Mừng Sinh Nhật VLTK] [tTieuDietBossSátThủ]"} },
	},
}
tbConfig[12] = --?ằáửẽáẵÚ
{
	nId = 12,
	szMessageType = "NpcOnDeath",
	szName = "´òạệàôÂọÂ`ảạ±u",
	nStartDate = nil, 
        nEndDate = nil, 
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckNormalMonster",	{"90"} },
		{"NpcFunLib:CheckInMap",	{"225,226,227,224,340,75"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"NpcFunLib:DropSingleItem",	{{nExpiredTime=nTime,tbProp={6,1,1494,1,0,0},},1,"2"} },
	},
}
tbConfig[13] = --Đối thoại
{
	nId = 13,
	szMessageType = "ClickNpc",
	szName = "Đối Thoại Npc",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Sứ Giả Võ Lâm"},
	tbCondition = 
	{
	},
	tbActition = 
	{
	{"AddDialogOpt",	{"Ta muốn hợp thành quà quốc khánh",14} },
	},
}
tbConfig[14] = --一个细节
{
	nId = 14,
	szMessageType = "nil",
	szName = "compse medal 1",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"default",">="} },
	},
	tbActition = 
	{
		{"ThisActivity:toUpdatecompose",	{1} },
	},
}
tbConfig[15] = 
{
	nId = 15,
	szMessageType = "CreateCompose",
	szName = "Hợp Thành Bánh Sinh Nhật",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Bánh Sinh Nhật",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Sữa Tươi",{tbProp={6,1,2851,1,0,0},},2} },
		{"AddOneMaterial",	{"Đường Tinh",{tbProp={6,1,2852,1,0,0},},2} },
		{"AddOneMaterial",	{"Bột Mì",{tbProp={6,1,2853,1,0,0},},2} },
		{"AddOneMaterial",	{"Bơ",{tbProp={6,1,2855,1,0,0},},1} },
		{"AddOneMaterial",	{"Kem",{tbProp={6,1,2856,1,0,0},},1} },
		{"AddOneMaterial",	{"Sô Cô La",{tbProp={6,1,2854,1,0,0},},1} },
		{"AddOneMaterial",	{"200000 lượng",{nJxb=200000,},1} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,2859,1,0,0},},1,"[Event_Mừng Sinh Nhật VLTK] [Bánh Sinh Nhật]"} },
	},
}
tbConfig[16] = --Sử Dụng
{
	nId = 16,
	szMessageType = "ItemScript",
	szName = "Túi Bánh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,4940,1,0,0},}},
	tbCondition = 
	{		
		{"PlayerFunLib:CheckFreeBagCell",	{10,"Hãy Để Trống 10 Ô Rồi Mở"} },
	},
	tbActition = 
	{
		{"ThisActivity:TuiBanh", {nil}},
	},
}
tbConfig[17] = --Sử Dụng
{
	nId = 17,
	szMessageType = "ItemScript",
	szName = "Hộp Sô Cô La",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,2861,1,0,0},}},
	tbCondition = 
	{		
		{"PlayerFunLib:CheckFreeBagCell",	{10,"Hãy Để Trống 10 Ô Rồi Mở"} },
	},
	tbActition = 
	{
		{"ThisActivity:HopSoCoLa", {nil}},
	},
}
tbConfig[18] = --Add NPC
{
	nId = 18,
	szMessageType = "ServerStart",
	szName = "Add npc when server start",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ThisActivity:InitAddNpc",	{nil} },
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
		{"NpcFunLib:DropSingleItem",	{{nExpiredTime=nTime,tbProp={6,1,1494,1,0,0},},1,"2"} },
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
		{"NpcFunLib:DropSingleItem",	{{nExpiredTime=nTime,tbProp={6,1,1494,1,0,0},},1,"2"} },
	},
}
tbConfig[21] = 
{
	nId = 21,
	szMessageType = "CreateCompose",
	szName = "Mua Túi Bánh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Túi Bánh",1,1,1,0.02},
	tbCondition = 
	{
	{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0},},10} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,4940,1,0,0},},1,"[Event_Mừng Sinh Nhật VLTK] [Bánh Kem]"} },
	},
}
tbConfig[22] = --一个细节
{
	nId = 22,
	szMessageType = "nil",
	szName = "compse medal 2",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"default",">="} },
	},
	tbActition = 
	{
		{"ThisActivity:toUpdatecompose",	{2} },
	},
}
tbConfig[23] = --一个细节
{
	nId = 23,
	szMessageType = "nil",
	szName = "compse medal 3",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"default",">="} },
	},
	tbActition = 
	{
		{"ThisActivity:toUpdatecompose1",	{1} },
	},
}
tbConfig[24] = --一个细节
{
	nId = 24,
	szMessageType = "nil",
	szName = "compse medal 4",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"default",">="} },
	},
	tbActition = 
	{
		{"ThisActivity:toUpdatecompose2",	{1} },
	},
}
tbConfig[25] = --一个细节
{
	nId = 25,
	szMessageType = "nil",
	szName = "compse medal 5",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"default",">="} },
	},
	tbActition = 
	{
		{"ThisActivity:toUpdatecompose3",	{1} },
	},
}