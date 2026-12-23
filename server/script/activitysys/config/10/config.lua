Include("\\script\\activitysys\\config\\10\\variables.lua")
tbConfig = {}
tbConfig[1] = --一个细节
{
	nId = 1,
	szMessageType = "ClickNpc",
	szName = "LingFanNPC_Click",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Hàng rong"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		--{"AddDialogOpt",	{"Đổi phần thưởng Hành Hiệp Lệnh",2} },
	},
}
tbConfig[2] = --一个细节
{
	nId = 2,
	szMessageType = "CreateDialog",
	szName = "ChangXingXiaLing",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc><color=yellow> Hành Hiệp Lệnh <color> nhận được t?trong các hoạt động của tr?chơi,c?th?đởi lấy phần thưởng tại ch?của ta đây."},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Thanh Câu Lệnh",3} },
		{"AddDialogOpt",	{"Vân Lộc Lệnh",4} },
		{"AddDialogOpt",	{"Thương Lang Lệnh",5} },
		{"AddDialogOpt",	{"Huyền Viên Lệnh",6} },
		{"AddDialogOpt",	{"Tu Phục Thần Du",7} },
	},
}
tbConfig[3] = --一个细节
{
	nId = 3,
	szMessageType = "CreateCompose",
	szName = "XingXiaLing_QingJuLing",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Thanh Câu Lệnh",1,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Hành Hiệp Lệnh",{tbProp={6,1,2566,1,0,0},},10} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2369,1,0,0},nBindState=-2,},1,"XingXiaLing_QingJuLing"} },
	},
}
tbConfig[4] = --一个细节
{
	nId = 4,
	szMessageType = "CreateCompose",
	szName = "XingXiaLing_YunLuLing",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Vân Lộc Lệnh",1,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Hành Hiệp Lệnh",{tbProp={6,1,2566,1,0,0},},26} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2353,1,0,0},nBindState=-2,},1,"XingXiaLing_YunLuLing"} },
	},
}
tbConfig[5] = --一个细节
{
	nId = 5,
	szMessageType = "CreateCompose",
	szName = "XingXiaLing_CangLangLing",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Thương Lang Lệnh",1,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Hành Hiệp Lệnh",{tbProp={6,1,2566,1,0,0},},170} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2352,1,0,0},nBindState=-2,},1,"XingXiaLing_CangLangLing"} },
	},
}
tbConfig[6] = --一个细节
{
	nId = 6,
	szMessageType = "CreateCompose",
	szName = "XingXiaLing_XuanYuanLing",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Huyền Viên Lệnh",1,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Hành Hiệp Lệnh",{tbProp={6,1,2566,1,0,0},},600} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2351,1,0,0},nBindState = -2,},1,"XingXiaLing_XuanYuanLing"} },
	},
}
tbConfig[7] = --一个细节
{
	nId = 7,
	szMessageType = "CreateCompose",
	szName = "XingXiaLing_XiuFuShenYou",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Tu Phục Thần Du",1,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Hành Hiệp Lệnh",{tbProp={6,1,2566,1,0,0},},1} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2565,1,0,0},nBindState = -2,},1,"XingXiaLing_XiuFuShenYou"} },
	},
}
