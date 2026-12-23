Include("\\script\\activitysys\\g_activity.lua")
Include("\\script\\misc\\taskmanager.lua")


-------局部变量定义 开始---------
-------局部变量定义 结束---------

local tbConfig = {}
tbConfig[1] = --一个细节
{
	nId = 1,
	szMessageType = "ClickNpc",
	szName = "Hàng rong bán vỏ bóng hoàng kim",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Hàng rong"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Mua vỏ bóng hoàng kim",2} },
	},
}
tbConfig[2] = --一个细节
{
	nId = 2,
	szMessageType = "CreateCompose",
	szName = "Hàng rong bán vỏ bóng hoàng kim_2",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Vỏ bóng hoàng kim",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Ngân lượng",{nJxb=1},30000} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2358,1,0,0},nExpiredTime=20100628,},1,"[WC 2010]Ghép thành vỏ bóng hoàng kim"} },
	},
}
tbConfig[3] = --一个细节
{
	nId = 3,
	szMessageType = "FinishSongJin",
	szName = "Tống kim cao cấp sinh ra túi nguyên liệu_thắng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {1,3},
	tbCondition = 
	{
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{3000,">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2360,1,0,0},nExpiredTime=20100628,},80,"[WC 2010]Tống kim cho ra túi nguyên liệu"} },
	},
}
tbConfig[4] = --一个细节
{
	nId = 4,
	szMessageType = "FinishSongJin",
	szName = "Tống kim cao cấp cho ra túi nguyên liệu_Hòa",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {0,3},
	tbCondition = 
	{
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{3000,">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2360,1,0,0},nExpiredTime=20100628,},80,"[WC 2010]Tống kim cho ra túi nguyên liệu"} },
	},
}
tbConfig[5] = --一个细节
{
	nId = 5,
	szMessageType = "FinishSongJin",
	szName = "Tống kim cao cấp cho ra túi nguyên liệu_Thua",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {-1,3},
	tbCondition = 
	{
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{3000,">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2360,1,0,0},nExpiredTime=20100628,},80,"[WC 2010]Tống kim cho ra túi nguyên liệu"} },
	},
}
tbConfig[6] = --一个细节
{
	nId = 6,
	szMessageType = "Chuanguan",
	szName = "Tống kim cao cấp cho ra túi nguyên liệu",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"20"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckLevel",	{90,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2360,1,0,0},nExpiredTime=20100628,},80,"[WC 2010]Vượt ải cho ra túi nguyên liệu"} },
	},
}
tbConfig[7] = --一个细节
{
	nId = 7,
	szMessageType = "NpcOnDeath",
	szName = "Phong Lăng Độ cho ra túi nguyên liệu",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckBoatBoss",	{nil} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2360,1,0,0},nExpiredTime=20100628,},200,"[WC 2010]Phong Lăng Độ cho ra túi nguyên liệu"} },
	},
}
tbConfig[8] = --一个细节
{
	nId = 8,
	szMessageType = "NpcOnDeath",
	szName = "Nhiệm vụ sát thủ cho ra túi nguyên liệu",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckKillerdBoss",	{90} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2360,1,0,0},nExpiredTime=20100628,},200,"[WC 2010]Nhiệm vụ sát thủ cho ra túi nguyên liệu"} },
	},
}
tbConfig[9] = --一个细节
{
	nId = 9,
	szMessageType = "ItemScript",
	szName = "Sử dụng túi nguyên liệu",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,2360,1,0,0},}},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"PlayerFunLib:GetAward",	{63,1,"[WC 2010]Sử dụng túi nguyên liệu"} },
	},
}
tbConfig[10] = --一个细节
{
	nId = 10,
	szMessageType = "CreateDialog",
	szName = "Tại lễ quan hợp thành bóng da",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Các hạ muốn ghép thành loại bóng nào?"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Ghép thành bóng da",11} },
		{"AddDialogOpt",	{"Ghép thành bóng hoàng kim",12} },
		{"AddDialogOpt",	{"Ghép thành bóng bạch kim",13} },
	},
}
tbConfig[11] = --一个细节
{
	nId = 11,
	szMessageType = "CreateCompose",
	szName = "Ghép thành bóng da",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Bóng da",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Ruột cao su",{tbProp={6,1,2361,1,0,0},},1} },
		{"AddOneMaterial",	{"Chất dẻo",{tbProp={6,1,2362,1,0,0},},1} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2363,1,0,0},nExpiredTime=20100628,},1,"[WC 2010]Ghép thành bóng da"} },
	},
}
tbConfig[12] = --一个细节
{
	nId = 12,
	szMessageType = "CreateCompose",
	szName = "Ghép thành bóng hoàng kim",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Bóng hoàng kim",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Ruột cao su",{tbProp={6,1,2361,1,0,0},},1} },
		{"AddOneMaterial",	{"Chất dẻo",{tbProp={6,1,2362,1,0,0},},1} },
		{"AddOneMaterial",	{"Vỏ bóng hoàng kim",{tbProp={6,1,2358,1,0,0},},1} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2364,1,0,0},nExpiredTime=20100628,},1,"[WC 2010]Ghép thành bóng hoàng kim"} },
	},
}
tbConfig[13] = --一个细节
{
	nId = 13,
	szMessageType = "CreateCompose",
	szName = "Ghép thành bóng bạch kim",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Bóng bạch kim",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Ruột cao su",{tbProp={6,1,2361,1,0,0},},1} },
		{"AddOneMaterial",	{"Chất dẻo",{tbProp={6,1,2362,1,0,0},},1} },
		{"AddOneMaterial",	{"Vỏ bóng bạch kim",{tbProp={6,1,2359,1,0,0},},1} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2365,1,0,0},nExpiredTime=20100628,},1,"[WC 2010]Ghép thành bóng bạch kim"} },
	},
}
tbConfig[14] = --一个细节
{
	nId = 14,
	szMessageType = "ItemScript",
	szName = "Sử dụng bóng da",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,2363,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckLevel",	{50,"Cấp 50 trở lên mới có thể sử dụng",">="} },
		{"ThisActivity:CheckTask",	{1,500,"Sử dụng bóng da nhiều nhất chỉ được 500000000 kinh nghiệm","<"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:AddExp",	{1000000,0,"[WC 2010]Sử dụng bóng da nhận được kinh nghiệm"} },
		{"ThisActivity:AddTask",	{1,1} },
	},
}
tbConfig[15] = --一个细节
{
	nId = 15,
	szMessageType = "ItemScript",
	szName = "Sử dụng bóng hoàng kim",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,2364,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckLevel",	{50,"Cấp 50 trở lên mới có thể sử dụng",">="} },
		{"ThisActivity:CheckTask",	{2,4000,"Sử dụng bóng hoàng kim và bạch kim nhiều nhất tổng cộng chỉ được 4000000000 kinh nghiệm","<"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:AddExp",	{2000000,0,"[WC 2010]Sử dụng bóng hoàng kim nhận được kinh nghiệm"} },
		{"ThisActivity:AddTask",	{2,2} },
	},
}
tbConfig[16] = --一个细节
{
	nId = 16,
	szMessageType = "ItemScript",
	szName = "Sử dụng bóng bạch kim",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,2365,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckLevel",	{50,"Cấp 50 trở lên mới có thể sử dụng",">="} },
		{"PlayerFunLib:CheckFreeBagCell",	{10,"Hành trang phải trống 10 ô trở lên mới có thể sử dụng bóng bạch kim"} },
		{"ThisActivity:CheckTask",	{2,4000,"Sử dụng bóng hoàng kim và bạch kim nhiều nhất tổng cộng chỉ được 4000000000 kinh nghiệm","<"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetAward",	{64,1,"[WC 2010]Sử dụng bóng bạch kim nhận được vật phẩm thưởng"} },
		{"ThisActivity:ExecActivityDetail",	{17} },
	},
}
tbConfig[17] = --一个细节
{
	nId = 17,
	szMessageType = "nil",
	szName = "Sử dụng bóng bạch kim_kinh nghiệm",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"ThisActivity:CheckTask",	{2,4000,"Sử dụng bóng hoàng kim và bạch kim nhiều nhất tổng cộng chỉ được 4000000000 kinh nghiệm","<"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetAward",	{65,1,"[WC 2010]Sử dụng bóng bạch kim nhận được thưởng kinh nghiệm"} },
	},
}
tbConfig[18] = --一个细节
{
	nId = 18,
	szMessageType = "ItemScript",
	szName = "Sử dụng Bổ Huyết Đơn",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,2366,1,0,0},}},
	tbCondition = 
	{
		{"ThisActivity:CheckTask",	{3,1000,"Sử dụng Bổ Huyết Đơn nhiều nhất chỉ được 1000000000 kinh nghiệm","<"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:AddExp",	{10000000,0,"[WC 2010]Sử dụng bổ huyết đơn tăng kinh nghiệm"} },
		{"ThisActivity:AddTask",	{3,10} },
	},
}
tbConfig[19] = --一个细节
{
	nId = 19,
	szMessageType = "CreateDialog",
	szName = "Lễ quan ghép trang bị",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Đại hiệp muốn ghép thành loại trang bị nào?"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Ghép thành Vinh Diệu Chi Y",20} },
		{"AddDialogOpt",	{"Ghépt hành Tinh Chuẩn Chi Ngoa",21} },
	},
}
tbConfig[20] = --一个细节
{
	nId = 20,
	szMessageType = "CreateCompose",
	szName = "Ghép thành Vinh Diệu Chi Y",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Vinh Diệu Chi Y",0,2,3,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tiểu Cầu chi y",{tbProp={6,1,2367,1,0,0},},99} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,214},nQuality=1,nExpiredTime=86400,},1,"[WC 2010]Ghép thành Vinh Diệu Chi Y"} },
	},
}
tbConfig[21] = --一个细节
{
	nId = 21,
	szMessageType = "CreateCompose",
	szName = "Ghépt hành Tinh Chuẩn Chi Ngoa",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Tinh Chuẩn Chi Ngoa",0,2,2,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tiểu túc chi ngoa",{tbProp={6,1,2368,1,0,0},},99} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,215},nQuality=1,nExpiredTime=86400,},1,"[WC 2010]Ghép thành Tinh Chuẩn Chi Ngoa"} },
	},
}
tbConfig[22] = --一个细节
{
	nId = 22,
	szMessageType = "ClickNpc",
	szName = "Lễ quan giới thiệu hoạt động",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Lễ Quan"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Hoạt động chào mừng WORLDCUP",23} },
	},
}
tbConfig[23] = --一个细节
{
	nId = 23,
	szMessageType = "CreateDialog",
	szName = "Lễ quan giới thiệu hoạt động_2",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Chào mừng ngày hội bóng đá lớn nhất hành tinh, trong khoảng 11/06/2010  0h ngày 28/06/2010, quý đồng đạo có thể tham gia các hoạt động với nhiều phần thưởng hấp dẫn"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Ta đến để ghép bóng da",10} },
		{"AddDialogOpt",	{"Ta đến ghép trang bị",19} },
	},
}
G_ACTIVITY:RegisteActivityDetailConfig(15, tbConfig)
