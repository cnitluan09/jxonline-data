Include("\\script\\activitysys\\config\\1002\\variables.lua")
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
tbConfig[2] = --Tống kim 2000 điểm
{
	nId = 2,
	szMessageType = "FinishSongJin",
	szName = "Tống kim cao cấp 2000 điểm",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {-2,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{2000,">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30118,0,0,0},nExpiredTime=nItemExpiredTime,},20,"Event_NgoiSaoTuyet\tTongKim2000"} },
	},
}
tbConfig[3] =
{
	nId = 3,
	szMessageType = "Chuanguan",
	szName = "Vượt qua ải 17",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"17"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30118,0,0,0},nExpiredTime=nItemExpiredTime,},10,"Event_NgoiSaoTuyet\tVuotAi17"} },
	},
}
tbConfig[4] =
{
	nId = 4,
	szMessageType = "Chuanguan",
	szName = "Vượt qua ải 28",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"28"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30118,0,0,0},nExpiredTime=nItemExpiredTime,},10,"Event_NgoiSaoTuyet\tVuotAi28"} },
	},
}
tbConfig[5] = 
{
	nId = 5,
	szMessageType = "FinishFengLingDu",
	szName = "Hoàn thành Phong Lăng Độ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30118,0,0,0},nExpiredTime=nItemExpiredTime,},20,"Event_NgoiSaoTuyet\tHoanThanhPLD"} },
	},
}
tbConfig[6] = --boss sát thủ
{
	nId = 6,
	szMessageType = "NpcOnDeath",
	szName = "Nhiệm vụ sát thủ cấp 90",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckKillerdBoss",	{90} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30118,0,0,0},nExpiredTime=nItemExpiredTime,},3,"Event_NgoiSaoTuyet\tTieuDietBossSátThủ"} },
	},
}
tbConfig[7] = --Tống kim 1000 điểm
{
	nId = 7,
	szMessageType = "FinishSongJin",
	szName = "Tống kim cao cấp 1000 điểm",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {-2,"3"},
	tbCondition = 
	{
		--{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{1000,">="} },
		--{"PlayerFunLib:CheckTaskDaily",	{nTSK_DAILY_TK_NHAN_BANG_THACH,4,"","<"} },
	},
	tbActition = 
	{
		--{"PlayerFunLib:AddTaskDaily",	{nTSK_DAILY_TK_NHAN_BANG_THACH,4} },
		--{"PlayerFunLib:GetItem",	{{tbProp={6,1,30119,1,0,0},nExpiredTime=nItemExpiredTime, nBindState = -2},4,"Event_NgoiSaoTuyet\tTongKimNhanBangThach"} },
	},
}
tbConfig[8] = --sử dụng tuyết băng thạch lễ hộp
{
	nId = 8,
	szMessageType = "ItemScript",
	szName = "Sử dụng Tuyết Băng Thạch Lễ Hộp",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,30120,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckFreeBagCell",	{2,"default"} },
		{"PlayerFunLib:CheckTaskDaily",	{nTSK_DAILY_SU_DUNG_BANG_THACH_LE_HOP,15,"Hôm nay đã sử dụng 15 Tuyết Băng Thạch Lễ Hộp, mai hãy sử dụng tiếp.","<"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:AddTaskDaily",	{nTSK_DAILY_SU_DUNG_BANG_THACH_LE_HOP,1} },
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30119,1,0,0},nExpiredTime=nItemExpiredTime},10,"Event_NgoiSaoTuyet\tSuDungTuyetBangThachLeHop"} },
		{"ThisActivity:UseFreezingStoneBoxLog", {nil}},
	},
}
----add dòng đối thoại npc
tbConfig[9] = --Đối thoại Đại Lão Sư
{
	nId = 9,
	szMessageType = "ClickNpc",
	szName = "Bấm vào Thiên Tinh Lão Nhân",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Thiên Tinh Lão Nhân"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"SetDialogTitle",	{"Xin chào, các muốn ta thăng cấp Tuyết Băng Tinh không?"} },
		{"AddDialogOpt",	{"Thăng cấp Tuyết Băng Tinh cấp 1", 11} },
		{"AddDialogOpt",	{"Thăng cấp Tuyết Băng Tinh cấp 2", 12} },
		{"AddDialogOpt",	{"Thăng cấp Tuyết Băng Tinh cấp 3", 13} },
		{"AddDialogOpt",	{"Thăng cấp Tuyết Băng Tinh cấp 4", 14} },
		{"AddDialogOpt",	{"Thăng cấp Tuyết Băng Tinh cấp 5", 15} },
		{"AddDialogOpt",	{"Thăng cấp Tuyết Băng Tinh cấp 6", 16} },
		{"AddDialogOpt",	{"Thăng cấp Tuyết Băng Tinh cấp 7", 17} },
		{"AddDialogOpt",	{"Thăng cấp Tuyết Băng Tinh cấp 8", 18} },
		{"AddDialogOpt",	{"Thăng cấp Tuyết Băng Tinh cấp 9", 19} },
		{"AddDialogOpt",	{"Thăng cấp Tuyết Băng Tinh cấp 10", 20} },
		{"AddDialogOpt",	{"Thăng cấp Tuyết Băng Tinh cấp 11", 21} },
		{"AddDialogOpt",	{"Thăng cấp Tuyết Băng Tinh cấp 12", 22} },	
	},
}
tbConfig[10] =
{
	nId = 10,
	szMessageType = "CreateDialog",
	szName = "Thăng cấp Tuyết Băng Tinh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Xin hãy chọn đẳng cấp"},
	tbCondition = 
	{
	},
	tbActition = 
	{		
--		{"AddDialogOpt",	{"Tuyết Băng Tinh cấp 1", 11} },
--		{"AddDialogOpt",	{"Tuyết Băng Tinh cấp 2", 12} },
--		{"AddDialogOpt",	{"Tuyết Băng Tinh cấp 3", 13} },
--		{"AddDialogOpt",	{"Tuyết Băng Tinh cấp 4", 14} },
--		{"AddDialogOpt",	{"Tuyết Băng Tinh cấp 5", 15} },
--		{"AddDialogOpt",	{"Tuyết Băng Tinh cấp 6", 16} },
--		{"AddDialogOpt",	{"Tuyết Băng Tinh cấp 7", 17} },
--		{"AddDialogOpt",	{"Tuyết Băng Tinh cấp 8", 18} },
--		{"AddDialogOpt",	{"Tuyết Băng Tinh cấp 9", 19} },
--		{"AddDialogOpt",	{"Tuyết Băng Tinh cấp 10", 20} },
--		{"AddDialogOpt",	{"Tuyết Băng Tinh cấp 11", 21} },
--		{"AddDialogOpt",	{"Tuyết Băng Tinh cấp 12", 22} },
	},
}
----Ghép nguyên liệu
tbConfig[11] = --Ghép sao cấp 1
{
	nId = 11,
	szMessageType = "CreateCompose",
	szName = "Ghép sao cấp 1",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Tuyết Băng Tinh [Cấp 1]",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tuyết Băng Tinh Cấp [0]",{tbProp={6,1,30118,0,0,0},nExpiredTime=nItemExpiredTime,},1} },
		{"AddOneMaterial",	{"Tuyết Băng Thạch",{tbProp={6,1,30119,1,0,0},nExpiredTime=nItemExpiredTime,},1} },
	},
	tbActition = 
	{
		{"ThisActivity:UpgradeStar",	{1} },
	},
}
tbConfig[12] = --Ghép sao cấp 2
{
	nId = 12,
	szMessageType = "CreateCompose",
	szName = "Ghép sao cấp 2",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Tuyết Băng Tinh [Cấp 2]",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tuyết Băng Tinh Cấp [1]",{tbProp={6,1,30118,1,0,0},nExpiredTime=nItemExpiredTime,},1} },
		{"AddOneMaterial",	{"Tuyết Băng Thạch",{tbProp={6,1,30119,1,0,0},nExpiredTime=nItemExpiredTime,},1} },
	},
	tbActition = 
	{
		{"ThisActivity:UpgradeStar",	{2} },
	},
}
tbConfig[13] = --Ghép sao cấp 3
{
	nId = 13,
	szMessageType = "CreateCompose",
	szName = "Ghép sao cấp 3",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Tuyết Băng Tinh [Cấp 3]",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tuyết Băng Tinh Cấp [2]",{tbProp={6,1,30118,2,0,0},nExpiredTime=nItemExpiredTime,},1} },
		{"AddOneMaterial",	{"Tuyết Băng Thạch",{tbProp={6,1,30119,1,0,0},nExpiredTime=nItemExpiredTime,},1} },
	},
	tbActition = 
	{
		{"ThisActivity:UpgradeStar",	{3} },
	},
}
tbConfig[14] = --Ghép sao cấp 4
{
	nId = 14,
	szMessageType = "CreateCompose",
	szName = "Ghép sao cấp 4",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Tuyết Băng Tinh [Cấp 4]",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tuyết Băng Tinh Cấp [3]",{tbProp={6,1,30118,3,0,0},nExpiredTime=nItemExpiredTime,},1} },
		{"AddOneMaterial",	{"Tuyết Băng Thạch",{tbProp={6,1,30119,1,0,0},nExpiredTime=nItemExpiredTime,},1} },
	},
	tbActition = 
	{
		{"ThisActivity:UpgradeStar",	{4} },
	},
}
tbConfig[15] = --Ghép sao cấp 5
{
	nId = 15,
	szMessageType = "CreateCompose",
	szName = "Ghép sao cấp 5",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Tuyết Băng Tinh [Cấp 5]",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tuyết Băng Tinh Cấp [4]",{tbProp={6,1,30118,4,0,0},nExpiredTime=nItemExpiredTime,},1} },
		{"AddOneMaterial",	{"Tuyết Băng Thạch",{tbProp={6,1,30119,1,0,0},nExpiredTime=nItemExpiredTime,},1} },
	},
	tbActition = 
	{
		{"ThisActivity:UpgradeStar",	{5} },
	},
}
tbConfig[16] = --Ghép sao cấp 6
{
	nId = 16,
	szMessageType = "CreateCompose",
	szName = "Ghép sao cấp 6",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Tuyết Băng Tinh [Cấp 6]",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tuyết Băng Tinh Cấp [5]",{tbProp={6,1,30118,5,0,0},nExpiredTime=nItemExpiredTime,},1} },
		{"AddOneMaterial",	{"Tuyết Băng Thạch",{tbProp={6,1,30119,1,0,0},nExpiredTime=nItemExpiredTime,},1} },
	},
	tbActition = 
	{
		{"ThisActivity:UpgradeStar",	{6} },
	},
}
tbConfig[17] = --Ghép sao cấp 7
{
	nId = 17,
	szMessageType = "CreateCompose",
	szName = "Ghép sao cấp 7",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Tuyết Băng Tinh [Cấp 7]",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tuyết Băng Tinh Cấp [6]",{tbProp={6,1,30118,6,0,0},nExpiredTime=nItemExpiredTime,},1} },
		{"AddOneMaterial",	{"Tuyết Băng Thạch",{tbProp={6,1,30119,1,0,0},nExpiredTime=nItemExpiredTime,},1} },
	},
	tbActition = 
	{
		{"ThisActivity:UpgradeStar",	{7} },
	},
}
tbConfig[18] = --Ghép sao cấp 8
{
	nId = 18,
	szMessageType = "CreateCompose",
	szName = "Ghép sao cấp 8",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Tuyết Băng Tinh [Cấp 8]",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tuyết Băng Tinh Cấp [7]",{tbProp={6,1,30118,7,0,0},nExpiredTime=nItemExpiredTime,},1} },
		{"AddOneMaterial",	{"Tuyết Băng Thạch",{tbProp={6,1,30119,1,0,0},nExpiredTime=nItemExpiredTime,},1} },
	},
	tbActition = 
	{
		{"ThisActivity:UpgradeStar",	{8} },
	},
}
tbConfig[19] = --Ghép sao cấp 9
{
	nId = 19,
	szMessageType = "CreateCompose",
	szName = "Ghép sao cấp 9",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Tuyết Băng Tinh [Cấp 9]",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tuyết Băng Tinh Cấp [8]",{tbProp={6,1,30118,8,0,0},nExpiredTime=nItemExpiredTime,},1} },
		{"AddOneMaterial",	{"Tuyết Băng Thạch",{tbProp={6,1,30119,1,0,0},nExpiredTime=nItemExpiredTime,},1} },
	},
	tbActition = 
	{
		{"ThisActivity:UpgradeStar",	{9} },
	},
}
tbConfig[20] = --Ghép sao cấp 10
{
	nId = 20,
	szMessageType = "CreateCompose",
	szName = "Ghép sao cấp 10",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Tuyết Băng Tinh [Cấp 10]",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tuyết Băng Tinh Cấp [9]",{tbProp={6,1,30118,9,0,0},nExpiredTime=nItemExpiredTime,},1} },
		{"AddOneMaterial",	{"Tuyết Băng Thạch",{tbProp={6,1,30119,1,0,0},nExpiredTime=nItemExpiredTime,},1} },
	},
	tbActition = 
	{
		{"ThisActivity:UpgradeStar",	{10} },
	},
}
tbConfig[21] = --Ghép sao cấp 11
{
	nId = 21,
	szMessageType = "CreateCompose",
	szName = "Ghép sao cấp 11",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Tuyết Băng Tinh [Cấp 11]",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tuyết Băng Tinh Cấp [10]",{tbProp={6,1,30118,10,0,0},nExpiredTime=nItemExpiredTime,},1} },
		{"AddOneMaterial",	{"Tuyết Băng Thạch",{tbProp={6,1,30119,1,0,0},nExpiredTime=nItemExpiredTime,},1} },
	},
	tbActition = 
	{
		{"ThisActivity:UpgradeStar",	{11} },
	},
}
tbConfig[22] = --Ghép sao cấp 12
{
	nId = 22,
	szMessageType = "CreateCompose",
	szName = "Ghép sao cấp 12",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Tuyết Băng Tinh [Cấp 12]",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tuyết Băng Tinh Cấp [11]",{tbProp={6,1,30118,11,0,0},nExpiredTime=nItemExpiredTime,},1} },
		{"AddOneMaterial",	{"Tuyết Băng Thạch",{tbProp={6,1,30119,1,0,0},nExpiredTime=nItemExpiredTime,},1} },
	},
	tbActition = 
	{
		{"ThisActivity:UpgradeStar",	{12} },
	},
}

