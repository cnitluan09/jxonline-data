Include("\\script\\activitysys\\config\\1010\\variables.lua")
Include("\\script\\activitysys\\config\\1010\\award_ext.lua")
tbConfig = {}
tbConfig[1] =
{
	nId = 1,
	szMessageType = "ServerStart",
	szName = "Khi khởi động server",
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
tbConfig[2] =
{
	nId = 2,
	szMessageType = "NpcOnDeath",
	szName = "Bản đồ đánh quái nhận Bột Mì",
	nStartDate = 201206030000,
	nEndDate  = 201206302400,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
		{"NpcFunLib:CheckInMap",	{"340,321,322,225,226,227,75"} },
	},
	tbActition = 
	{
		{"ThisActivity:DropItemRandom",	{nil} },
	},
}
tbConfig[3] = --Tống kim 1000 điểm
{
	nId = 3,
	szMessageType = "FinishSongJin",
	szName = "Tống kim cao cấp 1000 điểm",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {-2,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTask",	{"751",1000,"",">="} },
		{"PlayerFunLib:CheckTask",	{"751",3000,"","<"} },
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_MILK,10,EVENT_LOG_TITLE,"TongKim1000"} },		
	},
}
tbConfig[4] = --Tống kim 3000 điểm
{
	nId = 4,
	szMessageType = "FinishSongJin",
	szName = "Tống kim cao cấp 3000 điểm",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {-2,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTask",	{"751",3000,"",">="} },
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_MILK,30,EVENT_LOG_TITLE,"TongKim3000"} },		
	},
}
tbConfig[5] =		--Vượt ải 17
{
	nId = 5,
	szMessageType = "Chuanguan",
	szName = "Vượt qua ải 17",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"17"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{	
		{"PlayerFunLib:GetItem",	{ITEM_MILK,10,EVENT_LOG_TITLE,"VuotAi17"} },		
	},
}
tbConfig[6] =		--Vượt ải 17
{
	nId = 6,
	szMessageType = "Chuanguan",
	szName = "Vượt qua ải 28",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"28"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{	
		{"PlayerFunLib:GetItem",	{ITEM_MILK,10,EVENT_LOG_TITLE,"VuotAi28"} },		
	},
}
tbConfig[7] = --Thủy tặc đầu lĩnh
{
	nId = 7,
	szMessageType = "NpcOnDeath",
	szName = "Giết chết 1 thủy tặc đầu lĩnh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckBoatBoss",	{nil} },
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_MILK,10,EVENT_LOG_TITLE,"TieuDietThuyTacDauLinh"} },				
	},
}
tbConfig[8] = --thuỷ tặc đại đầu lĩnh
{
	nId = 8,
	szMessageType = "NpcOnDeath",
	szName = "Tiêu diệt thuỷ tặc đại đầu lĩnh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
		{"NpcFunLib:CheckId",	{"1692"} },
		{"NpcFunLib:CheckInMap",	{"337,338,339"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_MILK,20,EVENT_LOG_TITLE,"TieuDietThuyTacDaiDauLinh"} },				
	},
}
tbConfig[9] = --Viêm đế - vượt ải thứ 10
{
	nId = 9,
	szMessageType = "YDBZguoguan",
	szName = "Vượt qua ải Viêm Đế thứ 6",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {6},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_MILK,15,EVENT_LOG_TITLE,"VuotAiViemDe6"} },				
	},
}
tbConfig[10] = --Boss Hoàng Kim
{
	nId = 10,
	szMessageType = "NpcOnDeath",
	szName = "Tiêu diệt boss Hoàng Kim",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckWorldBoss",	{nil} },
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_MILK,30,EVENT_LOG_TITLE,"TieuDietBossTheGioi"} },				
	},
}
tbConfig[11] = --boss sát thủ
{
	nId = 11,
	szMessageType = "NpcOnDeath",
	szName = "Nhiệm vụ sát thủ cấp 90",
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
		{"PlayerFunLib:GetItem",	{ITEM_MILK,3,EVENT_LOG_TITLE,"TieuDietBossSatThu"} },				
	},
}
--Đối thoại Npc
tbConfig[12] = --一个细节
{
	nId = 12,
	szMessageType = "ClickNpc",
	szName = "click npc name lingfan",
	nStartDate = 201206030000,
	nEndDate  = 201206302400,
	tbMessageParam = {"Hàng rong"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Mua nguyên liệu ghép bánh sinh nhật",21} },
	},
}
tbConfig[13] = --一个细节
{
	nId = 13,
	szMessageType = "CreateCompose",
	szName = "compose shijin",
	nStartDate = 201206030000,
	nEndDate  = 201206302400,
	tbMessageParam = {"Nguyên Liệu Bơ",1,1,1,0.02,0,50},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"AddOneMaterial",	{"Ngân lượng",{nJxb=1},10000} }, --Mua nguyên liệu tốn 1v lượng
	},
	tbActition = 
	{
		{"SetDialogTitle",	{"Có thể dùng 1 vạn lượng để mua nguyên liệu Bơ để ghép thành bánh Sinh Nhật Võ Lâm Truyền Kỳ"} },		
		{"PlayerFunLib:GetItem",	{ITEM_BUTTER,1,EVENT_LOG_TITLE,"Nguyenlieubo"} },
	},
}
tbConfig[14] = --Đối thoại Thợ làm bánh
{
	nId = 14,
	szMessageType = "ClickNpc",
	szName = "Bấm vào Thợ làm bánh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Thợ Làm Bánh"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"SetDialogTitle",	{"<npc>Đến thật đúng lúc, ta đang có một số hoạt động cho ngươi "} },		
		{"AddDialogOpt",	{"Hoạt động làm Bánh Kem",15} },
		{"AddDialogOpt",	{"Hoạt động Nhận thưởng ",20} },
	},
}
tbConfig[15] =
{
	nId = 15,
	szMessageType = "CreateDialog",
	szName = "Đối thoại với Thợ làm bánh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Chỗ ta đang có hoạt động làm <color=red>Bánh Kem <color>, ngươi muốn tham gia hoạt động nào"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Ta muốn đổi Bột Mì",26} },		
		{"AddDialogOpt",	{"Ta muốn làm Bánh Kem Thường",16} },		
		{"AddDialogOpt",	{"Ta muốn làm Bánh Kem Chocolate",17} },		
		{"AddDialogOpt",	{"Ta muốn Làm Bánh Kem Trái Cây",18} },		
		{"AddDialogOpt",	{"Ta muốn Làm Bánh Sinh Nhật Võ Lâm Truyền Kỳ",19} },		
	},
}
tbConfig[16] = 
{
	nId = 16,
	szMessageType = "CreateCompose",
	szName = "Ta muốn làm Bánh Kem Thường",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Bánh Kem Thường",1,1,1,0.02},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"Đẳng cấp của ngươi không đủ, lần sau hãy đến nhé!",">="} },
		{"AddOneMaterial",	{"Nguyên liệu Bột Mì",ITEM_FLOUR,2} },
		{"AddOneMaterial",	{"Nguyên liệu Đường",ITEM_ROAD,1} },
		{"AddOneMaterial",	{"Nguyên liệu Sữa",ITEM_MILK,1} },
		{"AddOneMaterial",	{"Nguyên liệu Bơ",ITEM_BUTTER,2} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_OFTEN_CAKES,1,EVENT_LOG_TITLE,"GhepBanhKemThuong"} },
	},
}
tbConfig[17] = 
{
	nId = 17,
	szMessageType = "CreateCompose",
	szName = "Ta muốn làm Bánh Kem Chocolate",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Bánh Kem Chocolate",1,1,1,0.02},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"Đẳng cấp của ngươi không đủ, lần sau hãy đến nhé!",">="} },
		{"AddOneMaterial",	{"Nguyên liệu Bột Mì",ITEM_FLOUR,2} },
		{"AddOneMaterial",	{"Nguyên liệu Đường",ITEM_ROAD,1} },
		{"AddOneMaterial",	{"Nguyên liệu Sữa",ITEM_MILK,1} },
		{"AddOneMaterial",	{"Nguyên liệu Bơ",ITEM_BUTTER,2} },
		{"AddOneMaterial",	{"Nguyên liệu Chocolate",ITEM_CHOCOLATE,1} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_CHOCOLATE_CAKES,1,EVENT_LOG_TITLE,"GhepBanhKemChocolate"} },
	},
}
tbConfig[18] = 
{
	nId = 18,
	szMessageType = "CreateCompose",
	szName = "Ta muốn làm Bánh Kem Trái Cây",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Bánh Kem Trái Cây",1,1,1,0.02},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"Đẳng cấp của ngươi không đủ, lần sau hãy đến nhé!",">="} },
		{"AddOneMaterial",	{"Nguyên liệu Bột Mì",ITEM_FLOUR,2} },
		{"AddOneMaterial",	{"Nguyên liệu Đường",ITEM_ROAD,1} },
		{"AddOneMaterial",	{"Nguyên liệu Sữa",ITEM_MILK,1} },
		{"AddOneMaterial",	{"Nguyên liệu Bơ",ITEM_BUTTER,2} },
		{"AddOneMaterial",	{"Nguyên liệu Trái Cây",ITEM_FRUIT,1} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_FRUIT_CAKES,1,EVENT_LOG_TITLE,"GhepBanhKemTraiCay"} },
	},
}
tbConfig[19] = 
{
	nId = 19,
	szMessageType = "CreateCompose",
	szName = "Ta muốn làm Bánh Sinh Nhật Võ Lâm Truyền Kỳ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Bánh Sinh Nhật Võ Lâm Truyền Kỳ",1,1,1,0.02},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"Đẳng cấp của ngươi không đủ, lần sau hãy đến nhé!",">="} },
		{"AddOneMaterial",	{"Nguyên liệu Bột Mì",ITEM_FLOUR,2} },
		{"AddOneMaterial",	{"Nguyên liệu Đường",ITEM_ROAD,1} },
		{"AddOneMaterial",	{"Nguyên liệu Sữa",ITEM_MILK,1} },
		{"AddOneMaterial",	{"Nguyên liệu Bơ",ITEM_BUTTER,2} },
		{"AddOneMaterial",	{"Nguyên liệu Trái Cây",ITEM_FRUIT,1} },
		{"AddOneMaterial",	{"Nguyên liệu Chocolate",ITEM_CHOCOLATE,1} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_BIRTHDAY_CAKE,1,EVENT_LOG_TITLE,"GhepBanhSinhNhatVLTK"} },
	},
}
tbConfig[20] =
{
	nId = 20,
	szMessageType = "nil",
	szName = "Nhận thưởng hoạt động",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"Đẳng cấp của ngươi không đủ, lần sau hãy đến nhé!",">="} },
		{"ThisActivity:CheckAwardExp", {"Nhận thưởng trong thời gian từ 0h00 ngày 11/06/2012 đến 24h00 ngày 11/06/2012 "},},
		{"tbVNG_BitTask_Lib:CheckBitTaskValue",	{tbBITTSK_GET_EXP,0,"Ngươi đã nhận phần thưởng hoạt động rồi, không thể nhận thêm nữa!","=="} },
	},
	tbActition = 
	{
		{"tbVNG_BitTask_Lib:setBitTask", {tbBITTSK_GET_EXP, 1}},
		{"PlayerFunLib:AddExp",	{100e6,0,EVENT_LOG_TITLE,"Nhan100trExpTaiNpcThoLamBanh"} },
	},
}
tbConfig[21] = --一个细节
{
	nId = 21,
	szMessageType = "CreateCompose",
	szName = "compose shijin",
	nStartDate = 201206030000,
	nEndDate  = 201206302400,
	tbMessageParam = {"Bơ",1,1,1,0.02,0,50},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"AddOneMaterial",	{"Ngân lượng",{nJxb=1},10000} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_BUTTER,1,EVENT_LOG_TITLE,"MuaNguyenLieuBotaiNpcHangRong"} },
	},
}
--Sử dụng Item
tbConfig[22] = 
{
	nId = 22,
	szMessageType = "ItemScript",
	szName = "Sử dụng Bánh Kem Thường",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,30210,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		--{"PlayerFunLib:CheckFreeBagCellWH",	{1, 1, 1,"default"} },
		{"PlayerFunLib:CheckInMap",	{"11,1,37,,176,162,78,80,174,121,153,101,99,100,20,53", "Chỉ có thể sử dụng tại các thành thị và các tân thủ thôn."} },		
		{"tbVNG_BitTask_Lib:CheckBitTaskValue", {tbBITTSK_LIMIT_USE_OFTEN_CAKE, 1000, "Sử dụng vật phẩm quá giới hạn, không thể sử dụng thêm", "<"}},	
	},
	tbActition = 
	{		
		{"tbVNG_BitTask_Lib:addTask", {tbBITTSK_LIMIT_USE_OFTEN_CAKE, 1}},
		{"PlayerFunLib:AddExp",	{1e6,0,EVENT_LOG_TITLE,"SuDungBanhKemThuong"} },
	},
}
tbConfig[23] = 
{
	nId = 23,
	szMessageType = "ItemScript",
	szName = "Sử dụng Bánh Chocolate",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,30211,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"PlayerFunLib:CheckFreeBagCellWH",	{1, 1, 1,"default"} },
		{"PlayerFunLib:CheckInMap",	{"11,1,37,,176,162,78,80,174,121,153,101,99,100,20,53", "Chỉ có thể sử dụng tại các thành thị và các tân thủ thôn."} },		
		{"tbVNG_BitTask_Lib:CheckBitTaskValue", {tbBITTSK_LIMIT_USE_CAKE, 1500, "Sử dụng vật phẩm quá giới hạn, không thể sử dụng thêm", "<"}},	
	},
	tbActition = 
	{		
		{"tbVNG_BitTask_Lib:addTask", {tbBITTSK_LIMIT_USE_CAKE, 1}},
		{"PlayerFunLib:AddExp",	{12e6,0,EVENT_LOG_TITLE,"SuDungBanhChocolate"} },
		{"ThisActivity:UseCake",{tbBITTSK_LIMIT_USE_CAKE,1500,2}},
	},
}
tbConfig[24] = 
{
	nId = 24,
	szMessageType = "ItemScript",
	szName = "Sử dụng Bánh Trái Cây",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,30212,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"PlayerFunLib:CheckFreeBagCellWH",	{1, 1, 1,"default"} },
		{"PlayerFunLib:CheckInMap",	{"11,1,37,,176,162,78,80,174,121,153,101,99,100,20,53", "Chỉ có thể sử dụng tại các thành thị và các tân thủ thôn"} },		
		{"tbVNG_BitTask_Lib:CheckBitTaskValue", {tbBITTSK_LIMIT_USE_CAKE, 1500, "Sử dụng vật phẩm quá giới hạn, không thể sử dụng thêm", "<"}},	
	},
	tbActition = 
	{
		{"tbVNG_BitTask_Lib:addTask", {tbBITTSK_LIMIT_USE_CAKE, 1}},
		{"PlayerFunLib:AddExp",	{6e6,0,EVENT_LOG_TITLE,"SuDungBanhTraiCay"} },
		{"ThisActivity:UseCake",{tbBITTSK_LIMIT_USE_CAKE,1500,1}},
	},
}
tbConfig[25] = 
{
	nId = 25,
	szMessageType = "ItemScript",
	szName = "Sử dụng Bánh Sinh Nhật",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,30213,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"PlayerFunLib:CheckFreeBagCellWH",	{1, 1, 1,"default"} },
		{"PlayerFunLib:CheckInMap",	{"11,1,37,,176,162,78,80,174,121,153,101,99,100,20,53", "Chỉ có thể sử dụng tại các thành thị và các tân thủ thôn"} },		
		{"tbVNG_BitTask_Lib:CheckBitTaskValue", {tbBITTSK_LIMIT_USE_BIRTHDAY_CAKE, 200, "Sử dụng vật phẩm quá giới hạn, không thể sử dụng thêm", "<"}},	
	},
	tbActition = 
	{		
		{"tbVNG_BitTask_Lib:addTask", {tbBITTSK_LIMIT_USE_BIRTHDAY_CAKE, 1}},
		{"PlayerFunLib:AddExp",	{6e6,0,EVENT_LOG_TITLE,"SuDungBanhSinhNhat"} },
		{"ThisActivity:UseCakeBirthday",{tbBITTSK_LIMIT_USE_BIRTHDAY_CAKE,200}},
	},
}
tbConfig[26] = 
{
	nId = 26,
	szMessageType = "CreateCompose",
	szName = "Ta muốn đổi Bột Mì thành Đường",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Bột Mì",1,1,1,0.02},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"Đẳng cấp của ngươi không đủ, lần sau hãy đến nhé!",">="} },
		{"AddOneMaterial",	{"Nguyên liệu Bột Mì",ITEM_FLOUR,5} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_ROAD,1,EVENT_LOG_TITLE,"DoiBotMi"} },
	},
}