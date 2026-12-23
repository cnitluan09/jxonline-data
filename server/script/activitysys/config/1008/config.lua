Include("\\script\\activitysys\\config\\1008\\variables.lua")
tbConfig = {}
tbConfig[1] =
{
	nId = 1,
	szMessageType = "ServerStart",
	szName = "Khi khởi động server sẽ tải Nguyệt Nhi",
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
	szName = "Bản đồ đánh quái nhận được lọ mật",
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
		{"NpcFunLib:DropSingleItem",	{ITEM_HONEY_BOTTLE,1,"7"} },
	},
}
--Cách kiếm nguyên liệu trong các hoạt động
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
		{"PlayerFunLib:GetItem",	{ITEM_TWIN_PEANUT,10,EVENT_LOG_TITLE,"TongKim1000"} },		
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "TongKim1000", "10 Quả Song Tử", 1}},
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
		{"PlayerFunLib:GetItem",	{ITEM_TWIN_PEANUT,30,EVENT_LOG_TITLE,"TongKim3000"} },		
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "TongKim3000", "30 Quả Song Tử", 1}},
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
		{"PlayerFunLib:GetItem",	{ITEM_TWIN_PEANUT,10,EVENT_LOG_TITLE,"VuotAi17"} },		
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "VuotAi17", "10 Quả Song Tử", 1}},
	},
}
tbConfig[6] =  --Vượt ải 28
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
		{"PlayerFunLib:GetItem",	{ITEM_TWIN_PEANUT,10,EVENT_LOG_TITLE,"VuotAi28"} },		
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "VuotAi28", "10 Quả Song Tử", 1}},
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
		{"PlayerFunLib:GetItem",	{ITEM_TWIN_PEANUT,10,EVENT_LOG_TITLE,"TieuDietThuyTacDauLinh"} },				
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "TieuDietThuyTacDauLinh", "10 Quả Song Tử", 1}},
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
		{"PlayerFunLib:GetItem",	{ITEM_TWIN_PEANUT,20,EVENT_LOG_TITLE,"TieuDietThuyTacDaiDauLinh"} },				
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "TieuDietThuyTacDaiDauLinh", "20 Quả Song Tử", 1}},
	},
}
tbConfig[9] = --Viêm đế - vượt ải thứ 10
{
	nId = 9,
	szMessageType = "YDBZguoguan",
	szName = "Vượt qua ải Viêm Đế thứ 10",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {10},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_TWIN_PEANUT,20,EVENT_LOG_TITLE,"VuotAiViemDe10"} },				
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "VuotAiViemDe10", "20 Quả Song Tử", 1}},		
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
		{"PlayerFunLib:GetItem",	{ITEM_TWIN_PEANUT,40,EVENT_LOG_TITLE,"TieuDietBossTheGioi"} },				
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "TieuDietBossTheGioi", "40 Quả Song Tử", 1}},			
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
		{"PlayerFunLib:GetItem",	{ITEM_TWIN_PEANUT,3,EVENT_LOG_TITLE,"TieuDietBossSatThu"} },				
		{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "TieuDietBossSatThu", "3 Quả Song Tử", 1}},				
	},
}

