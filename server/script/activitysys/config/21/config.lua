

-------局部变量定义 开始---------
local nTask_HuDie		= 1
local nTask_XinXin		= 2
local nTask_ZhuXin_YuanXin		= 3
local nTask_ChenDu		= 4
local nTask_DaLi		= 5
local nTask_FengXiang		= 6
local nTask_XiangYang		= 7
local nTask_BianJin		= 8
local nTask_LinAn		= 9
local nTask_YangZhou		= 10
local nTask_GiveCount		= 11
local nTask_Activi_Point		= 2794
-------局部变量定义 结束---------

tbConfig = {}
tbConfig[1] = --一个细节
{
	nId = 1,
	szMessageType = "NpcOnDeath",
	szName = "Đánh quái rớt bánh hạt sen",
	nStartDate = 201009200000,
	nEndDate  = 201010110000,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckNormalMonster",	{"90"} },
		{"NpcFunLib:CheckInMap",	{"322,321,144,124,93"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"NpcFunLib:DropSingleItem",	{{tbProp={6,1,2496,1,0,0},nExpiredTime=20101011,},1,"5"} },
	},
}
tbConfig[2] = --一个细节
{
	nId = 2,
	szMessageType = "NpcOnDeath",
	szName = "Đánh quái rớt bánh đậu xanh",
	nStartDate = 201009200000,
	nEndDate  = 201010110000,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckNormalMonster",	{"90"} },
		{"NpcFunLib:CheckInMap",	{"225,226,227,224,340,75"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"NpcFunLib:DropSingleItem",	{{tbProp={6,1,2497,1,0,0},nExpiredTime=20101011,},1,"5"} },
	},
}
tbConfig[3] = --一个细节
{
	nId = 3,
	szMessageType = "NpcOnDeath",
	szName = "Đánh quái rớt bánh khoai môn",
	nStartDate = 201009200000,
	nEndDate  = 201010110000,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckNormalMonster",	{"10,20,30,40,50,60,70,80"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"NpcFunLib:DropSingleItem",	{{tbProp={6,1,2498,1,0,0},nExpiredTime=20101011,},1,"1"} },
	},
}
tbConfig[4] = --一个细节
{
	nId = 4,
	szMessageType = "FinishSongJin",
	szName = "Tống kim cao cấp kết thúc tặng bánh dẻo (thắng)",
	nStartDate = 201009200000,
	nEndDate  = 201010110000,
	tbMessageParam = {1,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{3000,">="} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2499,1,0,0},nExpiredTime=20101011,},40,"[Hoạt động trung thu] [Tống Kim sản sinh bánh dẻo]"} },
	},
}
tbConfig[5] = --一个细节
{
	nId = 5,
	szMessageType = "FinishSongJin",
	szName = "Tống kim cao cấp kết thúc tặng bánh dẻo (hòa)",
	nStartDate = 201009200000,
	nEndDate  = 201010110000,
	tbMessageParam = {0,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{3000,">="} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2499,1,0,0},nExpiredTime=20101011,},40,"[Hoạt động trung thu] [Tống Kim sản sinh bánh dẻo]"} },
	},
}
tbConfig[6] = --一个细节
{
	nId = 6,
	szMessageType = "FinishSongJin",
	szName = "Tống kim cao cấp kết thúc tặng bánh dẻo (thua)",
	nStartDate = 201009200000,
	nEndDate  = 201010110000,
	tbMessageParam = {-1,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{3000,">="} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2499,1,0,0},nExpiredTime=20101011,},40,"[Hoạt động trung thu] [Tống Kim sản sinh bánh dẻo]"} },
	},
}
tbConfig[7] = --一个细节
{
	nId = 7,
	szMessageType = "ClickNpc",
	szName = "Hàng rong bán bánh nhân thịt",
	nStartDate = 201009200000,
	nEndDate  = 201010110000,
	tbMessageParam = {"Hàng rong"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Mua bánh nhân thịt",8} },
	},
}
tbConfig[8] = --一个细节
{
	nId = 8,
	szMessageType = "CreateCompose",
	szName = "Mua bánh nhân thịt",
	nStartDate = 201009200000,
	nEndDate  = 201010110000,
	tbMessageParam = {"Bánh nhân thịt",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"30000 lượng",{nJxb=30000,},1} },
		{"lib:CheckDay",	{20100920, 20101011, "Thời hạn đổi đã kết thúc"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2500,1,0,0},nExpiredTime=20101011,},1,"[hoạt động trung thu] [hàng rong mua bánh nhân thịt]"} },
	},
}
tbConfig[9] = --一个细节
{
	nId = 9,
	szMessageType = "ClickNpc",
	szName = "Hằng nga hợp thành",
	nStartDate = 201009200000,
	nEndDate  = 201010110000,
	tbMessageParam = {"Hằng Nga"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Hợp thành lồng đèn",10} },
	},
}
tbConfig[10] = --一个细节
{
	nId = 10,
	szMessageType = "CreateDialog",
	szName = "Hợp thành phân hạng",
	nStartDate = 201009200000,
	nEndDate  = 201010110000,
	tbMessageParam = {"<npc>Các hạ muốn hợp thành loại lồng đèn nào?"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Lồng đèn bươm bướm",11} },
		{"AddDialogOpt",	{"Đèn ngôi sao",12} },
		{"AddDialogOpt",	{"Lồng đèn ống",13} },
		{"AddDialogOpt",	{"Lồng đèn tròn",14} },
	},
}
tbConfig[11] = --一个细节
{
	nId = 11,
	szMessageType = "CreateCompose",
	szName = "Hợp thành lồng đèn bươm bướm",
	nStartDate = 201009200000,
	nEndDate  = 201010110000,
	tbMessageParam = {"Lồng đèn bươm bướm",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Bánh Hạt Sen",{tbProp={6,1,2496,1,0,0},},1} },
		{"AddOneMaterial",	{"Bánh Đậu Xanh",{tbProp={6,1,2497,1,0,0},},1} },
		{"AddOneMaterial",	{"Bánh Khoai Môn",{tbProp={6,1,2498,1,0,0},},1} },
		{"lib:CheckDay",	{20100920, 20101011, "Thời hạn đổi đã kết thúc"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2502,1,0,0},nExpiredTime=20101018,},1,"[Hoạt động trung thu] [Hợp thành lồng đèn]"} },
	},
}
tbConfig[12] = --一个细节
{
	nId = 12,
	szMessageType = "CreateCompose",
	szName = "Hợp thành lồng đèn ngôi sao",
	nStartDate = 201009200000,
	nEndDate  = 201010110000,
	tbMessageParam = {"Đèn ngôi sao",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Bánh Hạt Sen",{tbProp={6,1,2496,1,0,0},},1} },
		{"AddOneMaterial",	{"Bánh Đậu Xanh",{tbProp={6,1,2497,1,0,0},},1} },
		{"AddOneMaterial",	{"Bánh Khoai Môn",{tbProp={6,1,2498,1,0,0},},1} },
		{"AddOneMaterial",	{"Bánh dẻo",{tbProp={6,1,2499,1,0,0},},1} },
		{"lib:CheckDay",	{20100920, 20101011, "Thời hạn đổi đã kết thúc"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2503,1,0,0},nExpiredTime=20101018,},1,"[Hoạt động trung thu] [Hợp thành lồng đèn]"} },
	},
}
tbConfig[13] = --一个细节
{
	nId = 13,
	szMessageType = "CreateCompose",
	szName = "Hợp thành lồng đèn ống",
	nStartDate = 201009200000,
	nEndDate  = 201010110000,
	tbMessageParam = {"Lồng đèn ống",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Bánh Hạt Sen",{tbProp={6,1,2496,1,0,0},},1} },
		{"AddOneMaterial",	{"Bánh Đậu Xanh",{tbProp={6,1,2497,1,0,0},},1} },
		{"AddOneMaterial",	{"Bánh Khoai Môn",{tbProp={6,1,2498,1,0,0},},1} },
		{"AddOneMaterial",	{"Bánh nhân thịt",{tbProp={6,1,2500,1,0,0},},1} },
		{"lib:CheckDay",	{20100920, 20101011, "Thời hạn đổi đã kết thúc"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2504,1,0,0},nExpiredTime=20101018,},1,"[Hoạt động trung thu] [Hợp thành lồng đèn]"} },
	},
}
tbConfig[14] = --一个细节
{
	nId = 14,
	szMessageType = "CreateCompose",
	szName = "Hợp thành lồng đèn tròn",
	nStartDate = 201009200000,
	nEndDate  = 201010110000,
	tbMessageParam = {"Lồng đèn tròn",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Bánh Hạt Sen",{tbProp={6,1,2496,1,0,0},},1} },
		{"AddOneMaterial",	{"Bánh Đậu Xanh",{tbProp={6,1,2497,1,0,0},},1} },
		{"AddOneMaterial",	{"Bánh Khoai Môn",{tbProp={6,1,2498,1,0,0},},1} },
		{"AddOneMaterial",	{"Bánh thập cẩm",{tbProp={6,1,2501,1,0,0},},1} },
		{"lib:CheckDay",	{20100920, 20101011, "Thời hạn đổi đã kết thúc"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2505,1,0,0},nExpiredTime=20101018,},1,"[Hoạt động trung thu] [Hợp thành lồng đèn]"} },
		{"PlayerFunLib:AddTask",	{nTask_Activi_Point,1} },
		{"PlayerFunLib:SimpleMsg",	{"Msg2Player","Gia tăng 1 điểm tích lũy sự kiện"} },
	},
}
tbConfig[15] = --一个细节
{
	nId = 15,
	szMessageType = "ItemScript",
	szName = "Sử dụng lồng đèn bươm bướm",
	nStartDate = 201009200000,
	nEndDate  = 201010180000,
	tbMessageParam = {{tbProp={6,1,2502,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckInMap",	{"11,1,37,176,162,78,80,174,121,153,101,99,100,20,53","Xin hãy sử dụng tại thành thị hoặc tân thủ thôn!"} },
		{"PlayerFunLib:IsFightState",	{1,"Xin hãy sử dụng tại khu vực chiến đấu!"} },
		{"lib:Include",	{"\\script\\event\\zhongqiu_jieri\\201009\\support.lua"} },
		{"ThisActivity:CheckTask",	{nTask_HuDie,1000,"Đạt đến kinh nghiệm cao nhất, không thể nhận thêm kinh nghiệm!","<"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới có thể tham gia hoạt động",">="} },
	},
	tbActition = 
	{
		{"tb2010ZhongQiu:AwardExp",	{1000000, nTask_HuDie, 1000000000, "Sử dụng lồng đèn bươm bướm", "[Hoạt động trung thu][Sử dụng lồng đèn bươm bướm]"} },
	},
}
tbConfig[16] = --一个细节
{
	nId = 16,
	szMessageType = "ItemScript",
	szName = "Sử dụng lồng đèn ngôi sao",
	nStartDate = 201009200000,
	nEndDate  = 201010180000,
	tbMessageParam = {{tbProp={6,1,2503,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckInMap",	{"11,1,37,176,162,78,80,174,121,153,101,99,100,20,53","Xin hãy sử dụng tại thành thị hoặc tân thủ thôn!"} },
		{"PlayerFunLib:IsFightState",	{1,"Xin hãy sử dụng tại khu vực chiến đấu!"} },
		{"lib:Include",	{"\\script\\event\\zhongqiu_jieri\\201009\\support.lua"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới có thể tham gia hoạt động",">="} },
	},
	tbActition = 
	{
		{"tb2010ZhongQiu:AddNpc",	{"Đại Lực Thị Vệ"} },
	},
}
tbConfig[17] = --一个细节
{
	nId = 17,
	szMessageType = "ItemScript",
	szName = "Sử dụng lồng đèn ống",
	nStartDate = 201009200000,
	nEndDate  = 201010180000,
	tbMessageParam = {{tbProp={6,1,2504,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckInMap",	{"11,1,37,176,162,78,80,174,121,153,101,99,100,20,53","Xin hãy sử dụng tại thành thị hoặc tân thủ thôn!"} },
		{"PlayerFunLib:IsFightState",	{1,"Xin hãy sử dụng tại khu vực chiến đấu!"} },
		{"lib:Include",	{"\\script\\event\\zhongqiu_jieri\\201009\\support.lua"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới có thể tham gia hoạt động",">="} },
	},
	tbActition = 
	{
		{"tb2010ZhongQiu:AddNpc",	{"Thường Thắng Thị Vệ"} },
	},
}
tbConfig[18] = --一个细节
{
	nId = 18,
	szMessageType = "ItemScript",
	szName = "Sử dụng Lồng đèn tròn",
	nStartDate = 201009200000,
	nEndDate  = 201010180000,
	tbMessageParam = {{tbProp={6,1,2505,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckInMap",	{"11,1,37,176,162,78,80,174,121,153,101,99,100,20,53","Xin hãy sử dụng tại thành thị hoặc tân thủ thôn!"} },
		{"PlayerFunLib:IsFightState",	{1,"Xin hãy sử dụng tại khu vực chiến đấu!"} },
		{"lib:Include",	{"\\script\\event\\zhongqiu_jieri\\201009\\support.lua"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới có thể tham gia hoạt động",">="} },
	},
	tbActition = 
	{
		{"tb2010ZhongQiu:AddNpc",	{"Kim Cương Thị Vệ"} },
	},
}
tbConfig[19] = --一个细节
{
	nId = 19,
	szMessageType = "ItemScript",
	szName = "Sử dụng Bánh Trung Thu Thành Đô",
	nStartDate = 201009200000,
	nEndDate  = 201010180000,
	tbMessageParam = {{tbProp={6,1,2507,1,0,0},}},
	tbCondition = 
	{
		{"ThisActivity:CheckTask",	{nTask_ChenDu,20,"Trong thời gian hoạt động, mỗi loại bánh chỉ được sử dụng 20 cái","<"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới có thể tham gia hoạt động",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:AddExp",	{10000000,0,"[Hoạt động trung thu][Sử dụng Bánh Trung Thu Thành Đô]"} },
		{"ThisActivity:AddTask",	{nTask_ChenDu,1} },
	},
}
tbConfig[20] = --一个细节
{
	nId = 20,
	szMessageType = "ItemScript",
	szName = "Sử dụng Bánh Trung Thu Đại Lý",
	nStartDate = 201009200000,
	nEndDate  = 201010180000,
	tbMessageParam = {{tbProp={6,1,2508,1,0,0},}},
	tbCondition = 
	{
		{"ThisActivity:CheckTask",	{nTask_DaLi,20,"Trong thời gian hoạt động, mỗi loại bánh chỉ được sử dụng 20 cái","<"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới có thể tham gia hoạt động",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:AddExp",	{10000000,0,"[Hoạt động trung thu][Sử dụng Bánh Trung Thu Đại Lý]"} },
		{"ThisActivity:AddTask",	{nTask_DaLi,1} },
	},
}
tbConfig[21] = --一个细节
{
	nId = 21,
	szMessageType = "ItemScript",
	szName = "Sử dụng Bánh Trung Thu Phượng Tường",
	nStartDate = 201009200000,
	nEndDate  = 201010180000,
	tbMessageParam = {{tbProp={6,1,2509,1,0,0},}},
	tbCondition = 
	{
		{"ThisActivity:CheckTask",	{nTask_FengXiang,20,"Trong thời gian hoạt động, mỗi loại bánh chỉ được sử dụng 20 cái","<"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới có thể tham gia hoạt động",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:AddExp",	{10000000,0,"[Hoạt động trung thu][Sử dụng Bánh Trung Thu Phượng Tường]"} },
		{"ThisActivity:AddTask",	{nTask_FengXiang,1} },
	},
}
tbConfig[22] = --一个细节
{
	nId = 22,
	szMessageType = "ItemScript",
	szName = "Sử dụng Bánh Trung Thu Tương Dương",
	nStartDate = 201009200000,
	nEndDate  = 201010180000,
	tbMessageParam = {{tbProp={6,1,2510,1,0,0},}},
	tbCondition = 
	{
		{"ThisActivity:CheckTask",	{nTask_XiangYang,20,"Trong thời gian hoạt động, mỗi loại bánh chỉ được sử dụng 20 cái","<"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới có thể tham gia hoạt động",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:AddExp",	{10000000,0,"[Hoạt động trung thu][Sử dụng Bánh Trung Thu Tương Dương]"} },
		{"ThisActivity:AddTask",	{nTask_XiangYang,1} },
	},
}
tbConfig[23] = --一个细节
{
	nId = 23,
	szMessageType = "ItemScript",
	szName = "Sử dụng Bánh Trung Thu Biện Kinh",
	nStartDate = 201009200000,
	nEndDate  = 201010180000,
	tbMessageParam = {{tbProp={6,1,2511,1,0,0},}},
	tbCondition = 
	{
		{"ThisActivity:CheckTask",	{nTask_BianJin,20,"Trong thời gian hoạt động, mỗi loại bánh chỉ được sử dụng 20 cái","<"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới có thể tham gia hoạt động",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:AddExp",	{10000000,0,"[Hoạt động trung thu][Sử dụng Bánh Trung Thu Biện Kinh]"} },
		{"ThisActivity:AddTask",	{nTask_BianJin,1} },
	},
}
tbConfig[24] = --一个细节
{
	nId = 24,
	szMessageType = "ItemScript",
	szName = "Sử dụng Bánh Trung Thu Lâm An",
	nStartDate = 201009200000,
	nEndDate  = 201010180000,
	tbMessageParam = {{tbProp={6,1,2512,1,0,0},}},
	tbCondition = 
	{
		{"ThisActivity:CheckTask",	{nTask_LinAn,20,"Trong thời gian hoạt động, mỗi loại bánh chỉ được sử dụng 20 cái","<"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới có thể tham gia hoạt động",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:AddExp",	{10000000,0,"[Hoạt động trung thu][Sử dụng Bánh Trung Thu Lâm An]"} },
		{"ThisActivity:AddTask",	{nTask_LinAn,1} },
	},
}
tbConfig[25] = --一个细节
{
	nId = 25,
	szMessageType = "ItemScript",
	szName = "Sử dụng Bánh Trung Thu Dương Châu",
	nStartDate = 201009200000,
	nEndDate  = 201010180000,
	tbMessageParam = {{tbProp={6,1,2513,1,0,0},}},
	tbCondition = 
	{
		{"ThisActivity:CheckTask",	{nTask_YangZhou,20,"Trong thời gian hoạt động, mỗi loại bánh chỉ được sử dụng 20 cái","<"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới có thể tham gia hoạt động",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:AddExp",	{10000000,0,"[Hoạt động trung thu][Sử dụng Bánh Trung Thu Dương Châu]"} },
		{"ThisActivity:AddTask",	{nTask_YangZhou,1} },
	},
}
tbConfig[26] = --一个细节
{
	nId = 26,
	szMessageType = "ServerStart",
	szName = "Loading NPC",
	nStartDate = 201009200000,
	nEndDate  = 201010180000,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"lib:Include",	{"\\script\\event\\zhongqiu_jieri\\201009\\support.lua"} },
	},
	tbActition = 
	{
		{"tb2010ZhongQiu:AddTaskNpc",	{nil} },
		{"tb2010ZhongQiu:AddDecorationNpc",	{nil} },
	},
}
tbConfig[27] = --一个细节
{
	nId = 27,
	szMessageType = "ClickNpc",
	szName = "Đối thoại với Hằng Nga",
	nStartDate = 201009200000,
	nEndDate  = 201010180000,
	tbMessageParam = {"Hằng Nga"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"SetDialogTitle",	{"<npc>Trong thời gian 0 giờ 20/09/2010 đến 0 giờ 11/10/2010, đồng đạo có thể thông qua đánh quái, tống kim, hàng rong, Kỳ Trân Các để nhận được các loại bánh trung thu, đồng thời cũng có thể hợp thành các loại lồng đèn ở chị hằng. Trước 0 giờ 18/10 sử dụng lồng đèn có thể triệu hồi BOSS trung thu, sau khi đánh bại sẽ nhận được các phần thưởng phong phú, đồng thời có cơ hội nhận được lồng đèn kéo quân. Nộp lồng đèn kéo quan cho chị hằng sẽ nhận được phần thưởng kinh nghiệm, lần nộp 1000, 2000, 3000,... sẽ nhận được kinh nghiệm nhiều hơn bình thường. Độ lớn của hằng nga sẽ tùy thuộc vào số lượng lồng đèn kéo quân đã nộp, mỗi ngày vào lúc 20 giờ nếu như Hằng Nga ở trạng thái lớn nhất sẽ xuất hiện hiệu ứng bắn pháo hoa, các đồng đạo đứng xung quanh đó có thể nhận được phần thưởng kinh nghiệm. Mỗi ngày 20 giờ 30 phút, hằng nga sẽ trở về trạng thái nhỏ nhất, số lượng đèn kéo quân cũng về 0. Trong thời gian hoạt động mỗi người nhiều nhất chỉ được nộp 1999 cái."} },
		{"AddDialogOpt",	{"Nộp lồng đèn kéo quân",28} },
		{"AddDialogOpt",	{"Kiểm tra số lượng đã nộp",34} },
	},
}
tbConfig[28] = --一个细节
{
	nId = 28,
	szMessageType = "CreateCompose",
	szName = "Nộp lồng đèn kéo quân",
	nStartDate = 201009200000,
	nEndDate  = 201010180000,
	tbMessageParam = {"Nộp lồng đèn kéo quân",1,1,1,0.01},
	tbCondition = 
	{
		{"lib:CheckDay",	{20100920, 20101018, "Hoạt động đã kết thúc"} },
		{"lib:CheckTime",	{{{000000,200000},{203000,240000}}, "Không phải là thời gian hoạt động"} },
		{"AddOneMaterial",	{"Lồng đèn kéo quân",{tbProp={6,1,2506,1,0,0},},1} },
		{"lib:Include",	{"\\script\\event\\zhongqiu_jieri\\201009\\support.lua"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
		{"ThisActivity:CheckTask",	{nTask_GiveCount,"1999 - <ComposeCount> ","Trong thời gian hoạt động mỗi người chỉ được nộp 1999 cái!","<="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:AddTask",	{nTask_Activi_Point,1} },
		{"PlayerFunLib:AddExp",	{500000,0,"[Hoạt động trung thu][Nộp lồng đèn kéo quân]"} },
		{"tb2010ZhongQiu:GiveItem2HengE",	{nil} },
		{"ThisActivity:AddTask",	{nTask_GiveCount,1} },
		{"PlayerFunLib:SimpleMsg",	{"Msg2Player","Gia tăng 1 điểm tích lũy sự kiện"} },
	},
}
tbConfig[29] = --一个细节
{
	nId = 29,
	szMessageType = "ClickNpc",
	szName = "Bấm vào long nhi",
	nStartDate = 201011160000,
	nEndDate  = 201012060000,
	tbMessageParam = {"Bé Long"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Đổi mặt nạ cửu mệnh",33} },
		{"AddDialogOpt",	{"Đổi mặt nạ trường công",35} },
		{"AddDialogOpt",	{"Đổi Mặt nạ kiên ngạnh",36} },
		{"AddDialogOpt",	{"Đổi mặt nạ quỷ ảnh",30} },
		{"AddDialogOpt",	{"Đổi hồi thiên tái tạo cẩm nang",31} },
		{"AddDialogOpt",	{"Đổi nhất kỷ càn khôn phù",32} },
	},
}
tbConfig[30] = --一个细节
{
	nId = 30,
	szMessageType = "CreateCompose",
	szName = "Đổi mặt nạ quỷ ảnh",
	nStartDate = 201011160000,
	nEndDate  = 201012060000,
	tbMessageParam = {"Mặt nạ quỷ ảnh",0,1,1,1},
	tbCondition = 
	{
		--{"lib:CheckDay",	{20101116, 20101206, "Thời hạn đổi đã kết thúc"} },
		{"AddOneMaterial",	{"Ngũ Hành Kỳ Thạch",{tbProp={6,1,2125,1,0,0},},5} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,11,455,1,0,0},nExpiredTime=10080,},1,"[Hoạt động trung thu][Đổi quỷ ảnh]"} },
	},
}
tbConfig[31] = --一个细节
{
	nId = 31,
	szMessageType = "CreateCompose",
	szName = "Đổi hồi thiên tái tạo cẩm nang",
	nStartDate = 201011160000,
	nEndDate  = 201012060000,
	tbMessageParam = {"Cẩm nang thay đổi trời đất",0,1,1,1},
	tbCondition = 
	{
		--{"lib:CheckDay",	{20101116, 20101206, "Thời hạn đổi đã kết thúc"} }
		{"AddOneMaterial",	{"Ngũ Hành Kỳ Thạch",{tbProp={6,1,2125,1,0,0},},3} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1781,1,0,0},nExpiredTime=20160, tbParam={60}},1,"[Hoạt động trung thu][Đổi hồi thiên tái tạo cẩm nang]"} },
	},
}
tbConfig[32] = --一个细节
{
	nId = 32,
	szMessageType = "CreateCompose",
	szName = "Đổi nhất kỷ càn khôn phù",
	nStartDate = 201011160000,
	nEndDate  = 201012060000,
	tbMessageParam = {"Nhất Kỷ Càn Khôn Phù",0,1,1,1},
	tbCondition = 
	{
		--{"lib:CheckDay",	{20101116, 20101206, "Thời hạn đổi đã kết thúc"} }
		{"AddOneMaterial",	{"Ngũ Hành Kỳ Thạch",{tbProp={6,1,2125,1,0,0},},300} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2126,1,0,0},nExpiredTime=20160,},1,"[Hoạt động trung thu][Đổi nhất kỷ càn khôn phù]"} },
	},
}
tbConfig[33] = --一个细节
{
	nId = 33,
	szMessageType = "CreateCompose",
	szName = "Đổi mặt nạ cửu mệnh",
	nStartDate = 201011160000,
	nEndDate  = 201012060000,
	tbMessageParam = {"Mặt nạ cửu mệnh",0,1,1,1},
	tbCondition = 
	{
		--{"lib:CheckDay",	{20101116, 20101206, "Thời hạn đổi đã kết thúc"} }
		{"AddOneMaterial",	{"Ngũ Hành Kỳ Thạch",{tbProp={6,1,2125,1,0,0},},5} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,11,454,1,0,0},nExpiredTime=10080,},1,"[Hoạt động trung thu][Đổi mặt nạ cửu mệnh]"} },
	},
}
tbConfig[34] = --一个细节
{
	nId = 34,
	szMessageType = "nil",
	szName = "Kiểm tra số lượng đã nộp Lồng đèn kéo quân",
	nStartDate = 201009200000,
	nEndDate  = 201010180000,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"lib:CheckDay",	{20100920, 20101018, "Hoạt động đã kết thúc"} },
		{"lib:Include",	{"\\script\\event\\zhongqiu_jieri\\201009\\support.lua"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"tb2010ZhongQiu:ShowGiveCount",	{nTask_GiveCount} },
	},
}
tbConfig[35] = --一个细节
{
	nId = 35,
	szMessageType = "CreateCompose",
	szName = "Đổi mặt nạ trường công",
	nStartDate = 201011160000,
	nEndDate  = 201012060000,
	tbMessageParam = {"Mặt nạ trường công",0,1,1,1},
	tbCondition = 
	{
		--{"lib:CheckDay",	{20101116, 20101206, "Thời hạn đổi đã kết thúc"} }
		{"AddOneMaterial",	{"Ngũ Hành Kỳ Thạch",{tbProp={6,1,2125,1,0,0},},5} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,11,479,1,0,0},nExpiredTime=10080,},1,"[Hoạt động trung thu][Đổi mặt nạ trường công]"} },
	},
}
tbConfig[36] = --一个细节
{
	nId = 36,
	szMessageType = "CreateCompose",
	szName = "Đổi Mặt nạ kiên ngạnh",
	nStartDate = 201011160000,
	nEndDate  = 201012060000,
	tbMessageParam = {"Mặt nạ kiên ngạnh",0,1,1,1},
	tbCondition = 
	{
		--{"lib:CheckDay",	{20101116, 20101206, "Thời hạn đổi đã kết thúc"} }
		{"AddOneMaterial",	{"Ngũ Hành Kỳ Thạch",{tbProp={6,1,2125,1,0,0},},20} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,11,480,1,0,0},nExpiredTime=10080,},1,"[Hoạt động trung thu][Đổi Mặt nạ kiên ngạnh]"} },
	},
}