tbConfig[23] = --Đối thoại Tiểu Đồng Tử
{
	nId = 23,
	szMessageType = "ClickNpc",
	szName = "Bấm vào Tiểu Đồng Tử",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Tiểu Đồng Tử"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"SetDialogTitle",	{"Xin chào, đại hiệp cần gì?"} },
		{"AddDialogOpt",	{"Tặng Tuyết Băng Tinh [Cấp 1]",24} },	
		{"AddDialogOpt",	{"Tặng Tuyết Băng Tinh [Cấp 2]",25} },	
		{"AddDialogOpt",	{"Tặng Tuyết Băng Tinh [Cấp 3]",26} },	
		{"AddDialogOpt",	{"Tặng Tuyết Băng Tinh [Cấp 4]",27} },	
		{"AddDialogOpt",	{"Tặng Tuyết Băng Tinh [Cấp 5]",28} },	
		{"AddDialogOpt",	{"Tặng Tuyết Băng Tinh [Cấp 6]",29} },	
		{"AddDialogOpt",	{"Tặng Tuyết Băng Tinh [Cấp 7]",30} },	
		{"AddDialogOpt",	{"Tặng Tuyết Băng Tinh [Cấp 8]",31} },	
		{"AddDialogOpt",	{"Tặng Tuyết Băng Tinh [Cấp 9]",32} },	
		{"AddDialogOpt",	{"Tặng Tuyết Băng Tinh [Cấp 10]",33} },	
		{"AddDialogOpt",	{"Tặng Tuyết Băng Tinh [Cấp 11]",34} },	
		{"AddDialogOpt",	{"Tặng Tuyết Băng Tinh [Cấp 12]",35} },	
	},
}
tbConfig[24] = --Tặng Tuyết Băng Tinh cấp 1
{
	nId = 24,
	szMessageType = "CreateCompose",
	szName = "Tặng sao cấp 1",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Tuyết Băng Tinh [Cấp 1]",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tuyết Băng Tinh Cấp [1]",{tbProp={6,1,30118,1,0,0},nExpiredTime=nItemExpiredTime,},1} },
	},
	tbActition = 
	{
		{"ThisActivity:GiveStar",	{1} },
	},
}
tbConfig[25] = --Tặng Tuyết Băng Tinh cấp 2
{
	nId = 25,
	szMessageType = "CreateCompose",
	szName = "Tặng sao cấp 2",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Tuyết Băng Tinh [Cấp 2]",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tuyết Băng Tinh Cấp [2]",{tbProp={6,1,30118,2,0,0},nExpiredTime=nItemExpiredTime,},1} },
	},
	tbActition = 
	{
		{"ThisActivity:GiveStar",	{2} },
	},
}
tbConfig[26] = --Tặng Tuyết Băng Tinh cấp 3
{
	nId = 26,
	szMessageType = "CreateCompose",
	szName = "Tặng sao cấp 3",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Tuyết Băng Tinh [Cấp 3]",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tuyết Băng Tinh Cấp [3]",{tbProp={6,1,30118,3,0,0},nExpiredTime=nItemExpiredTime,},1} },
	},
	tbActition = 
	{
		{"ThisActivity:GiveStar",	{3} },
	},
}
tbConfig[27] = --Tặng Tuyết Băng Tinh cấp 4
{
	nId = 27,
	szMessageType = "CreateCompose",
	szName = "Tặng sao cấp 4",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Tuyết Băng Tinh [Cấp 4]",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tuyết Băng Tinh Cấp [4]",{tbProp={6,1,30118,4,0,0},nExpiredTime=nItemExpiredTime,},1} },
	},
	tbActition = 
	{
		{"ThisActivity:GiveStar",	{4} },
	},
}
tbConfig[28] = --Tặng Tuyết Băng Tinh cấp 5
{
	nId = 28,
	szMessageType = "CreateCompose",
	szName = "Tặng sao cấp 5",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Tuyết Băng Tinh [Cấp 5]",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tuyết Băng Tinh Cấp [5]",{tbProp={6,1,30118,5,0,0},nExpiredTime=nItemExpiredTime,},1} },
	},
	tbActition = 
	{
		{"ThisActivity:GiveStar",	{5} },
	},
}
tbConfig[29] = --Tặng Tuyết Băng Tinh cấp 6
{
	nId = 29,
	szMessageType = "CreateCompose",
	szName = "Tặng sao cấp 6",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Tuyết Băng Tinh [Cấp 6]",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tuyết Băng Tinh Cấp [6]",{tbProp={6,1,30118,6,0,0},nExpiredTime=nItemExpiredTime,},1} },
	},
	tbActition = 
	{
		{"ThisActivity:GiveStar",	{6} },
	},
}
tbConfig[30] = --Tặng Tuyết Băng Tinh cấp 7
{
	nId = 30,
	szMessageType = "CreateCompose",
	szName = "Tặng sao cấp 7",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Tuyết Băng Tinh [Cấp 7]",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tuyết Băng Tinh Cấp [7]",{tbProp={6,1,30118,7,0,0},nExpiredTime=nItemExpiredTime,},1} },
	},
	tbActition = 
	{
		{"ThisActivity:GiveStar",	{7} },
	},
}
tbConfig[31] = --Tặng Tuyết Băng Tinh cấp 8
{
	nId = 31,
	szMessageType = "CreateCompose",
	szName = "Tặng sao cấp 8",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Tuyết Băng Tinh [Cấp 8]",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tuyết Băng Tinh Cấp [8]",{tbProp={6,1,30118,8,0,0},nExpiredTime=nItemExpiredTime,},1} },
	},
	tbActition = 
	{
		{"ThisActivity:GiveStar",	{8} },
	},
}
tbConfig[32] = --Tặng Tuyết Băng Tinh cấp 9
{
	nId = 32,
	szMessageType = "CreateCompose",
	szName = "Tặng sao cấp 9",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Tuyết Băng Tinh [Cấp 9]",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tuyết Băng Tinh Cấp [9]",{tbProp={6,1,30118,9,0,0},nExpiredTime=nItemExpiredTime,},1} },
	},
	tbActition = 
	{
		{"ThisActivity:GiveStar",	{9} },
	},
}
tbConfig[33] = --Tặng Tuyết Băng Tinh cấp 10
{
	nId = 33,
	szMessageType = "CreateCompose",
	szName = "Tặng sao cấp 10",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Tuyết Băng Tinh [Cấp 10]",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tuyết Băng Tinh Cấp [10]",{tbProp={6,1,30118,10,0,0},nExpiredTime=nItemExpiredTime,},1} },
	},
	tbActition = 
	{
		{"ThisActivity:GiveStar",	{10} },
	},
}
tbConfig[34] = --Tặng Tuyết Băng Tinh cấp 11
{
	nId = 34,
	szMessageType = "CreateCompose",
	szName = "Tặng sao cấp 11",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Tuyết Băng Tinh [Cấp 11]",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tuyết Băng Tinh Cấp [11]",{tbProp={6,1,30118,11,0,0},nExpiredTime=nItemExpiredTime,},1} },
	},
	tbActition = 
	{
		{"ThisActivity:GiveStar",	{11} },
	},
}
tbConfig[35] = --Tặng Tuyết Băng Tinh cấp 12
{
	nId = 35,
	szMessageType = "CreateCompose",
	szName = "Tặng sao cấp 12",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Tuyết Băng Tinh [Cấp 12]",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tuyết Băng Tinh Cấp [12]",{tbProp={6,1,30118,12,0,0},nExpiredTime=nItemExpiredTime,},1} },
	},
	tbActition = 
	{
		{"ThisActivity:GiveStar",	{12} },
	},
}
tbConfig[36] = --sử dụng rương gỗ
{
	nId = 36,
	szMessageType = "ItemScript",
	szName = "Sử dụng rương gỗ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,30121,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckFreeBagCell",	{2,"default"} },
	},
	tbActition = 
	{
		{"ThisActivity:UseWoodenChest", {nil}},
	},
}