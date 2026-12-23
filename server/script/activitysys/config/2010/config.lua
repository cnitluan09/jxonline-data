---------------Youtube PGaming---------------
Include("\\script\\activitysys\\config\\2010\\variables.lua")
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
local nYear  = tonumber(date("%y"));
local nTime = "20"..nYear.."1101"
local nTime2 = "20"..nYear.."1001"
tbConfig = {}
tbConfig[1] = --?ằáửẽáẵÚ
{
	nId = 1,
	szMessageType = "NpcOnDeath",
	szName = "´òạệàôÂọÁôÅº±u",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckNormalMonster",	{"90"} },
		{"NpcFunLib:CheckInMap",	{"322,321,144,124,93"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"NpcFunLib:DropSingleItem",	{{tbProp={6,1,1220,1,0,0},nExpiredTime=nTime,},1,"5"} },
	},
}
tbConfig[2] = --?ằáửẽáẵÚ
{
	nId = 2,
	szMessageType = "NpcOnDeath",
	szName = "´òạệàôÂọÂ`ảạ±u",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckNormalMonster",	{"90"} },
		{"NpcFunLib:CheckInMap",	{"225,226,227,224,340,75"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"NpcFunLib:DropSingleItem",	{{tbProp={6,1,1220,1,0,0},nExpiredTime=nTime,},1,"5"} },
	},
}
tbConfig[3] = --?ằáửẽáẵÚ
{
	nId = 3,
	szMessageType = "NpcOnDeath",
	szName = "´òạệàôÂọểaÍã",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckNormalMonster",	{"10,20,30,40,50,60,70,80"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"NpcFunLib:DropSingleItem",	{{tbProp={6,1,1220,1,0,0},nExpiredTime=nTime,},1,"1"} },
	},
}
tbConfig[4] = --?ằáửẽáẵÚ
{
	nId = 4,
	szMessageType = "ClickNpc",
	szName = "Íổẳ?àaằữầÚÀÍÀẽÅâ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Hằng Nga"},
	tbCondition = 
	{
	},
	tbActition = 
	{
                {"SetDialogTitle",	{"<npc>Đã đOn mùa trăng tròn. Hằng Nga hạ giới xuống trần chơi. Các hạ muốn đổi thưởng không?"} },
		{"AddDialogOpt",	{"Ta muốn hợp thành lồng đèn",5} },
                {"AddDialogOpt",	{"Ta muốn đổi lồng đèn đặc biệt",12} },
                {"AddDialogOpt",	{"Đổi bánh trung thu",19} },
	},
}
tbConfig[5] = --?ằáửẽáẵÚ
{
	nId = 5,
	szMessageType = "CreateDialog",
	szName = "合成划分等级",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Các hạ muốn hợp thành loại lồng đèn nào ?"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Hợp thành lồng đèn bươm bướm",6} },
		{"AddDialogOpt",	{"Hợp thành lồng đèn ngôi sao",7} },
		{"AddDialogOpt",	{"Hợp thành lồng đèn ống",8} },
		{"AddDialogOpt",	{"Hợp thành lồng đèn tròn",9} },
                {"AddDialogOpt",	{"Hợp thành lồng đèn cá chép",10} },
		{"AddDialogOpt",	{"Hợp thành lồng đèn kéo quân",11} },
	},
}
tbConfig[6] = --?ằáửẽáẵÚ
{
	nId = 6,
	szMessageType = "CreateCompose",
	szName = "Hợp thành lồng đèn bươm bướm",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Hợp thành Lồng đèn bươm bướm",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Giấy Kiếng vàng",{tbProp={6,1,1221,1,0,0},},2} },
		{"AddOneMaterial",	{"Thanh tre",{tbProp={6,1,1226,1,0,0},},1} },
		{"AddOneMaterial",	{"Dây cai",{tbProp={6,1,1227,1,0,0},},1} },
                {"AddOneMaterial",	{"Nến",{tbProp={6,1,1228,1,0,0},},1} },
                {"AddOneMaterial",	{"50000 lượng",{nJxb=50000,},1} },
		--{"lib:CheckDay",	{nTime2, nTime, "Hoạt động đã kOt thúc."} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới tham gia hoạt động.",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1241,1,0,0},nExpiredTime=nTime,},1,"[Hoạt động trung thu] [Hợp thành lồng đèn bươm bướm]"} },
	},
}
tbConfig[7] = --?ằáửẽáẵÚ
{
	nId = 7,
	szMessageType = "CreateCompose",
	szName = "Hợp thành lồng đèn ngôi sao",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Hợp thành lồng đèn ngôi sao",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Giấy Kiếng lam",{tbProp={6,1,1222,1,0,0},},2} },
		{"AddOneMaterial",	{"Thanh tre",{tbProp={6,1,1226,1,0,0},},1} },
		{"AddOneMaterial",	{"Dây cai",{tbProp={6,1,1227,1,0,0},},1} },
                {"AddOneMaterial",	{"Nến",{tbProp={6,1,1228,1,0,0},},1} },
                {"AddOneMaterial",	{"100000 lượng",{nJxb=100000,},1} },
		--{"lib:CheckDay",	{nTime2, nTime, "Hoạt động đã kOt thúc."} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới tham gia hoạt động.",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1242,1,0,0},nExpiredTime=nTime,},1,"[Hoạt động trung thu] [Hợp thành lồng đèn]"} },
	},
}
tbConfig[8] = --?ằáửẽáẵÚ
{
	nId = 8,
	szMessageType = "CreateCompose",
	szName = "Hợp thành lồng đèn ống",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Hợp thành lồng đèn ống",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Giấy Kiếng lục",{tbProp={6,1,1223,1,0,0},},2} },
		{"AddOneMaterial",	{"Thanh tre",{tbProp={6,1,1226,1,0,0},},1} },
		{"AddOneMaterial",	{"Dây cai",{tbProp={6,1,1227,1,0,0},},1} },
                {"AddOneMaterial",	{"Nến",{tbProp={6,1,1228,1,0,0},},1} },
                {"AddOneMaterial",	{"200000 lượng",{nJxb=200000,},1} },
		--{"lib:CheckDay",	{nTime2, nTime, "Hoạt động đã kOt thúc."} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới tham gia hoạt động.",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1243,1,0,0},nExpiredTime=nTime,},1,"[Hoạt động trung thu] [Hợp thành lồng đèn]"} },
	},
}
tbConfig[9] = --?ằáửẽáẵÚ
{
	nId = 9,
	szMessageType = "CreateCompose",
	szName = "Hợp thành lồng đèn tròn",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Hợp thành lồng đèn tròn",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Giấy Kiếng đỏ",{tbProp={6,1,1224,1,0,0},},2} },
		{"AddOneMaterial",	{"Thanh tre",{tbProp={6,1,1226,1,0,0},},1} },
		{"AddOneMaterial",	{"Dây cai",{tbProp={6,1,1227,1,0,0},},1} },
                {"AddOneMaterial",	{"Nến",{tbProp={6,1,1228,1,0,0},},1} },
                {"AddOneMaterial",	{"300000 lượng",{nJxb=300000,},1} },
		--{"lib:CheckDay",	{nTime2, nTime, "Hoạt động đã kOt thúc."} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới tham gia hoạt động.",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1244,1,0,0},nExpiredTime=nTime,},1,"[Hoạt động trung thu] [Hợp thành lồng đèn]"} },
	},
}
tbConfig[10] = --?ằáửẽáẵÚ
{
	nId = 10,
	szMessageType = "CreateCompose",
	szName = "Hợp thành lồng đèn cá chép",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Hợp thành lồng đèn cá chép",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Giấy Kiếng cam",{tbProp={6,1,1225,1,0,0},},2} },
		{"AddOneMaterial",	{"Thanh tre",{tbProp={6,1,1226,1,0,0},},1} },
		{"AddOneMaterial",	{"Dây cai",{tbProp={6,1,1227,1,0,0},},1} },
                {"AddOneMaterial",	{"Nến",{tbProp={6,1,1228,1,0,0},},1} },
                {"AddOneMaterial",	{"400000 lượng",{nJxb=400000,},1} },
		--{"lib:CheckDay",	{nTime2, nTime, "Hoạt động đã kOt thúc."} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới tham gia hoạt động.",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1245,1,0,0},nExpiredTime=nTime,},1,"[Hoạt động trung thu] [Hợp thành lồng đèn]"} },
	},
}
tbConfig[11] = --?ằáửẽáẵÚ
{
	nId = 11,
	szMessageType = "CreateCompose",
	szName = "Hợp thành lồng đèn kéo quân",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Hợp thành lồng đèn kéo quân",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Giấy Kiếng cam",{tbProp={6,1,1225,1,0,0},},5} },
		{"AddOneMaterial",	{"Thanh tre",{tbProp={6,1,1226,1,0,0},},1} },
		{"AddOneMaterial",	{"Dây cai",{tbProp={6,1,1227,1,0,0},},1} },
                {"AddOneMaterial",	{"Nến",{tbProp={6,1,1228,1,0,0},},1} },
                {"AddOneMaterial",	{"500000 lượng",{nJxb=500000,},1} },
		--{"lib:CheckDay",	{nTime2, nTime, "Hoạt động đã kOt thúc."} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới tham gia hoạt động.",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1246,1,0,0},nExpiredTime=nTime,},1,"[Hoạt động trung thu] [Hợp thành lồng đèn]"} },
	},
}
tbConfig[12] = --?ằáửẽáẵÚ
{
	nId = 12,
	szMessageType = "CreateDialog",
	szName = "Đổi lồng đèn đặc biệt",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Các h?muốn đổi loại lồng đèn đặc biệt nào ?"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Đổi lồng đèn bươm bướm đặc biệt",13} },
		{"AddDialogOpt",	{"Đổi lồng đèn ngôi sao đặc biệt",14} },
		{"AddDialogOpt",	{"Đổi lồng đèn ống đặc biệt",15} },
		{"AddDialogOpt",	{"Đổi lồng đèn tròn đặc biệt",16} },
                {"AddDialogOpt",	{"Đổi lồng đèn cá chép đặc biệt",17} },
		{"AddDialogOpt",	{"Đổi lồng đèn kéo quân đặc biệt",18} },
	},
}
tbConfig[13] = --?ằáửẽáẵÚ
{
	nId = 13,
	szMessageType = "CreateCompose",
	szName = "Đổi lồng đèn bươm bướm đặc biệt",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Đổi lồng đèn bươm bướm đặc biệt",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lồng đèn bươm bướm",{tbProp={6,1,1241,1,0,0},},1} },
                {"AddOneMaterial",	{"Nến",{tbProp={6,1,1228,1,0,0},},1} },
                {"AddOneMaterial",	{"100000 lượng",{nJxb=100000,},1} },
		--{"lib:CheckDay",	{nTime2, nTime, "Hoạt động đã kOt thúc."} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới tham gia hoạt động.",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1229,1,0,0},nExpiredTime=nTime,},1,"[Hoạt động trung thu] [Hợp thành lồng đèn]"} },
	},
}
tbConfig[14] = --?ằáửẽáẵÚ
{
	nId = 14,
	szMessageType = "CreateCompose",
	szName = "Đổi lồng đèn ngôi sao đặc biệt",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Đổi lồng đèn ngôi sao đặc biệt",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lồng đèn ngôi sao",{tbProp={6,1,1242,1,0,0},},1} },
                {"AddOneMaterial",	{"Nến",{tbProp={6,1,1228,1,0,0},},1} },
                {"AddOneMaterial",	{"200000 lượng",{nJxb=200000,},1} },
		--{"lib:CheckDay",	{nTime2, nTime, "Hoạt động đã kOt thúc."} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới tham gia hoạt động.",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1230,1,0,0},nExpiredTime=nTime,},1,"[Hoạt động trung thu] [Hợp thành lồng đèn]"} },
	},
}
tbConfig[15] = --?ằáửẽáẵÚ
{
	nId = 15,
	szMessageType = "CreateCompose",
	szName = "Đổi lồng đèn ống đặc biệt",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Đổi lồng đèn ống đặc biệt",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lồng đèn ống",{tbProp={6,1,1243,1,0,0},},1} },
                {"AddOneMaterial",	{"Nến",{tbProp={6,1,1228,1,0,0},},1} },
                {"AddOneMaterial",	{"300000 lượng",{nJxb=300000,},1} },
		--{"lib:CheckDay",	{nTime2, nTime, "Hoạt động đã kOt thúc."} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới tham gia hoạt động.",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1231,1,0,0},nExpiredTime=nTime,},1,"[Hoạt động trung thu] [Hợp thành lồng đèn]"} },
	},
}
tbConfig[16] = --?ằáửẽáẵÚ
{
	nId = 16,
	szMessageType = "CreateCompose",
	szName = "Đổi lồng đèn tròn đặc biệt",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Đổi lồng đèn tròn đặc biệt",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lồng đèn tròn",{tbProp={6,1,1244,1,0,0},},1} },
                {"AddOneMaterial",	{"Nến",{tbProp={6,1,1228,1,0,0},},1} },
                {"AddOneMaterial",	{"400000 lượng",{nJxb=400000,},1} },
		--{"lib:CheckDay",	{nTime2, nTime, "Hoạt động đã kOt thúc."} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới tham gia hoạt động.",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1232,1,0,0},nExpiredTime=nTime,},1,"[Hoạt động trung thu] [Hợp thành lồng đèn]"} },
	},
}
tbConfig[17] = --?ằáửẽáẵÚ
{
	nId = 17,
	szMessageType = "CreateCompose",
	szName = "Đổi lồng đèn cá chép đặc biệt",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Đổi lồng đèn cá chép đặc biệt",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lồng đèn cá chép",{tbProp={6,1,1245,1,0,0},},1} },
                {"AddOneMaterial",	{"Nến",{tbProp={6,1,1228,1,0,0},},1} },
                {"AddOneMaterial",	{"500000 lượng",{nJxb=500000,},1} },
		--{"lib:CheckDay",	{nTime2, nTime, "Hoạt động đã kOt thúc."} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới tham gia hoạt động.",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1233,1,0,0},nExpiredTime=nTime,},1,"[Hoạt động trung thu] [Hợp thành lồng đèn]"} },
	},
}
tbConfig[18] = --?ằáửẽáẵÚ
{
	nId = 18,
	szMessageType = "CreateCompose",
	szName = "Đổi lồng đèn kéo quân đặc biệt",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Đổi lồng đèn kéo quân đặc biệt",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lồng đèn kéo quân",{tbProp={6,1,1246,1,0,0},},1} },
                {"AddOneMaterial",	{"Nến",{tbProp={6,1,1228,1,0,0},},1} },
                {"AddOneMaterial",	{"600000 lượng",{nJxb=600000,},1} },
		--{"lib:CheckDay",	{nTime2, nTime, "Hoạt động đã kOt thúc."} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới tham gia hoạt động.",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1234,1,0,0},nExpiredTime=nTime,},1,"[Hoạt động trung thu] [Hợp thành lồng đèn]"} },
	},
}
tbConfig[19] = --?ằáửẽáẵÚ
{
	nId = 19,
	szMessageType = "CreateDialog",
	szName = "合成划分等级",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Các h?muốn hợp thành loại bánh trung thu nào ?"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Đổi bánh trung thu thường.",20} },
		{"AddDialogOpt",	{"Đổi bánh trung thu đậu xanh.",21} },
		{"AddDialogOpt",	{"Đổi bánh trung thu nhân trứng.",22} },
		{"AddDialogOpt",	{"Đổi bánh trung thu đặc biệt.",24} },
                {"AddDialogOpt",	{"Đổi bánh trung thu hạt sen.",25} },
		{"AddDialogOpt",	{"Đổi bánh trung thu con heo.",26} },
	},
}
tbConfig[20] = --?ằáửẽáẵÚ
{
	nId = 20,
	szMessageType = "CreateCompose",
	szName = "Đổi bánh trung thu thường",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Đổi bánh trung thu thường",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lồng đèn bươm bướm đặc biệt",{tbProp={6,1,1229,1,0,0},},1} },
                {"AddOneMaterial",	{"500000 lượng",{nJxb=500000,},1} },
		--{"lib:CheckDay",	{nTime2, nTime, "Hoạt động đã kOt thúc."} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới tham gia hoạt động.",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1235,1,0,0},nExpiredTime=nTime,},1,"[Hoạt động trung thu] [Hợp thành lồng đèn]"} },
	},
}
tbConfig[21] = --?ằáửẽáẵÚ
{
	nId = 21,
	szMessageType = "CreateCompose",
	szName = "Đổi bánh trung thu đậu xanh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Đổi bánh trung thu đậu xanh",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lồng đèn ngôi sao đặc biệt",{tbProp={6,1,1230,1,0,0},},1} },
                {"AddOneMaterial",	{"Bánh trung thu thường",{tbProp={6,1,1235,1,0,0},},1} },
                {"AddOneMaterial",	{"500000 lượng",{nJxb=500000,},1} },
		--{"lib:CheckDay",	{nTime2, nTime, "Hoạt động đã kOt thúc."} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới tham gia hoạt động.",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1236,1,0,0},nExpiredTime=nTime,},1,"[Hoạt động trung thu] [Hợp thành lồng đèn]"} },
	},
}
tbConfig[22] = --?ằáửẽáẵÚ
{
	nId = 22,
	szMessageType = "CreateCompose",
	szName = "Đổi bánh trung thu nhân trứng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Đổi bánh trung thu nhân trứng",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lồng đèn ống đặc biệt",{tbProp={6,1,1231,1,0,0},},1} },
                {"AddOneMaterial",	{"Bánh trung thu thường",{tbProp={6,1,1235,1,0,0},},1} },
                {"AddOneMaterial",	{"500000 lượng",{nJxb=500000,},1} },
		--{"lib:CheckDay",	{nTime2, nTime, "Hoạt động đã kOt thúc."} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới tham gia hoạt động.",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1237,1,0,0},nExpiredTime=nTime,},1,"[Hoạt động trung thu] [Hợp thành lồng đèn]"} },
	},
}
tbConfig[23] = --?ằáửẽáẵÚ
{
	nId = 23,
	szMessageType = "CreateCompose",
	szName = "Đổi bánh trung thu nhân trứng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Đổi bánh trung thu nhân trứng",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lồng đèn tròn đặc biệt",{tbProp={6,1,1232,1,0,0},},1} },
                {"AddOneMaterial",	{"Bánh trung thu thường",{tbProp={6,1,1235,1,0,0},},1} },
                {"AddOneMaterial",	{"500000 lượng",{nJxb=500000,},1} },
		--{"lib:CheckDay",	{nTime2, nTime, "Hoạt động đã kOt thúc."} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới tham gia hoạt động.",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1237,1,0,0},nExpiredTime=nTime,},1,"[Hoạt động trung thu] [Hợp thành lồng đèn]"} },
	},
}
tbConfig[24] = --?ằáửẽáẵÚ
{
	nId = 24,
	szMessageType = "CreateCompose",
	szName = "Đổi bánh trung thu đặc biệt",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Đổi bánh trung thu đặc biệt",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lồng đèn cá chép đặc biệt",{tbProp={6,1,1233,1,0,0},},1} },
                {"AddOneMaterial",	{"Bánh trung thu thường",{tbProp={6,1,1235,1,0,0},},1} },
                {"AddOneMaterial",	{"500000 lượng",{nJxb=500000,},1} },
		--{"lib:CheckDay",	{nTime2, nTime, "Hoạt động đã kOt thúc."} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới tham gia hoạt động.",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1238,1,0,0},nExpiredTime=nTime,},1,"[Hoạt động trung thu] [Hợp thành lồng đèn]"} },
	},
}
tbConfig[25] = --?ằáửẽáẵÚ
{
	nId = 25,
	szMessageType = "CreateCompose",
	szName = "Đổi bánh trung thu hạt sen",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Đổi bánh trung thu hạt sen",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lồng đèn kéo quân đặc biệt",{tbProp={6,1,1234,1,0,0},},1} },
                {"AddOneMaterial",	{"Bánh trung thu thường",{tbProp={6,1,1235,1,0,0},},1} },
                {"AddOneMaterial",	{"500000 lượng",{nJxb=500000,},1} },
		--{"lib:CheckDay",	{nTime2, nTime, "Hoạt động đã kOt thúc."} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới tham gia hoạt động.",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1239,1,0,0},nExpiredTime=nTime,},1,"[Hoạt động trung thu] [Hợp thành lồng đèn]"} },
	},
}
tbConfig[26] = --?ằáửẽáẵÚ
{
	nId = 26,
	szMessageType = "CreateCompose",
	szName = "Đổi bánh trung thu con heo",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Đổi bánh trung thu con heo",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Bánh trung thu hạt sen",{tbProp={6,1,1239,1,0,0},},1} },
                {"AddOneMaterial",	{"Bánh trung thu thường",{tbProp={6,1,1235,1,0,0},},1} },
                {"AddOneMaterial",	{"500000 lượng",{nJxb=500000,},1} },
		--{"lib:CheckDay",	{nTime2, nTime, "Hoạt động đã kOt thúc."} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"Cấp 50 trở lên mới tham gia hoạt động.",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,1240,1,0,0},nExpiredTime=nTime,},1,"[Hoạt động trung thu] [Hợp thành lồng đèn]"} },
	},
}
tbConfig[27] = --?ằáửẽáẵÚ
{
	nId = 27,
	szMessageType = "ServerStart",
	szName = "ã?ẻủặữ´?¿êẵôẳểễỉNPC",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ThisActivity:AddInitNpc",	{nil} },
	},
}