-----Đối thoại với Npc
tbConfig[12] =
{
	nId = 12,
	szMessageType = "ClickNpc",
	szName = "Bấm vào Nguyệt Nhi",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Nguyệt Nhi"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Hợp thành vật phẩm",13} },
		{"AddDialogOpt",	{"Online nhận thưởng",17} },
		{"AddDialogOpt",	{"Sự kiện Hoa Hồng",22} },
	},
}
tbConfig[13] =
{
	nId = 13,
	szMessageType = "CreateDialog",
	szName = "Đối thoại hợp thành vật phẩm",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Vị đại hiệp này có cần ta giúp gì không?",0},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Hợp thành Trà Giải Nhiệt",14} },
		{"AddDialogOpt",	{"Hợp thành Hộp Quà Màu Xanh",15} },	
	},
}
tbConfig[14] =
{
	nId = 14,
	szMessageType = "CreateCompose",
	szName = "Hợp thành Trà giải nhiệt",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Trà giải nhiệt",1,1,1,0.02},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"Đẳng cấp của ngươi chưa đủ 150, không thể tham gia hoạt động này",">="} },
		{"PlayerFunLib:CheckFreeBagCell",	{5,"default"} },
		{"AddOneMaterial",	{"Lọ mật",ITEM_HONEY_BOTTLE,1} },
		{"AddOneMaterial",	{"Thanh Thành Tuyết Nha",ITEM_THANH_THANH_TUYET_NHA,1} },
		{"AddOneMaterial",	{"Quả song tử",ITEM_TWIN_PEANUT,1} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_COOL_TEA,1,EVENT_LOG_TITLE, "GhepTraGiaiNhiet"} },
		--{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "GhepTraGiaiNhiet", "1 Trà giải nhiệt", 1}},
	},
}
tbConfig[15] =
{
	nId = 15,
	szMessageType = "CreateCompose",
	szName = "Hợp thành Quà màu xanh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Quà màu Xanh",1,1,1,0.02},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"Đẳng cấp của ngươi chưa đủ 150, không thể tham gia hoạt động này",">="} },
		{"PlayerFunLib:CheckFreeBagCell",	{5,"default"} },
		{"AddOneMaterial",	{"Quả song tử",ITEM_TWIN_PEANUT,1} },
		{"AddOneMaterial",	{"Lọ mật",ITEM_HONEY_BOTTLE,2} },		
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_BLUE_ROSE,1,EVENT_LOG_TITLE, "GhepQuaMauXanh"} },
		--{"tbVngTransLog:Write", {strTranLogFolder, nPromotionID, "GhepTraGiaiNhiet", "1 Trà giải nhiệt", 1}},
	},
}
tbConfig[16] =
{
	nId = 16,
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
tbConfig[17] =
{
	nId = 17,
	szMessageType = "CreateDialog",
	szName = "Đối thoại nhận Nến Đỏ",
	nStartDate = 201202130000,
	nEndDate  = 201202232400,
	tbMessageParam = {"Trong thời gian diễn ra sự kiện, các đại hiệp cấp 150 trở lên (trùng sinh không giới hạn) có thể tham gia hoạt động online nhận thưởng, cứ mỗi tiếng đồng hồ oline trên mạng sẽ nhận được 1 Nến Đỏ, mỗi ngày nhiều nhất chỉ nhận được 3 lần",0},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Online nhận phần thưởng",18} },
	},
}
tbConfig[18] =
{
	nId = 18,
	szMessageType = "nil",
	szName = "Quyết định nhận Nến đỏ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"PlayerFunLib:CheckTaskDaily",	{TSK_ONLINE_AWARD_DAILY_LIMIT,3,"Hôm nay ngươi không thể nhận nữa, ngày mai hãy quay lại.","<"} },
	},
	tbActition = 
	{
		{"ThisActivity:GiveRedCandle",	{nil} },
	},
}
tbConfig[19] = 
{
	nId = 19,
	szMessageType = "ItemScript",
	szName = "Sử dụng Trà giải nhiệt",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,30174,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"PlayerFunLib:CheckFreeBagCellWH",	{1, 1, 1,"default"} },
		{"PlayerFunLib:CheckInMap",	{"11,1,37,,176,162,78,80,174,121,153,101,99,100,20,53", "Chỉ có thể sử dụng tại các thành thị và các tân thủ thôn."} },		
		{"tbVNG_BitTask_Lib:CheckBitTaskValue", {tbBITTSK_LIMIT_TEA_USING, 1500, "Mỗi nhân vật chỉ được sử dụng vật phẩm này 1500 lần.", "<"}},	
	},
	tbActition = 
	{		
		{"ThisActivity:UseCoolTea",	{nil} },
	},
}
tbConfig[20] = 
{
	nId = 20,
	szMessageType = "ItemScript",
	szName = "Sử dụng Hộp quà trắng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,30175,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"PlayerFunLib:CheckFreeBagCellWH",	{1, 1, 1,"default"} },
		{"PlayerFunLib:CheckInMap",	{"11,1,37,,176,162,78,80,174,121,153,101,99,100,20,53", "Chỉ có thể sử dụng tại các thành thị và các tân thủ thôn."} },		
		{"PlayerFunLib:CheckTaskDaily",	{TSK_USE_WHITE_GIFT_DAILY_LIMIT,3,"Hôm nay ngươi không thể sử dụng vật phẩm này nữa, ngày mai hãy sử dụng tiếp.","<"} },
	},
	tbActition = 
	{			
		{"PlayerFunLib:AddExp",	{5e6,0,EVENT_LOG_TITLE,"SuDungHopQuaTrang"} },
		{"ThisActivity:WhiteGiftAddTask", {nil}},
	},
}
tbConfig[21] = 
{
	nId = 21,
	szMessageType = "ItemScript",
	szName = "Sử dụng quà màu xanh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,30179,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"PlayerFunLib:CheckFreeBagCellWH",	{1, 1, 1,"default"} },
		{"PlayerFunLib:CheckInMap",	{"11,1,37,,176,162,78,80,174,121,153,101,99,100,20,53", "Chỉ có thể sử dụng tại các thành thị và các tân thủ thôn."} },		
		{"tbVNG_BitTask_Lib:CheckBitTaskValue", {tbBITTSK_LIMIT_BLUE_GIFT_USING, 1000, "Mỗi nhân vật chỉ được sử dụng vật phẩm này 1000 lần.", "<"}},	
	},
	tbActition = 
	{		
		{"PlayerFunLib:AddExp",	{1e6,0,EVENT_LOG_TITLE,"SuDungQuaMauXanh"} },
		{"ThisActivity:CastSkillOnUsingBlueGift",	{nil} },
		{"ThisActivity:BlueGiftAddTask", {nil}},
	},
}
tbConfig[22] =
{
	nId = 22,
	szMessageType = "CreateDialog",
	szName = "Đối thoại sự kiện hoa hồng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Nếu các hạ có vật phẩm Hoa Hồng có thể giao nộp cho ta để tham gia sự kiện Hoa Hồng. Nội dung sự kiện như sau:<enter>- Thời gian nộp vật phẩm: <color=red>0h ngày 2-2-12 đến 24h ngày 28-2-2012<color><enter>- Thời gian tổng kết cuối cùng: <color=red>0h20 ngày 29-2-12<color><enter>- Thời gian nhận thưởng: <color=red>9h ngày 29-2-12 đến 24h ngày 29-2-2012<color>",0},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Cập nhật số lượng hoa đã nộp ngày 27",29} },
		{"AddDialogOpt",	{"Giao nộp Hoa Hồng",23} },
		{"AddDialogOpt",	{"Xem bảng xếp hạng",24} },	
		{"AddDialogOpt",	{"Nhận phần thưởng xếp hạng",25} },
	},
}
tbConfig[23] = --nộp quà màu xanh
{
	nId = 23,
	szMessageType = "CreateCompose",
	szName = "giao nộp Hoa Hồng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Nộp vật phẩm",1,1,1,0.02},
	tbCondition = 
	{			
		{"AddOneMaterial",	{"Hoa Hồng",{tbProp={6,1,30172,1,0,0},},1} },
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },	
		{"ThisActivity:GiveRoseCheckTime",	{nil} },
	},
	tbActition = 
	{
		{"ThisActivity:GiveRose",	{nil} },		
	},
}
tbConfig[24] =
{
	nId = 24,
	szMessageType = "nil",
	szName = "xem bảng xếp hạng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{				
	},
	tbActition = 
	{
		{"ThisActivity:ShowTopList",	{nil} },
	},
}
tbConfig[25] =
{
	nId = 25,
	szMessageType = "CreateDialog",
	szName = "Đối thoại sự kiện hoa hồng nhận thưởng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Xin chọn phần thưởng:",0},
	tbCondition = 
	{
		{"ThisActivity:TopListAwardCheckTime",	{nil} },
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Phần thưởng xếp hạng 1",26} },
		{"AddDialogOpt",	{"Phần thưởng xếp hạng 2",27} },	
		{"AddDialogOpt",	{"Phần thưởng xếp hạng 3",28} },
	},
}
tbConfig[26] =
{
	nId = 26,
	szMessageType = "nil",
	szName = "nhận phần thưởng hạng 1",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{	
		{"PlayerFunLib:CheckFreeBagCellWH",	{1, 1, 1,"default"} },			
	},
	tbActition = 
	{
		{"ThisActivity:GetTopListAward",	{1} },
	},
}
tbConfig[27] =
{
	nId = 27,
	szMessageType = "nil",
	szName = "nhận phần thưởng hạng 2",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{	
		{"PlayerFunLib:CheckFreeBagCellWH",	{1, 1, 1,"default"} },			
	},
	tbActition = 
	{
		{"ThisActivity:GetTopListAward",	{2} },
	},
}
tbConfig[28] =
{
	nId = 28,
	szMessageType = "nil",
	szName = "nhận phần thưởng hạng 3",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{			
	},
	tbActition = 
	{
		{"ThisActivity:GetTopListAward",	{3} },
	},
}
tbConfig[29] =
{
	nId = 29,
	szMessageType = "nil",
	szName = "cập nhật thông tin nộp hoa",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{			
	},
	tbActition = 
	{
		{"ThisActivity:UpdateRoseNumber",	{nil} },
	},
}