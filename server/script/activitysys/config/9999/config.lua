Include("\\script\\activitysys\\config\\9999\\variables.lua")

tbConfig = {}
tbConfig[1] = --Đánh quái rớt vật phẩm event
{
	nId = 1,
	szMessageType = "NpcOnDeath",
	szName = "Đánh quái rớt “Hộp Tiên Vũ” của sự kiện Lễ Trung Thu năm 2007",
	nStartDate = 201809205000,
	nEndDate  = 201810205000,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{10,"",">="} },
		-- {"NpcFunLib:CheckInMap",	{"7,19,193,170,21,167,182,164,79,56,166,317,123,206,224,198,320,181,201,321, 322, 227, 340"} }, --Rớt vật phẩm từ map 2x > map 9x
	},
	tbActition = 
	{
		{"ThisActivity:DropItemEvent",	{nil} },
	},
}
tbConfig[2] = --Tham gia hoạt động Tống Kim
{
	nId = 2,
	szMessageType = "FinishSongJin",
	szName = "Phần thưởng Tống Kim >=3000",
	nStartDate = 201809205000,
	nEndDate  = 201810205000,
	tbMessageParam = {-2,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{10,"",">="} },
		{"PlayerFunLib:CheckTask",	{"751",3000,"",">="} },
	},
	tbActition = 
	{
		-- {"PlayerFunLib:GetItem",	{{szName="Hộp Tiên Vũ", tbProp={6,1,1795,1,0,0}},10,EVENT_LOG_TITLE,"TongKim3000"} },
	},
}

tbConfig[3] = --Vượt ải thành thông 28 ải
{
	nId = 3,
	szMessageType = "Chuanguan",
	szName = "Vượt qua ải 28",
	nStartDate = 201809205000,
	nEndDate  = 202810205000,
	tbMessageParam = {"28"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{10,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{szName="Hành Hiệp Lệnh", tbProp={6,1,2566,1,0,0}},20,EVENT_LOG_TITLE,"VuotAi28"} },
	},
}

tbConfig[4] = --Tiêu diệt Thủy Tặc Đầu Lĩnh
{
	nId = 4,
	szMessageType = "NpcOnDeath",
	szName = "Thủy Tặc Đầu Lĩnh Phong Lăng Độ",
	nStartDate = 201809205000,
	nEndDate  = 201810205000,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{10,"",">="} },
		{"NpcFunLib:CheckBoatBoss",	{nil} },
	},
	tbActition = 
	{
		-- {"PlayerFunLib:GetItem",	{{szName="Hộp Tiên Vũ", tbProp={6,1,1795,1,0,0}} ,5,EVENT_LOG_TITLE,"TieuDietThuyTacDauLinh"} },
	},
}

tbConfig[5] = --Tiêu diệt Thủy Tặc Đại Đầu Lĩnh
{
	nId = 5,
	szMessageType = "NpcOnDeath",
	szName = "Thủy Tặc Đại Đầu Lĩnh Phong Lăng Độ",
	nStartDate = 201809205000,
	nEndDate  = 201810205000,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{10,"",">="} },
		{"NpcFunLib:CheckId",	{"1692"} },
	},
	tbActition = 
	{
		-- {"PlayerFunLib:GetItem",	{{szName="Hộp Tiên Vũ", tbProp={6,1,1795,1,0,0}} ,10,EVENT_LOG_TITLE,"TieuDietThuyTacDaiDauLinh"} },
	},
}

tbConfig[6] = --Tiêu diệt BOSS Hoàng Kim
{
	nId = 6,
	szMessageType = "NpcOnDeath",
	szName = "Phần thưởng boss Hoàng Kim",
	nStartDate = 201809205000,
	nEndDate  = 201810205000,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{10,"",">="} },
		{"NpcFunLib:CheckWorldBoss",	{nil} },
	},
	tbActition = 
	{
		-- {"PlayerFunLib:GetItem",	{{szName="Hộp Tiên Vũ", tbProp={6,1,1795,1,0,0}} ,20,EVENT_LOG_TITLE,"TieuDietBossTheGioi"} },
	},
}

tbConfig[7] = --Tiêu diệt BOSS Sát thủ
{
	nId = 7,
	szMessageType = "NpcOnDeath",
	szName = "Phần thưởng boss Sát Thủ",
	nStartDate = 201809205000,
	nEndDate  = 202810205000,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{10,"",">="} },
		{"NpcFunLib:CheckKillerdBoss",	{90} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{szName="Hành Hiệp Lệnh", tbProp={6,1,2566,1,0,0}} ,2,EVENT_LOG_TITLE,"TieuDietBossSatThu"} },
	},
}

tbConfig[8] = --Viêm đế thành công 10 ải
{
	nId = 8,
	szMessageType = "YDBZguoguan",
	szName = "Vượt qua ải Viêm Đế thứ 10",
	nStartDate = 201809205000,
	nEndDate  = 202810205000,
	tbMessageParam = {10},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{10,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{szName="Hành Hiệp Lệnh", tbProp={6,1,2566,1,0,0}} ,100,"VuotAiViemDe10"} },
	},
}