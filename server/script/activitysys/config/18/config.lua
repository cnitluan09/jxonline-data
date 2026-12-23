Include("\\script\\activitysys\\g_activity.lua")
Include("\\script\\misc\\taskmanager.lua")


-------局部变量定义 开始---------
local nCloseDate		= 20100816
local nCloseTime		= 201208160000
local nItemUseDate		= 20120823
local nTask_LittleWord		= 1
local nTask_MiddleWord		= 2
local nTask_FightToken_ChenDu		= 3
local nTask_FightToken_DaLi		= 4
local nTask_FightToken_FengXiang		= 5
local nTask_FightToken_XiangYang		= 6
local nTask_FightToken_BianJin		= 7
local nTask_FightToken_LinAn		= 8
local nTask_FightToken_YangZhou		= 9
-------局部变量定义 结束---------

local tbConfig = {}
tbConfig[1] = --一个细节
{
	nId = 1,
	szMessageType = "ServerStart",
	szName = "Loading NPC",
	nStartDate = nil,
	nEndDate  = nCloseTime,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"lib:Include",	{"\\script\\event\\seven_city_war\\themeactivities\\support.lua"} },
	},
	tbActition = 
	{
		{"tbSevenCityWar_Theme:AddNpc",	{nCloseDate} },
	},
}
tbConfig[2] = --一个细节
{
	nId = 2,
	szMessageType = "NpcOnDeath",
	szName = "Đánh quái rớt đại hỉ bảo hạp",
	nStartDate = nil,
	nEndDate  = nCloseTime,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckNormalMonster",	{"10,20,30,40,50,60,70,80,90"} },
	},
	tbActition = 
	{
		{"NpcFunLib:DropSingleItem",	{{tbProp={6,1,2403,1,0,0},nExpiredTime=nCloseDate,},1,"1.5"} },
	},
}
tbConfig[3] = --一个细节
{
	nId = 3,
	szMessageType = "FinishSongJin",
	szName = "Tống Kim cao cấp nhận được đại cát bảo hạp_thắng",
	nStartDate = nil,
	nEndDate  = nCloseTime,
	tbMessageParam = {1,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{3000,">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2404,1,0,0},nExpiredTime=nCloseDate,},100,"[Hoạt động chính PBM][Tống Kim cao cấp nhận được đại cát bảo hạp]"} },
	},
}
tbConfig[4] = --一个细节
{
	nId = 4,
	szMessageType = "FinishSongJin",
	szName = "Tống Kim cao cấp nhận được đại cát bảo hạp_hòa",
	nStartDate = nil,
	nEndDate  = nCloseTime,
	tbMessageParam = {0,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{3000,">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2404,1,0,0},nExpiredTime=nCloseDate,},100,"[Hoạt động chính PBM][Tống Kim cao cấp nhận được đại cát bảo hạp]"} },
	},
}
tbConfig[5] = --一个细节
{
	nId = 5,
	szMessageType = "FinishSongJin",
	szName = "Tống Kim cao cấp nhận được đại cát bảo hạp_thua",
	nStartDate = nil,
	nEndDate  = nCloseTime,
	tbMessageParam = {-1,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{3000,">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2404,1,0,0},nExpiredTime=nCloseDate,},100,"[Hoạt động chính PBM][Tống Kim cao cấp nhận được đại cát bảo hạp]"} },
	},
}
tbConfig[6] = --一个细节
{
	nId = 6,
	szMessageType = "Chuanguan",
	szName = "Vượt ải cao cấp nhận được đại cát bảo hạp",
	nStartDate = nil,
	nEndDate  = nCloseTime,
	tbMessageParam = {"20"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckLevel",	{90,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2404,1,0,0},nExpiredTime=nCloseDate,},100,"[Hoạt động chính PBM][Vượt ải cao cấp nhận được đại cát bảo hạp]"} },
	},
}
tbConfig[7] = --一个细节
{
	nId = 7,
	szMessageType = "NpcOnDeath",
	szName = "Phong Lăng Độ nhận được đại cát bảo hạp",
	nStartDate = nil,
	nEndDate  = nCloseTime,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckBoatBoss",	{nil} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2404,1,0,0},nExpiredTime=nCloseDate,},150,"[Hoạt động chính PBM][Phong Lăng Độ nhận được đại cát bảo hạp]"} },
	},
}
tbConfig[8] = --一个细节
{
	nId = 8,
	szMessageType = "NpcOnDeath",
	szName = "Nhiệm vụ sát thủ nhận được đại cát bảo hạp",
	nStartDate = nil,
	nEndDate  = nCloseTime,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckKillerdBoss",	{90} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2404,1,0,0},nExpiredTime=nCloseDate,},120,"[Hoạt động chính PBM][Nhiệm vụ sát thủ nhận được đại cát bảo hạp]"} },
	},
}
tbConfig[9] = --一个细节
{
	nId = 9,
	szMessageType = "ItemScript",
	szName = "Sử dụng đại hỉ bảo hạp",
	nStartDate = nil,
	nEndDate  = nCloseTime,
	tbMessageParam = {{tbProp={6,1,2403,1,0,0},}},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"PlayerFunLib:GetAward",	{76,1,"[Hoạt động chính PBM][Sử dụng đại hỉ bảo hạp]"} },
	},
}
tbConfig[10] = --一个细节
{
	nId = 10,
	szMessageType = "ItemScript",
	szName = "Sử dụng đại cát bảo hạp",
	nStartDate = nil,
	nEndDate  = nCloseTime,
	tbMessageParam = {{tbProp={6,1,2404,1,0,0},}},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"PlayerFunLib:GetAward",	{77,1,"[Hoạt động chính PBM][Sử dụng đại cát bảo hạp]"} },
	},
}
tbConfig[11] = --一个细节
{
	nId = 11,
	szMessageType = "ClickNpc",
	szName = "Bấm vào Bảo Bảo Ca",
	nStartDate = nil,
	nEndDate  = nCloseTime,
	tbMessageParam = {"Bảo Bảo Ca"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"SetDialogTitle",	{"<npc>Nhân dịp chào mừng sự kiện ra mắt Phiên Bản Mới, các vị đại hiệp có thể thu thập các nguyên liệu cần thiết để đổi lấy những bảo vật quý hiếm của ta!"} },
		{"AddDialogOpt",	{"Đổi tiểu tự khung",12} },
		{"AddDialogOpt",	{"Đổi trung tự khung (huyền tinh)",13} },
		{"AddDialogOpt",	{"Đổi trung tự khung (Phúc duyên lộ)",14} },
		{"AddDialogOpt",	{"Đổi trang bị phiên bản mới",15} },
	},
}
tbConfig[12] = --一个细节
{
	nId = 12,
	szMessageType = "CreateCompose",
	szName = "Đổi tiểu tự khung",
	nStartDate = nil,
	nEndDate  = nCloseTime,
	tbMessageParam = {"Tiểu Tự Khung",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Thất",{tbProp={6,1,2405,1,0,0},},1} },
		{"AddOneMaterial",	{"Thành",{tbProp={6,1,2406,1,0,0},},1} },
		{"AddOneMaterial",	{"Đại",{tbProp={6,1,2407,1,0,0},},1} },
		{"AddOneMaterial",	{"Chiến",{tbProp={6,1,2408,1,0,0},},1} },
		{"AddOneMaterial",	{"Ngân lượng",{nJxb=10000},1} },
		{"AddOneMaterial",	{"Tiểu Phúc Duyên Lộ ",{tbProp={6,1,122,1,0,0},},1} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2418,1,0,0},nExpiredTime=nItemUseDate,},1,"[Hoạt động chính PBM][Đổi tiểu tự khung]"} },
	},
}
tbConfig[13] = --一个细节
{
	nId = 13,
	szMessageType = "CreateCompose",
	szName = "Đổi trung tự khung (huyền tinh)",
	nStartDate = nil,
	nEndDate  = nCloseTime,
	tbMessageParam = {"Trung Tự Khung",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Thất",{tbProp={6,1,2405,1,0,0},},1} },
		{"AddOneMaterial",	{"Thành",{tbProp={6,1,2406,1,0,0},},1} },
		{"AddOneMaterial",	{"Đại",{tbProp={6,1,2407,1,0,0},},1} },
		{"AddOneMaterial",	{"Chiến",{tbProp={6,1,2408,1,0,0},},1} },
		{"AddOneMaterial",	{"Ngân lượng",{nJxb=60000},1} },
		{"AddOneMaterial",	{"Huyền Tinh cấp 4",{tbProp={6,1,147,4,0,0},},1} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2419,1,0,0},nExpiredTime=nItemUseDate,},1,"[Hoạt động chính PBM][Đổi trung tự khung]"} },
	},
}
tbConfig[14] = --一个细节
{
	nId = 14,
	szMessageType = "CreateCompose",
	szName = "Đổi trung tự khung (Phúc duyên lộ)",
	nStartDate = nil,
	nEndDate  = nCloseTime,
	tbMessageParam = {"Trung Tự Khung",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Thất",{tbProp={6,1,2405,1,0,0},},1} },
		{"AddOneMaterial",	{"Thành",{tbProp={6,1,2406,1,0,0},},1} },
		{"AddOneMaterial",	{"Đại",{tbProp={6,1,2407,1,0,0},},1} },
		{"AddOneMaterial",	{"Chiến",{tbProp={6,1,2408,1,0,0},},1} },
		{"AddOneMaterial",	{"Ngân lượng",{nJxb=40000},1} },
		{"AddOneMaterial",	{"Đại Phúc Duyên Lộ ",{tbProp={6,1,124,1,0,0},},1} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2419,1,0,0},nExpiredTime=nItemUseDate,},1,"[Hoạt động chính PBM][Đổi trung tự khung]"} },
	},
}
tbConfig[15] = --一个细节
{
	nId = 15,
	szMessageType = "CreateCompose",
	szName = "Đổi trang bị phiên bản mới",
	nStartDate = nil,
	nEndDate  = nCloseTime,
	tbMessageParam = {"Trang bị phiên bản mới",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Thất",{tbProp={6,1,2405,1,0,0},},1} },
		{"AddOneMaterial",	{"Thành",{tbProp={6,1,2406,1,0,0},},1} },
		{"AddOneMaterial",	{"Đại",{tbProp={6,1,2407,1,0,0},},1} },
		{"AddOneMaterial",	{"Chiến",{tbProp={6,1,2408,1,0,0},},1} },
		{"AddOneMaterial",	{"Mảnh thiên thư",{tbProp={6,1,2409,1,0,0},},1} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetAward",	{78,1,"[Hoạt động chính PBM][Đổi trang bị phiên bản mới]"} },
	},
}
tbConfig[16] = --一个细节
{
	nId = 16,
	szMessageType = "ItemScript",
	szName = "Sử dụng tiểu tự khung",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,2418,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckLevel",	{50,"Nhân vật cấp 50 trở lên mới có thể sử dụng",">="} },
		{"ThisActivity:CheckTask",	{nTask_LittleWord,999,"Mỗi nhân vật nhiều nhất chỉ có thể sử dụng 999 tiểu tự khung","<"} },
	},
	tbActition = 
	{
		{"ThisActivity:AddTask",	{nTask_LittleWord,1} },
		{"PlayerFunLib:AddExp",	{1000000,0,"[Hoạt động chính PBM][Sử dụng tiểu tự khung]"} },
	},
}
tbConfig[17] = --一个细节
{
	nId = 17,
	szMessageType = "ItemScript",
	szName = "Sử dụng tiểu tự khung",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,2419,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckLevel",	{50,"Nhân vật cấp 50 trở lên mới có thể sử dụng",">="} },
		{"ThisActivity:CheckTask",	{nTask_MiddleWord,999,"Mỗi nhân vật nhiều nhất chỉ có thể sử dụng trung tự khung, thất tinh bội, thành vương khôi, đại thánh giáp, chiến thần ngoa tổng cộng 999 cái","<"} },
	},
	tbActition = 
	{
		{"ThisActivity:AddTask",	{nTask_MiddleWord,1} },
		{"PlayerFunLib:AddExp",	{2500000,0,"[Hoạt động chính PBM][Sử dụng trung tự khung]"} },
		{"PlayerFunLib:GetAward",	{79,1,"[Hoạt động chính PBM][Sử dụng trung tự khung]"} },
	},
}
tbConfig[18] = --一个细节
{
	nId = 18,
	szMessageType = "ItemScript",
	szName = "Sử dụng thất tinh bội",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,2420,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckLevel",	{50,"Nhân vật cấp 50 trở lên mới có thể sử dụng",">="} },
		{"ThisActivity:CheckTask",	{nTask_MiddleWord,999,"Mỗi nhân vật nhiều nhất chỉ có thể sử dụng trung tự khung, thất tinh bội, thành vương khôi, đại thánh giáp, chiến thần ngoa tổng cộng 999 cái","<"} },
		{"PlayerFunLib:CheckFreeBagCell",	{2,"Phải để trống 2 ô trở lên mới có thể sử dụng thất tinh bội, thành vương khôi, đại thánh giáp, chiến thần ngoa"} },
	},
	tbActition = 
	{
		{"ThisActivity:AddTask",	{nTask_MiddleWord,1} },
		{"PlayerFunLib:AddExp",	{4000000,0,"[Hoạt động chính PBM][Sử dụng thất tinh bội]"} },
		{"PlayerFunLib:GetAward",	{80,1,"[Hoạt động chính PBM][Sử dụng thất tinh bội]"} },
	},
}
tbConfig[19] = --一个细节
{
	nId = 19,
	szMessageType = "ItemScript",
	szName = "Sử dụng thành vương khôi",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,2421,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckLevel",	{50,"Nhân vật cấp 50 trở lên mới có thể sử dụng",">="} },
		{"ThisActivity:CheckTask",	{nTask_MiddleWord,999,"Mỗi nhân vật nhiều nhất chỉ có thể sử dụng trung tự khung, thất tinh bội, thành vương khôi, đại thánh giáp, chiến thần ngoa tổng cộng 999 cái","<"} },
		{"PlayerFunLib:CheckFreeBagCell",	{2,"Phải để trống 2 ô trở lên mới có thể sử dụng thất tinh bội, thành vương khôi, đại thánh giáp, chiến thần ngoa"} },
	},
	tbActition = 
	{
		{"ThisActivity:AddTask",	{nTask_MiddleWord,1} },
		{"PlayerFunLib:AddExp",	{6000000,0,"[Hoạt động chính PBM][Sử dụng thành vương khôi]"} },
		{"PlayerFunLib:GetAward",	{80,1,"[Hoạt động chính PBM][Sử dụng thành vương khôi]"} },
	},
}
tbConfig[20] = --一个细节
{
	nId = 20,
	szMessageType = "ItemScript",
	szName = "Sử dụng đại thánh giáp",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,2422,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckLevel",	{50,"Nhân vật cấp 50 trở lên mới có thể sử dụng",">="} },
		{"ThisActivity:CheckTask",	{nTask_MiddleWord,999,"Mỗi nhân vật nhiều nhất chỉ có thể sử dụng trung tự khung, thất tinh bội, thành vương khôi, đại thánh giáp, chiến thần ngoa tổng cộng 999 cái","<"} },
		{"PlayerFunLib:CheckFreeBagCell",	{2,"Phải để trống 2 ô trở lên mới có thể sử dụng thất tinh bội, thành vương khôi, đại thánh giáp, chiến thần ngoa"} },
	},
	tbActition = 
	{
		{"ThisActivity:AddTask",	{nTask_MiddleWord,1} },
		{"PlayerFunLib:AddExp",	{8000000,0,"[Hoạt động chính PBM][Sử dụng đại thánh giáp]"} },
		{"PlayerFunLib:GetAward",	{80,1,"[Hoạt động chính PBM][Sử dụng đại thánh giáp]"} },
	},
}
tbConfig[21] = --一个细节
{
	nId = 21,
	szMessageType = "ItemScript",
	szName = "Sử dụng chiến thần ngoa",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,2423,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckLevel",	{50,"Nhân vật cấp 50 trở lên mới có thể sử dụng",">="} },
		{"ThisActivity:CheckTask",	{nTask_MiddleWord,999,"Mỗi nhân vật nhiều nhất chỉ có thể sử dụng trung tự khung, thất tinh bội, thành vương khôi, đại thánh giáp, chiến thần ngoa tổng cộng 999 cái","<"} },
		{"PlayerFunLib:CheckFreeBagCell",	{2,"Phải để trống 2 ô trở lên mới có thể sử dụng thất tinh bội, thành vương khôi, đại thánh giáp, chiến thần ngoa"} },
	},
	tbActition = 
	{
		{"ThisActivity:AddTask",	{nTask_MiddleWord,1} },
		{"PlayerFunLib:AddExp",	{10000000,0,"[Hoạt động chính PBM][Sử dụng chiến thần ngoa]"} },
		{"PlayerFunLib:GetAward",	{80,1,"[Hoạt động chính PBM][Sử dụng chiến thần ngoa]"} },
	},
}
tbConfig[22] = --一个细节
{
	nId = 22,
	szMessageType = "ItemScript",
	szName = "Sử dụng thành đô huyết chiến lệnh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,2411,1,0,0},}},
	tbCondition = 
	{
		{"ThisActivity:CheckTask",	{nTask_FightToken_ChenDu,20,"Cùng 1 loại thành thị huyết chiến lệnh chỉ có thể sử dụng 20 cái.","<"} },
	},
	tbActition = 
	{
		{"ThisActivity:AddTask",	{nTask_FightToken_ChenDu,1} },
		{"PlayerFunLib:AddExp",	{10000000,0,"[Hoạt động chính PBM][Sử dụng thành đô huyết chiến lệnh]"} },
	},
}
tbConfig[23] = --一个细节
{
	nId = 23,
	szMessageType = "ItemScript",
	szName = "Sử dụng đại lý huyết chiến lệnh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,2412,1,0,0},}},
	tbCondition = 
	{
		{"ThisActivity:CheckTask",	{nTask_FightToken_DaLi,20,"Cùng 1 loại thành thị huyết chiến lệnh chỉ có thể sử dụng 20 cái.","<"} },
	},
	tbActition = 
	{
		{"ThisActivity:AddTask",	{nTask_FightToken_DaLi,1} },
		{"PlayerFunLib:AddExp",	{10000000,0,"[Hoạt động chính PBM][Sử dụng đại lý huyết chiến lệnh]"} },
	},
}
tbConfig[24] = --一个细节
{
	nId = 24,
	szMessageType = "ItemScript",
	szName = "Sử dụng phượng tường huyết chiến lệnh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,2413,1,0,0},}},
	tbCondition = 
	{
		{"ThisActivity:CheckTask",	{nTask_FightToken_FengXiang,20,"Cùng 1 loại thành thị huyết chiến lệnh chỉ có thể sử dụng 20 cái.","<"} },
	},
	tbActition = 
	{
		{"ThisActivity:AddTask",	{nTask_FightToken_FengXiang,1} },
		{"PlayerFunLib:AddExp",	{10000000,0,"[Hoạt động chính PBM][Sử dụng phượng tường huyết chiến lệnh]"} },
	},
}
tbConfig[25] = --一个细节
{
	nId = 25,
	szMessageType = "ItemScript",
	szName = "Sử dụng tương dương huyết chiến lệnh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,2414,1,0,0},}},
	tbCondition = 
	{
		{"ThisActivity:CheckTask",	{nTask_FightToken_XiangYang,20,"Cùng 1 loại thành thị huyết chiến lệnh chỉ có thể sử dụng 20 cái.","<"} },
	},
	tbActition = 
	{
		{"ThisActivity:AddTask",	{nTask_FightToken_XiangYang,1} },
		{"PlayerFunLib:AddExp",	{10000000,0,"[Hoạt động chính PBM][Sử dụng phượng tường huyết chiến lệnh]"} },
	},
}
tbConfig[26] = --一个细节
{
	nId = 26,
	szMessageType = "ItemScript",
	szName = "Sử dụng biện kinh huyết chiến lệnh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,2415,1,0,0},}},
	tbCondition = 
	{
		{"ThisActivity:CheckTask",	{nTask_FightToken_BianJin,20,"Cùng 1 loại thành thị huyết chiến lệnh chỉ có thể sử dụng 20 cái.","<"} },
	},
	tbActition = 
	{
		{"ThisActivity:AddTask",	{nTask_FightToken_BianJin,1} },
		{"PlayerFunLib:AddExp",	{10000000,0,"[Hoạt động chính PBM][Sử dụng biện kinh huyết chiến lệnh]"} },
	},
}
tbConfig[27] = --一个细节
{
	nId = 27,
	szMessageType = "ItemScript",
	szName = "Sử dụng lâm an huyết chiến lệnh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,2416,1,0,0},}},
	tbCondition = 
	{
		{"ThisActivity:CheckTask",	{nTask_FightToken_LinAn,20,"Cùng 1 loại thành thị huyết chiến lệnh chỉ có thể sử dụng 20 cái.","<"} },
	},
	tbActition = 
	{
		{"ThisActivity:AddTask",	{nTask_FightToken_LinAn,1} },
		{"PlayerFunLib:AddExp",	{10000000,0,"[Hoạt động chính PBM][Sử dụng lâm an huyết chiến lệnh]"} },
	},
}
tbConfig[28] = --一个细节
{
	nId = 28,
	szMessageType = "ItemScript",
	szName = "Sử dụng dương châu huyết chiến lệnh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,2417,1,0,0},}},
	tbCondition = 
	{
		{"ThisActivity:CheckTask",	{nTask_FightToken_YangZhou,20,"Cùng 1 loại thành thị huyết chiến lệnh chỉ có thể sử dụng 20 cái.","<"} },
	},
	tbActition = 
	{
		{"ThisActivity:AddTask",	{nTask_FightToken_YangZhou,1} },
		{"PlayerFunLib:AddExp",	{10000000,0,"[Hoạt động chính PBM][Sử dụng dương châu huyết chiến lệnh]"} },
	},
}
tbConfig[29] = --一个细节
{
	nId = 29,
	szMessageType = "ClickNpc",
	szName = "Bấm vào long nhi",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Bé Long"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Đổi nhất kỷ càn khôn phù",30} },
		{"AddDialogOpt",	{"Đổi mặt nạ cổ truyền",31} },
		{"AddDialogOpt",	{"Đổi mặt nạ áo dài",32} },
		{"AddDialogOpt",	{"Đổi mặt nạ quỷ ảnh",33} },
		{"AddDialogOpt",	{"Đổi mặt nạ cửu mệnh",34} },
	},
}
tbConfig[30] = --一个细节
{
	nId = 30,
	szMessageType = "CreateCompose",
	szName = "Đổi nhất kỷ càn khôn phù",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Nhất Kỷ Càn Khôn Phù",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Ngũ Hành Kỳ Thạch",{tbProp={6,1,2125,1,0,0},},300} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2126,1,0,0},nExpiredTime=43200,},1,"[Hoạt động chính PBM][Đổi 1 nhất kỷ càn khôn phù]"} },
	},
}
tbConfig[31] = --一个细节
{
	nId = 31,
	szMessageType = "CreateCompose",
	szName = "Đổi mặt nạ cổ truyền",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Mặt nạ cổ truyền",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Ngũ Hành Kỳ Thạch",{tbProp={6,1,2125,1,0,0},},30} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,11,469,1,0,0},nExpiredTime=10080,},1,"[Hoạt động chính PBM][Đổi mặt nạ cổ truyền]"} },
	},
}
tbConfig[32] = --一个细节
{
	nId = 32,
	szMessageType = "CreateCompose",
	szName = "Đổi mặt nạ áo dài",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Mặt nạ áo dài",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Ngũ Hành Kỳ Thạch",{tbProp={6,1,2125,1,0,0},},30} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,11,470,1,0,0},nExpiredTime=10080,},1,"[Hoạt động chính PBM][Đổi mặt nạ áo dài]"} },
	},
}
tbConfig[33] = --一个细节
{
	nId = 33,
	szMessageType = "CreateCompose",
	szName = "Đổi mặt nạ quỷ ảnh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Mặt nạ quỷ ảnh",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Ngũ Hành Kỳ Thạch",{tbProp={6,1,2125,1,0,0},},5} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,11,455,1,0,0},nExpiredTime=10080,},1,"[Hoạt động chính PBM][Đổi mặt nạ quỷ ảnh]"} },
	},
}
tbConfig[34] = --一个细节
{
	nId = 34,
	szMessageType = "CreateCompose",
	szName = "Đổi mặt nạ cửu mệnh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Mặt nạ cửu mệnh",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Ngũ Hành Kỳ Thạch",{tbProp={6,1,2125,1,0,0},},5} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,11,454,1,0,0},nExpiredTime=10080,},1,"[Hoạt động chính PBM][Đổi mặt nạ cửu mệnh]"} },
	},
}
tbConfig[35] = --一个细节
{
	nId = 35,
	szMessageType = "ClickNpc",
	szName = "Bấm vào Thẩm Câu",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Thẩm Câu"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Đổi ngựa",36} },
	},
}
tbConfig[36] = --一个细节
{
	nId = 36,
	szMessageType = "CreateCompose",
	szName = "Đổi ngựa",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Ngựa",0,2,3,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Thần Hành Toái Phiến",{tbProp={6,1,2410,1,0,0},},81} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetAward",	{81,1,"[Hoạt động chính PBM][Đổi ngựa]"} },
	},
}
G_ACTIVITY:RegisteActivityDetailConfig(18, tbConfig)
