Include("\\script\\activitysys\\config\\23\\variables.lua")
tbConfig = {}
tbConfig[1] = --一个细节
{
	nId = 1,
	szMessageType = "FinishYesou",
	szName = "Trong ngày đã hoàn thành 10 nhiệm vụ Dã Tẩu",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {10},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTaskDaily",	{TaskVarIdx_YeSou,0,"","=="} },
		{"PlayerFunLib:CheckTaskDaily",	{TaskVarIdx_XinXiaLinMax,25,"","<"} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"Hành trang của bạn không còn chỗ trống, phần thưởng lần này không nhận được"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2566,1,0,0},},2,"Trong ngày đã hoàn thành 10 nhiệm vụ Dã Tẩu"} },
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,417,1,0,0},nBindState = -2},1,"Trong ngày đã hoàn thành 10 nhiệm vụ Dã Tẩu"} },		
		{"PlayerFunLib:AddTaskDaily",	{TaskVarIdx_YeSou,2} },
		{"PlayerFunLib:AddTaskDaily",	{TaskVarIdx_XinXiaLinMax,2} },
	},
}
tbConfig[2] = --一个细节
{
	nId = 2,
	szMessageType = "LeagueResult",
	szName = "Trong ngày có trận liên đấu thắng đầu tiên",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {2,1},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTaskDaily",	{TaskVarIdx_LeagueMatch,0,"","=="} },
		{"PlayerFunLib:CheckTaskDaily",	{TaskVarIdx_XinXiaLinMax,25,"","<"} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"Hành trang của bạn không còn chỗ trống, phần thưởng lần này không nhận được"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2566,1,0,0},},2,"Trong ngày có trận liên đấu thắng đầu tiên"} },
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,417,1,0,0},nBindState = -2},1,"Trong ngày có trận liên đấu thắng đầu tiên"} },		
		{"PlayerFunLib:AddTaskDaily",	{TaskVarIdx_LeagueMatch,2} },
		{"PlayerFunLib:AddTaskDaily",	{TaskVarIdx_XinXiaLinMax,2} },
	},
}
tbConfig[3] = --一个细节
{
	nId = 3,
	szMessageType = "FinishSongJin",
	szName = "Trong ngày lần đầu tiên được 3000 điểm tích lũy Tống Kim",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {-2,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTask",	{"751",3000,"",">="} },
		{"PlayerFunLib:CheckTaskDaily",	{TaskVarIdx_SongJin,0,"","=="} },
		{"PlayerFunLib:CheckTaskDaily",	{TaskVarIdx_XinXiaLinMax,25,"","<"} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"Hành trang của bạn không còn chỗ trống, phần thưởng lần này không nhận được"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2566,1,0,0},},2,"Trong ngày lần đầu tiên được 3000 điểm tích lũy Tống Kim"} },
		{"PlayerFunLib:AddTaskDaily",	{TaskVarIdx_SongJin,2} },
		{"PlayerFunLib:AddTaskDaily",	{TaskVarIdx_XinXiaLinMax,2} },
	},
}
tbConfig[4] = --一个细节
{
	nId = 4,
	szMessageType = "FinishMail",
	szName = "Trong ngày lần đầu tiên hoàn thành tín sứ Phong Chi Kỳ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
	},
}
tbConfig[5] = --一个细节
{
	nId = 5,
	szMessageType = "FinishFengLingDu",
	szName = "Trong ngày lần đầu tiên hoàn thành Phong Lăng Độ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTaskDaily",	{TaskVarIdx_FengLingDu,0,"","=="} },
		{"PlayerFunLib:CheckTaskDaily",	{TaskVarIdx_XinXiaLinMax,25,"","<"} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"Hành trang của bạn không còn chỗ trống, phần thưởng lần này không nhận được"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2566,1,0,0},},2,"Trong ngày lần đầu tiên hoàn thành Phong Lăng Độ"} },
		{"PlayerFunLib:AddTaskDaily",	{TaskVarIdx_FengLingDu,2} },
		{"PlayerFunLib:AddTaskDaily",	{TaskVarIdx_XinXiaLinMax,2} },
	},
}
tbConfig[6] = --一个细节
{
	nId = 6,
	szMessageType = "NpcOnDeath",
	szName = "Trong ngày giết được 3 con quái xanh đầu tiên cấp 95",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckNpcPower",	{2} },
		{"NpcFunLib:CheckNpcLevel",	{"95"} },
		{"PlayerFunLib:CheckTaskDaily",	{TaskVarIdx_LanGuai,3,"","<"} },
		{"PlayerFunLib:CheckTaskDaily",	{TaskVarIdx_XinXiaLinMax,25,"","<"} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"Hành trang của bạn không còn chỗ trống, phần thưởng lần này không nhận được"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2566,1,0,0},},1,"Trong ngày giết được 3 con quái xanh đầu tiên cấp 95"} },
		{"PlayerFunLib:AddTaskDaily",	{TaskVarIdx_LanGuai,1} },
		{"PlayerFunLib:AddTaskDaily",	{TaskVarIdx_XinXiaLinMax,1} },
	},
}
tbConfig[7] = --一个细节
{
	nId = 7,
	szMessageType = "Chuanguan",
	szName = "Trong ngày hoàn thành 1 lần vượt ải đầu tiên",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"28", 2},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTaskDaily",	{TaskVarIdx_ChuangGuan,0,"","=="} },
		{"PlayerFunLib:CheckTaskDaily",	{TaskVarIdx_XinXiaLinMax,25,"","<"} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"Hành trang của bạn không còn chỗ trống, phần thưởng lần này không nhận được"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2566,1,0,0},},2,"Trong ngày hoàn thành 1 lần vượt ải đầu tiên"} },
		{"PlayerFunLib:AddTaskDaily",	{TaskVarIdx_ChuangGuan,2} },
		{"PlayerFunLib:AddTaskDaily",	{TaskVarIdx_XinXiaLinMax,2} },
	},
}
tbConfig[8] = --一个细节
{
	nId = 8,
	szMessageType = "nil",
	szName = "杀手任务(暂无)",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
	},
}
tbConfig[9] = --一个细节
{
	nId = 9,
	szMessageType = "nil",
	szName = "炎帝宝藏(暂无)",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
	},
}
tbConfig[10] = --一个细节
{
	nId = 10,
	szMessageType = "nil",
	szName = "龙脉任务(暂无)",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
	},
}
tbConfig[11] = --一个细节
{
	nId = 11,
	szMessageType = "FinishCangBaoTu",
	szName = "Trong ngày 3 lần vượt ải Tàng Bảo Đồ đầu tiên",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTaskDaily",	{TaskVarIdx_CangBaoTu,3,"","<"} },
		{"PlayerFunLib:CheckTaskDaily",	{TaskVarIdx_XinXiaLinMax,25,"","<"} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"Hành trang của bạn không còn chỗ trống, phần thưởng lần này không nhận được"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2566,1,0,0},},1,"Trong ngày 3 lần vượt ải Tàng Bảo Đồ đầu tiên"} },
		{"PlayerFunLib:AddTaskDaily",	{TaskVarIdx_CangBaoTu,1} },
		{"PlayerFunLib:AddTaskDaily",	{TaskVarIdx_XinXiaLinMax,1} },
	},
}
tbConfig[12] = --一个细节
{
	nId = 12,
	szMessageType = "nil",
	szName = "杀死BOSS(暂无)",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
	},
}
tbConfig[13] = --一个细节
{
	nId = 13,
	szMessageType = "ClickNpc",
	szName = "Mỗi ngày lên mạng lĩnh thưởng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Lễ Quan"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		--{"AddDialogOpt",	{"Nhận hành hiệp lệnh",14} },
	},
}
tbConfig[14] = --一个细节
{
	nId = 14,
	szMessageType = "nil",
	szName = "Nhận hành hiệp lệnh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTaskDaily",	{TaskVarIdx_GetEveryDay,0,"Ngươi đã nhận rồi!","=="} },
		{"PlayerFunLib:CheckTaskDaily",	{TaskVarIdx_XinXiaLinMax,25,format("Mỗi ngày chỉ được nhận nhiều nhất %d Hành hiệp kỳ, hôm ngươi đã nhận đủ rồi, ngày mai lại đến nhé.", 25),"<"} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"Hành trang của bạn không còn chỗ trống, phần thưởng lần này không nhận được"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2566,1,0,0},},2,"Mỗi ngày lên mạng lĩnh thưởng"} },
		{"PlayerFunLib:AddTaskDaily",	{TaskVarIdx_GetEveryDay,2} },
		{"PlayerFunLib:AddTaskDaily",	{TaskVarIdx_XinXiaLinMax,2} },
	},
}
