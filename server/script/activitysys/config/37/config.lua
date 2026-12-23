Include("\\script\\activitysys\\config\\37\\variables.lua")
tbConfig = {}
tbConfig[1] = --一个细节
{
	nId = 1,
	szMessageType = "ServerStart",
	szName = "Khi khởi động server sẽ tải Ông Già Noel",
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
tbConfig[2] = --一个细节
{
	nId = 2,
	szMessageType = "NpcOnDeath",
	szName = "Bản đồ đáno quái nhận được áo Giáng Sinh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
		{"NpcFunLib:CheckInMap",	{"321,322,75,227,340,93"} },
	},
	tbActition = 
	{
		{"NpcFunLib:DropSingleItem",	{ITEM_XMAS_CLOTHING,1,"6"} },
	},
}
tbConfig[3] = --一个细节
{
	nId = 3,
	szMessageType = "FinishSongJin",
	szName = "Điểm tích lũy Tống Kim cao cấp lớn hơn 1000 thấp hơn 3000 nhận được Túi Giáng Sinh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {-2,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
		{"PlayerFunLib:CheckTask",	{"751",1000,"",">="} },
		{"PlayerFunLib:CheckTask",	{"751",3000,"","<"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_XMAS_BAG,10,EVENT_LOG_TITLE,"TongKim1000NhanTuiNoel"} },
	},
}
tbConfig[4] = --一个细节
{
	nId = 4,
	szMessageType = "FinishSongJin",
	szName = "Điểm tích lũy Tống Kim cao cấp 3000 nhận được Túi Giáng Sinh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {-2,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
		{"PlayerFunLib:CheckTask",	{"751",3000,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_XMAS_BAG,30,EVENT_LOG_TITLE,"TongKim3000NhanTuiNoel"} },
	},
}
tbConfig[5] = --一个细节
{
	nId = 5,
	szMessageType = "Chuanguan",
	szName = "Vượt qua ải thứ 17 nhận được Túi Giáng Sinh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"17"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_XMAS_BAG,10,EVENT_LOG_TITLE,"VuotAi17NhanTuiNoel"} },
	},
}
tbConfig[6] = --一个细节
{
	nId = 6,
	szMessageType = "Chuanguan",
	szName = "Vượt qua ải thứ 28 nhận được Túi Giáng Sinh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"28"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_XMAS_BAG,10,EVENT_LOG_TITLE,"VuotAi28NhanTuiNoel"} },
	},
}
tbConfig[7] = --一个细节
{
	nId = 7,
	szMessageType = "NpcOnDeath",
	szName = "Thủy Tặc Đầu Lĩnh Phong Lăng Độ nhận được Túi Giáng Sinh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
		{"NpcFunLib:CheckBoatBoss",	{nil} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_XMAS_BAG,10,EVENT_LOG_TITLE,"TieuDietThuyTacDauLinhNhanTuiNoel"} },
	},
}
tbConfig[8] = --一个细节
{
	nId = 8,
	szMessageType = "NpcOnDeath",
	szName = "Thủy Tặc Đại Đầu Lĩnh Phong Lăng Độ nhận được Túi Giáng Sinh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
		{"NpcFunLib:CheckId",	{"1692"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_XMAS_BAG,20,EVENT_LOG_TITLE,"TieuDietThuyTacDaiDauLinhNhanTuiNoel"} },
	},
}
tbConfig[9] = --一个细节
{
	nId = 9,
	szMessageType = "YDBZguoguan",
	szName = "Viêm Đế vượt qua ải thứ 10 nhận được Túi Giáng Sinh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {10},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_XMAS_BAG,15,EVENT_LOG_TITLE,"VuotAiViemDe10NhanTuiNoel"} },
	},
}
tbConfig[10] = --一个细节
{
	nId = 10,
	szMessageType = "NpcOnDeath",
	szName = "Tiêu diệt Boss Hoàng Kim",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{

		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
		{"NpcFunLib:CheckWorldBoss",	{nil} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_XMAS_BAG,50,EVENT_LOG_TITLE,"TieuDietBossTheGioiNhanTuiNoel"} },
	},
}
tbConfig[11] = --一个细节
{
	nId = 11,
	szMessageType = "NpcOnDeath",
	szName = "Tiêu diệt Boss Sát Thủ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
		{"NpcFunLib:CheckKillerdBoss",	{90} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_XMAS_BAG,3,EVENT_LOG_TITLE,"TieuDietBossSatThuNhanTuiNoel"} },
	},
}
tbConfig[12] = --一个细节
{
	nId = 12,
	szMessageType = "Chuanguan",
	szName = "Vượt ải tiêu diệt Boss ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"30"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_XMAS_STAR,1,EVENT_LOG_TITLE,"chuangguan30"} },
	},
}
tbConfig[13] = --一个细节
{
	nId = 13,
	szMessageType = "YDBZ_KillMaxBoss",
	szName = "Viêm Đế tiêu diệt Boss cuối ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ThisActivity:YDBZ_GiveStar",	{nil} },
	},
}
tbConfig[14] = --一个细节
{
	nId = 14,
	szMessageType = "ClickNpc",
	szName = "Nhấn vào Đại Tùng Giáng Sinh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Đại Tùng Giáng Sinh"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Online nhận phần thưởng",15} },
		{"AddDialogOpt",	{"Hợp thành vật phẩm",17} },
	},
}
tbConfig[15] = --一个细节
{
	nId = 15,
	szMessageType = "CreateDialog",
	szName = "Đối thoại nhận Quần Giáng Sinh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Vào lúc 0:00-01-12-2011 đến 24:00-31-12-2011, các đại hiệp cấp 150 và 150 trở lên (trùng sinh không giới hạn) có thể tham gia hoạt động Giáng Sinh, cứ mỗi tiếng đồng hồ oline trên mạng sẽ nhận được 10 Quần Giáng Sinh và 40 Bánh Bí Đỏ, mỗi ngày nhiều nhất chỉ nhận được 5 lần",0},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Online nhận phần thưởng",16} },
	},
}
tbConfig[16] = --一个细节
{
	nId = 16,
	szMessageType = "nil",
	szName = "Quyết định nhận Quần Giáng Sinh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"ThisActivity:CheckTaskDaily",	{TSK_XMAS_TROUSERS_DAILY,50,"Hôm nay ngươi không thể nhận nữa, ngày mai hãy quay lại.","<"} },
	},
	tbActition = 
	{
		{"ThisActivity:GiveXmasTrousers",	{nil} },
	},
}
tbConfig[17] = --一个细节
{
	nId = 17,
	szMessageType = "CreateDialog",
	szName = "Đối thoại hợp thành vật phẩm",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trong thời gian hoạt động, đại hiệp ngươi có thể đến chỗ của ta đây hợp thành Hộp Quà Giáng Sinh, Ông Già Noel (nhỏ), Ông Già Noel (trung), Ông Già Noel (đại), Bánh Giáng Sinh, trong đó tỉ lệ hợp thành thành công của Hộp Quà Giáng Sinh là 70%, tỉ lệ hợp thành thành công của Ông Già Noel (tiểu) là 60%, tỉ lệ thành công hợp thành các vật phẩm khác là 100%, ngươi có muốn hợp thành không?",0},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Hợp thành Hộp Quà Giáng Sinh",18} },
		{"AddDialogOpt",	{"Hợp thành Ông Già Noel (nhỏ)",19} },
		--Tạm đóng - Modified By DinhHQ - 20111129
	--	{"AddDialogOpt",	{"Hợp thành Ông Già Noel (trung)",20} },
		{"AddDialogOpt",	{"Hợp thành Ông Già Noel (đại)",21} },
		{"AddDialogOpt",	{"Hợp thành Bánh Giáng Sinh",22} },
	},
}
tbConfig[18] = --一个细节
{
	nId = 18,
	szMessageType = "CreateCompose",
	szName = "Hợp thành Hộp Quà Giáng Sinh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Hộp quà giáng sinh",1,1,1,0.02,0,50},
	tbCondition = 
	{
		{"AddOneMaterial",	{"áo giáng sinh",ITEM_XMAS_CLOTHING,2} },
		{"AddOneMaterial",	{"Quần Giáng Sinh",ITEM_XMAS_TROUSERS,1} },
		--Change request Event Noel - Modified by DinhHQ - 20111129
		{"AddOneMaterial",	{"Ngân lượng",{nJxb=1},50000} },
	},
	tbActition = 
	{
		{"ThisActivity:ComposeXmasGift",	{nil} },
	},
}
tbConfig[19] = --一个细节
{
	nId = 19,
	szMessageType = "CreateCompose",
	szName = "Hợp thành Ông Già Noel (nhỏ)",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Ông Già Noel (nhỏ)",1,1,1,0.02,0,50},
	tbCondition = 
	{
		{"AddOneMaterial",	{"áo giáng sinh",ITEM_XMAS_CLOTHING,2} },
		{"AddOneMaterial",	{"Quần Giáng Sinh",ITEM_XMAS_TROUSERS,1} },
		{"AddOneMaterial",	{"Túi Giáng Sinh",ITEM_XMAS_BAG,1} },
		--Change request Event Noel - Modified by DinhHQ - 20111129
		{"AddOneMaterial",	{"Ngân lượng",{nJxb=1},100000} },
	},
	tbActition = 
	{
		{"ThisActivity:ComposeXmasPerson_S",	{nil} },
	},
}
tbConfig[20] = --一个细节
{
	nId = 20,
	szMessageType = "CreateCompose",
	szName = "Hợp thành Ông Già Noel (trung)",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Ông Già Noel (trung)",1,1,1,0.02,0,50},
	tbCondition = 
	{
		{"AddOneMaterial",	{"áo giáng sinh",ITEM_XMAS_CLOTHING,2} },
		{"AddOneMaterial",	{"Nón giáng sinh",{tbProp={6,1,3072,1,0,0},},1} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,3078,1,0,0},nExpiredTime=20120101,},1,EVENT_LOG_TITLE,"GhepNguoiTuyet(trung)"} },
	},
}
tbConfig[21] = --一个细节
{
	nId = 21,
	szMessageType = "CreateCompose",
	szName = "Hợp thành Ông Già Noel (đại)",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Ông Già Noel (đại)",1,1,1,0.02,0,50},
	tbCondition = 
	{
		{"AddOneMaterial",	{"áo giáng sinh",ITEM_XMAS_CLOTHING,2} },
		{"AddOneMaterial",	{"Quần Giáng Sinh",ITEM_XMAS_TROUSERS,1} },
		{"AddOneMaterial",	{"Túi Giáng Sinh",ITEM_XMAS_BAG,1} },
		{"AddOneMaterial",	{"Nón giáng sinh",{tbProp={6,1,3072,1,0,0},},2} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,3079,1,0,0},nExpiredTime=20120101,},1,EVENT_LOG_TITLE,"GhepNguoiTuyet(lon)"} },
	},
}
tbConfig[22] = --一个细节
{
	nId = 22,
	szMessageType = "CreateCompose",
	szName = "Hợp thành Bánh Giáng Sinh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Bánh Giáng Sinh",1,1,1,0.02,0,50},
	tbCondition = 
	{
		{"AddOneMaterial",	{"áo giáng sinh",ITEM_XMAS_CLOTHING,2} },
		{"AddOneMaterial",	{"Túi Giáng Sinh",ITEM_XMAS_BAG,1} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,3082,1,0,0},nExpiredTime=20120101,},1,EVENT_LOG_TITLE,"composeXmasCake"} },
	},
}
tbConfig[23] = --一个细节
{
	nId = 23,
	szMessageType = "ClickNpc",
	szName = "Nhấn vào Ông Già Noel",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Ông Già Noel"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"SetDialogTitle",	{"Vào lúc 0:00-01-12-2011 đến 24:00-31-12-2011, các đại hiệp cấp 150 và 150 trở lên (trùng sinh không giới hạn) có thể đến đây sử dụng 300, 400, 500 Ngôi Sao để đổi lấy lệnh bài triệu hồi Boss Trương Tuyên, Kim Thí Lượng, Mộ Dung Toàn, xin hỏi ngươi muốn đổ loại nào?"} },		
		{"AddDialogOpt",	{"Lệnh Bài triệu hồi Boss Trương Tuyên",24} },
		{"AddDialogOpt",	{"Lệnh Bài triệu hồi Boss Kim Thí Lượng",25} },
		{"AddDialogOpt",	{"Lệnh Bài triệu hồi Mộ Dung Toàn",26} },
		--Đền bù exp - Modified by DinhHQ - 20111201
		--{"AddDialogOpt",	{"Nhận đền bù điểm kinh nghiệm",33} },
		--Hoạt động thứ 3 - Modified By DinhHQ -20111215
		{"AddDialogOpt",	{"Món quà đêm giáng sinh",34} },
		{"AddDialogOpt",	{"Hợp thành ông già Noel hồng",38} },
	},
}
tbConfig[24] = --一个细节
{
	nId = 24,
	szMessageType = "CreateCompose",
	szName = "Lệnh Bài triệu hồi Boss Trương Tuyên",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Lệnh bài Boss - Trương Tuyên",1,1,1,1,0,50},
	tbCondition = 
	{
		--Change request event noel - Modified By DinhHQ - 20111129
		{"AddOneMaterial",	{"Ngôi Sao",ITEM_XMAS_STAR,300} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,3083,1,0,0},nExpiredTime=20120101,},1,EVENT_LOG_TITLE,"DoiLenhBaiGoiBossTaiNpcOngGiaNoel"} },
	},
}
tbConfig[25] = --一个细节
{
	nId = 25,
	szMessageType = "CreateCompose",
	szName = "Lệnh Bài triệu hồi Boss Kim Thí Lượng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Lệnh bài Boss - Kim Thí Lượng",1,1,1,1,0,50},
	tbCondition = 
	{
		--Change request event noel - Modified By DinhHQ - 20111129
		{"AddOneMaterial",	{"Ngôi Sao",ITEM_XMAS_STAR,400} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,3084,1,0,0},nExpiredTime=20120101,},1,EVENT_LOG_TITLE,"DoiLenhBaiGoiBossTaiNpcOngGiaNoel"} },
	},
}
tbConfig[26] = --一个细节
{
	nId = 26,
	szMessageType = "CreateCompose",
	szName = "Lệnh Bài triệu hồi Mộ Dung Toàn",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Lệnh bài Boss - Mộ Dung Toàn",1,1,1,1,0,50},
	tbCondition = 
	{
		--Change request event noel - Modified By DinhHQ - 20111129
		{"AddOneMaterial",	{"Ngôi Sao",ITEM_XMAS_STAR,500} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,3085,1,0,0},nExpiredTime=20120101,},1,EVENT_LOG_TITLE,"DoiLenhBaiGoiBossTaiNpcOngGiaNoel"} },
	},
}
tbConfig[27] = --一个细节
{
	nId = 27,
	szMessageType = "ItemScript",
	szName = "Sử dụng Ông Già Noel (nhỏ)",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,3077,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"PlayerFunLib:CheckFreeBagCell",	{3,"default"} },
		{"PlayerFunLib:CheckInMap",	{"11,1,37,,176,162,78,80,174,121,153,101,99,100,20,53", "Chỉ có thể sử dụng tại các thành thị và các tân thủ thôn."} },
		{"ThisActivity:CheckTask",	{TSK_XMAS_PERSON_S_LIMIT,MAX_USED_XMAS_PERSON_S_LIMIT,"Ngươi đã sử dụng đủ Ông Già Noel (nhỏ), không thể sử dụng thêm nữa!","<"} },
	},
	tbActition = 
	{
		{"ThisActivity:UseXmasPerson_S",	{nil} },
	},
}
tbConfig[28] = --一个细节
{
	nId = 28,
	szMessageType = "ItemScript",
	szName = "Sử dụng Ông Già Noel (trung)",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,3078,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"PlayerFunLib:CheckFreeBagCell",	{3,"default"} },
		{"PlayerFunLib:CheckInMap",	{"11,1,37,,176,162,78,80,174,121,153,101,99,100,20,53", "Chỉ có thể sử dụng tại các thành thị và các tân thủ thôn."} },
		{"ThisActivity:CheckTask",	{TSK_XMAS_PERSON_M_LIMIT,MAX_USED_XMAS_PERSON_M_LIMIT,"Ngươi đã sử dụng đủ Ông Già Noel (trung), không thể sử dụng thêm nữa!","<"} },
	},
	tbActition = 
	{
		{"ThisActivity:UseXmasPerson_M",	{nil} },
	},
}
tbConfig[29] = --一个细节
{
	nId = 29,
	szMessageType = "ItemScript",
	szName = "Sử dụng Ông Già Noel (đại)",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,3079,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"PlayerFunLib:CheckFreeBagCell",	{3,"default"} },
		{"PlayerFunLib:CheckInMap",	{"11,1,37,,176,162,78,80,174,121,153,101,99,100,20,53", "Chỉ có thể sử dụng tại các thành thị và các tân thủ thôn."} },
		{"ThisActivity:CheckTask",	{TSK_XMAS_PERSON_L_LIMIT,MAX_USED_XMAS_PERSON_L_LIMIT,"Ngươi đã sử dụng đủ Ông Già Noel (đại), không thể sử dụng thêm nữa!","<"} },
	},
	tbActition = 
	{
		{"ThisActivity:UseXmasPerson_L",	{nil} },
	},
}
tbConfig[30] = --一个细节
{
	nId = 30,
	szMessageType = "ItemScript",
	szName = "Sử dụng hộp quà giáng sinh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,3080,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"PlayerFunLib:CheckFreeBagCell",	{3,"default"} },
		{"PlayerFunLib:CheckInMap",	{"11,1,37,,176,162,78,80,174,121,153,101,99,100,20,53", "Chỉ có thể sử dụng tại các thành thị và các tân thủ thôn."} },
		{"ThisActivity:CheckTask",	{TSK_XMAS_GIFT_LIMIT,MAX_USED_XMAS_GIFT_LIMIT,"Ngươi đã sử dụng đủ Hộp Quà Giáng Sinh, không thể giao thêm được nữa!","<"} },
	},
	tbActition = 
	{
		{"ThisActivity:UseXmasGift",	{nil} },
	},
}
tbConfig[31] = --一个细节
{
	nId = 31,
	szMessageType = "ItemScript",
	szName = "Sử dụng Bánh Giáng Sinh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,3082,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"PlayerFunLib:CheckFreeBagCell",	{3,"default"} },
		{"PlayerFunLib:CheckInMap",	{"11,1,37,,176,162,78,80,174,121,153,101,99,100,20,53", "Chỉ có thể sử dụng tại các thành thị và các tân thủ thôn."} },
		{"ThisActivity:CheckTask",	{TSK_XMAS_CAKE_LIMIT,MAX_USED_XMAS_CAKE_LIMIT,"Ngươi đã sử dụng đủ Bánh Giáng Sinh rồi, không thể giao thêm được nữa!","<"} },
	},
	tbActition = 
	{
		{"ThisActivity:UseXmasCake",	{nil} },
	},
}
tbConfig[32] = --一个细节
{
	nId = 32,
	szMessageType = "OnLogin",
	szName = "Người chơi trực tuyến",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ThisActivity:PlayerOnLogin",	{nil} },
	},
}
tbConfig[33] = 
{
	nId = 33,
	szMessageType = "nil",
	szName = "Nhận đền bù giáng sinh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"ThisActivity:CheckTimeGetCompensation",	{nil} },
		{"tbVNG_BitTask_Lib:CheckBitTaskValue", {{nTaskID = 2911,nStartBit = 29,nBitCount = 1,nMaxValue = 1}, 0, "Mỗi nhân vật chỉ được nhận thưởng 1 lần", "=="}},	
	},
	tbActition = 
	{
		{"tbVNG_BitTask_Lib:setBitTask", {{nTaskID = 2911,nStartBit = 29,nBitCount = 1,nMaxValue = 1}, 1}},
		{"PlayerFunLib:AddExp",	{18e6,0,"Event_Noel","NhanThuongDenBuTrongCay"} },
	},
}
tbConfig[34] =
{
	nId = 34,
	szMessageType = "CreateDialog",
	szName = "Đối thoại nhận phần thưởng đêm giáng sinh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Vào lúc 0:00-24-12-2011 đến 24:00-25-12-2011, các đại hiệp cấp 150 và 150 trở lên (trùng sinh không giới hạn) có thể đến gặp ta để nhận món quà giáng sinh là 200 triệu điểm kinh nghiệm không cộng dồn, mỗi nhân vật chỉ có thể nhận một lần duy nhất.",0},
	tbCondition = 
	{		
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Ta muốn nhận thưởng",35} },
	},
}
tbConfig[35] = 
{
	nId = 35,
	szMessageType = "nil",
	szName = "nhận phần thưởng đêm giáng sinh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"ThisActivity:CheckTimeGetFreeExp",	{nil} },
		{"tbVNG_BitTask_Lib:CheckBitTaskValue", {{nTaskID = 2912,nStartBit = 20,nBitCount = 1,nMaxValue = 1}, 0, "Mỗi nhân vật chỉ được nhận thưởng 1 lần", "=="}},	
	},
	tbActition = 
	{
		{"tbVNG_BitTask_Lib:setBitTask", {{nTaskID = 2912,nStartBit = 20,nBitCount = 1,nMaxValue = 1}, 1}},
		{"PlayerFunLib:AddExp",	{200e6,0,"Event_Noel","NhanThuongDiemKinhNghiemDemGiangSinh"} },
	},
}
tbConfig[36] =--Click hàng rong mua gà quay quay
{
	nId = 36,
	szMessageType = "ClickNpc",
	szName = "Nhấn vào Hàng rong",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Hàng rong"},
	tbCondition = 
	{
	},
	tbActition = 
	{		
		{"AddDialogOpt",	{"Mua Gà Quay",37} },
	},
}
tbConfig[37] =
{
	nId = 37,
	szMessageType = "CreateCompose",
	szName = "Mua Gà Quay",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Gà quay",1,1,1,0.02,0,50},
	tbCondition = 
	{		
		{"AddOneMaterial",	{"Ngân lượng",{nJxb=1},10000} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{szName="Gà quay",tbProp={6,1,30167,1,0,0},nExpiredTime=20120101,},1,EVENT_LOG_TITLE,"MuaGaQuay"} },
	},
}
tbConfig[38] =
{
	nId = 38,
	szMessageType = "CreateCompose",
	szName = "Hợp thành ông già Noel hồng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Ông già Noel hồng",1,1,1,0.02,0,50},
	tbCondition = 
	{		
		{"AddOneMaterial",	{"Gà quay",{tbProp={6,1,30167,1,0,0},nExpiredTime=20120101,},1} },		
		{"AddOneMaterial",	{"Bánh bí đỏ",{tbProp={6,1,30166,1,0,0},nExpiredTime=20120101,},1} },
		{"AddOneMaterial",	{"Nón giáng sinh",ITEM_XMAS_HAT,1} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30168,1,0,0},nExpiredTime=20120101,},1, EVENT_LOG_TITLE, "GhepOngGiaNoelHong"} },
	},
}
tbConfig[39] = 
{
	nId = 39,
	szMessageType = "ItemScript",
	szName = "Sử dụng Ông Già Noel hồng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,30168,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"PlayerFunLib:CheckFreeBagCellWH",	{3, 3, 1,"default"} },
		{"PlayerFunLib:CheckInMap",	{"11,1,37,,176,162,78,80,174,121,153,101,99,100,20,53", "Chỉ có thể sử dụng tại các thành thị và các tân thủ thôn."} },
		{"PlayerFunLib:CheckTask",	{2916,1500,"Mỗi nhân vật chỉ được phép sử dụng tối đa 1500 vật phẩm Ông già Noel hồng","<"} },		
	},
	tbActition = 
	{
		{"ThisActivity:UseXmasPerson_Pink",	{nil} },
	},
}