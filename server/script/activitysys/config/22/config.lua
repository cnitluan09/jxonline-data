Include("\\script\\activitysys\\config\\22\\variables.lua")
tbConfig = {}
tbConfig[1] = --一个细节
{
	nId = 1,
	szMessageType = "ClickNpc",
	szName = "Bấm vào võ sư",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Võ Sư "},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Hoạt động báo đáp ân sư",2} },
	},
}
tbConfig[2] = --一个细节
{
	nId = 2,
	szMessageType = "CreateDialog",
	szName = "Đối thoại với võ sư",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Lại một năm sương phong mưa tuyết, lại một năm đào lê tỏa hương,  Không biết đệ tử của ta hành tẩu giang hồ ra sao rồi?"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Giới thiệu hoạt động báo đáp ân sư",3} },
		{"AddDialogOpt",	{"Mời võ sư dùng Đỗ Khang Tửu",4} },
		{"AddDialogOpt",	{"Dâng tặng Ngũ Sắc Hương Bao",23} },
	},
}
tbConfig[3] = --一个细节
{
	nId = 3,
	szMessageType = "CreateDialog",
	szName = "Giới thiệu hoạt động báo đáp ân sư",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Vào thời gian từ 18/11/2010 đến 13/12/2010 là thời gian hoạt động báo đáp ân sư. Các hạ có thể xem cách tham gia ở trang chủ."},
	tbCondition = 
	{
	},
	tbActition = 
	{
	},
}
tbConfig[4] = --一个细节
{
	nId = 4,
	szMessageType = "nil",
	szName = "Mời võ sư dùng Đỗ Khang Tửu",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckItemInBag",	{{tbProp={6,1,2572,-1,-1,-1},},nDukangjiuCount,"Hành trang không có Đỗ Khang Tửu"} },
	},
	tbActition = 
	{
		{"ThisActivity:AddDukangjiuAward",	{TSK_DuKangJiu,TSK_Date_DuKangJiu,nDukangjiuCount} },
	},
}
tbConfig[5] = --一个细节
{
	nId = 5,
	szMessageType = "ClickNpc",
	szName = "Bấm vào chưởng đăng cung nữ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Chưởng Đăng Cung Nữ"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Hoạt động báo đáp ân sư",6} },
	},
}
tbConfig[6] = --一个细节
{
	nId = 6,
	szMessageType = "CreateDialog",
	szName = "Đối thoại với chưởng đăng cung nữ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Gần đây ta cần 1 ít Tây Hồ long tĩnh trà, tơ lụa, sợi chỉ màu, trung dược , ta rất cần gấp những thứ này, nếu như ngươi tặng ta những thứ trên, ta sẽ tặng cho ngươi phần thưởng"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Giới thiệu hoạt động báo đáp ân sư",3} },
		{"AddDialogOpt",	{"Đổi tơ tằm hương bao",7} },
		{"AddDialogOpt",	{"Đổi ngũ sắc hương bao",8} },
		{"AddDialogOpt",	{"Đổi trung dược hương bao",9} },
	},
}
tbConfig[7] = --一个细节
{
	nId = 7,
	szMessageType = "CreateCompose",
	szName = "Đổi tơ tằm hương bao",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Tơ Tằm Hương Bao",1,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tây Hồ Long Tĩnh Trà",{tbProp={6,1,2573,-1,-1,-1},nExpiredTime=20101213,},1} },
		{"AddOneMaterial",	{"Tơ Tằm",{tbProp={6,1,2574,-1,-1,-1},nExpiredTime=20101213,},1} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2577,1,0,0},nExpiredTime=20101220,},1,"Người chơi nhận được Tơ Tằm Hương Bao"} },
	},
}
tbConfig[8] = --一个细节
{
	nId = 8,
	szMessageType = "CreateCompose",
	szName = "Đổi ngũ sắc hương bao",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Ngũ Sắc Hương Bao",1,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tây Hồ Long Tĩnh Trà",{tbProp={6,1,2573,-1,-1,-1},nExpiredTime=20101213,},1} },
		{"AddOneMaterial",	{"Sợi chỉ màu",{tbProp={6,1,2575,-1,-1,-1},nExpiredTime=20101213,},1} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2578,1,0,0},nExpiredTime=20101220,},1,"Người chơi nhận được ngũ sắc hương bao"} },
	},
}
tbConfig[9] = --一个细节
{
	nId = 9,
	szMessageType = "CreateCompose",
	szName = "Đổi trung dược hương bao",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trung Dược Hương Bao",1,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tây Hồ Long Tĩnh Trà",{tbProp={6,1,2573,-1,-1,-1},nExpiredTime=20101213,},1} },
		{"AddOneMaterial",	{"Trung Dược",{tbProp={6,1,2576,-1,-1,-1},nExpiredTime=20101213,},1} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2579,1,0,0},nExpiredTime=20101220,},1,"Người chơi nhận được trung dược hương bao"} },
	},
}
tbConfig[10] = --一个细节
{
	nId = 10,
	szMessageType = "FinishSongJin",
	szName = "Tống Kim 500",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {-2,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTask",	{"751",500,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2572,1,0,0},nExpiredTime=20101213,},3,"Event nhà giáo_Tống Kim"} },
	},
}
tbConfig[11] = --一个细节
{
	nId = 11,
	szMessageType = "FinishSongJin",
	szName = "Tống Kim 3000",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {-2,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTask",	{"751",3000,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2572,1,0,0},nExpiredTime=20101213,},3,"Event nhà giáo_Tống Kim"} },
	},
}
tbConfig[12] = --一个细节
{
	nId = 12,
	szMessageType = "NpcOnDeath",
	szName = "Phong Lăng độ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckBoatBoss",	{nil} },
	},
	tbActition = 
	{
		{"NpcFunLib:DropSingleItem",	{{tbProp={6,1,2572,1,0,0},nExpiredTime=20101213,},15,"100"} },
	},
}
tbConfig[13] = --一个细节
{
	nId = 13,
	szMessageType = "Chuanguan",
	szName = "Vượt ải",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"17"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2572,1,0,0},nExpiredTime=20101213,},3,"Event nhà giáo_Vượt ải"} },
	},
}
tbConfig[14] = --一个细节
{
	nId = 14,
	szMessageType = "nil",
	szName = "Đối thoại với thí luyện đường trưởng lão",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"ThisActivity:CheckTaskDaily",	{TSK_ShiLianTang,nDailyShiliantang,"Hôm nay không thể nhận thêm","<"} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"Hành trang không đủ chỗ, cần ít nhất không gian 1*1"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2572,1,0,0},nExpiredTime=20101213,},1,"Event nhà giáo_Thí luyện đường"} },
		{"ThisActivity:AddTaskDaily",	{TSK_ShiLianTang,nDailyShiliantang} },
	},
}
tbConfig[15] = --一个细节
{
	nId = 15,
	szMessageType = "NpcOnDeath",
	szName = "Sát thủ cấp 90",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckKillerdBoss",	{90} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2572,1,0,0},nExpiredTime=20101213,},2,"Event nhà giáo_Sát thủ cấp 90"} },
	},
}
tbConfig[16] = --一个细节
{
	nId = 16,
	szMessageType = "ClickNpc",
	szName = "Bấm vào hàng rong",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Hàng rong"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Mua tơ lụa",17} },
	},
}
tbConfig[17] = --一个细节
{
	nId = 17,
	szMessageType = "CreateCompose",
	szName = "Mua tơ lụa",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Tơ Tằm",1,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Ngân lượng",{nJxb=1},30000} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2574,1,0,0},nExpiredTime=20101213,},1,"Event nhà giáo_Hàng Rong"} },
	},
}
tbConfig[18] = --一个细节
{
	nId = 18,
	szMessageType = "ItemScript",
	szName = "Sử dụng Đỗ Khang tửu lễ bao",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,2580,-1,-1,-1},nExpiredTime=20101213,}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckFreeBagCell",	{1,"Hành trang không đủ chỗ, cần ít nhất không gian 1*1"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2572,1,0,0},nExpiredTime=20101213,},2,"Event nhà giáo_Sử dụng Đỗ Khang Tửu lễ bao"} },
	},
}
tbConfig[19] = --一个细节
{
	nId = 19,
	szMessageType = "ItemScript",
	szName = "Sử dụng tơ tằm hương bao",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,2577,-1,-1,-1},nExpiredTime=20101220,}},
	tbCondition = 
	{
		{"ThisActivity:CheckTask",	{TSK_SiChouXiangBao,nSCXiangBaoUpExp,"Sử dụng tơ tằm hương bao đạt đến giới hạn cao nhất, không thể sử dụng thêm.","<"} },
		{"ThisActivity:CheckTask",	{TSK_WCAndZYxiangbao,1e6,"Đại hiệp đã đạt giới hạn sử dụng vật phẩm này","<"} },
	},
	tbActition = 
	{
		{"ThisActivity:AddSichouxiangbaoAward",	{TSK_WCAndZYxiangbao} },
	},
}
tbConfig[20] = --一个细节
{
	nId = 20,
	szMessageType = "ItemScript",
	szName = "Sử dụng ngũ sắc hương bao",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,2578,-1,-1,-1},nExpiredTime=20101220,}},
	tbCondition = 
	{
		{"ThisActivity:CheckFreeRoom",	{2,3,1,"Hành trang không đủ chỗ, cần ít nhất không gian 2*3"} },
		{"ThisActivity:CheckTask",	{TSK_WCAndZYxiangbao,1e6,"Đại hiệp đã đạt giới hạn sử dụng vật phẩm này","<"} },
	},
	tbActition = 
	{
		{"ThisActivity:AddWucaixiangbaoAward",	{TSK_WCAndZYxiangbao} },
	},
}
tbConfig[21] = --一个细节
{
	nId = 21,
	szMessageType = "ItemScript",
	szName = "Sử dụng trung dược hương bao",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,2579,-1,-1,-1},nExpiredTime=20101220,}},
	tbCondition = 
	{
		{"ThisActivity:CheckFreeRoom",	{2,5,1,"Hành trang không đủ chỗ, cần ít nhất không gian 2*5"} },
		{"ThisActivity:CheckTask",	{TSK_WCAndZYxiangbao,1e6,"Đại hiệp đã đạt giới hạn sử dụng vật phẩm này","<"} },
	},
	tbActition = 
	{
		{"ThisActivity:AddZhongyaoxiangbaoAward",	{TSK_WCAndZYxiangbao} },
	},
}
tbConfig[22] = --一个细节
{
	nId = 22,
	szMessageType = "ClickNpc",
	szName = "Bấm vào thí luyện đường trưởng lão",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trưởng lão Thí Luyện Đường"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Nhận Đỗ Khang Tửu",14} },
	},
}

tbConfig[23] = --一个细节
{
	nId = 23,
	szMessageType = "nil",
	szName = "Dâng tặng Ngũ Sắc Hương Bao",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckItemInBag",	{{tbProp={6,1,2578,-1,-1,-1},},1,"Hành trang không có Ngũ Sắc Hương Bao"} },
	},
	tbActition = 
	{
		{"ThisActivity:Give5SHB",	{nEXP_Give_NSHB, TSK_Date_Give_NSHB} },
	},
}