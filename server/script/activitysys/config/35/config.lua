Include("\\script\\activitysys\\config\\35\\variables.lua")
tbConfig = {}
tbConfig[1] = --一个细节
{
	nId = 1,
	szMessageType = "FinishSongJin",
	szName = "finish songjing and mark >= 3000",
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
		{"PlayerFunLib:GetItem",	{ITEM_SEED,40,EVENT_LOG_TITLE,"TongKimDat3000DiemNhanHatGiong"} },
		{"tbVngTransLog:Write", {"201201_event_tet/", 22, "TongKimDat3000DiemNhanHatGiong", "40 Hạt Giống", 1}},
	},
}
tbConfig[2] = --一个细节
{
	nId = 2,
	szMessageType = "Chuanguan",
	szName = "chuangguan_17",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"17"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_SEED,10,EVENT_LOG_TITLE,"VuotQuaAi17NhanHatGiong"} },
		{"tbVngTransLog:Write", {"201201_event_tet/", 22, "VuotQuaAi17NhanHatGiong", "10 Hạt Giống", 1}},
	},
}
tbConfig[3] = --一个细节
{
	nId = 3,
	szMessageType = "Chuanguan",
	szName = "chuangguan_28",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"28"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_SEED,10,EVENT_LOG_TITLE,"VuotQuaAi28NhanHatGiong"} },
		{"tbVngTransLog:Write", {"201201_event_tet/", 22, "VuotQuaAi28NhanHatGiong", "10 Hạt Giống", 1}},
	},
}
tbConfig[4] = --一个细节
{
	nId = 4,
	szMessageType = "NpcOnDeath",
	szName = "fengling_leader",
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
		{"PlayerFunLib:GetItem",	{ITEM_SEED,10,EVENT_LOG_TITLE,"TieuDietThuyTacDauLinhNhanHatGiong"} },
		{"tbVngTransLog:Write", {"201201_event_tet/", 22, "TieuDietThuyTacDauLinhNhanHatGiong", "10 Hạt Giống", 1}},
	},
}
tbConfig[5] = --一个细节
{
	nId = 5,
	szMessageType = "NpcOnDeath",
	szName = "fengling_bigleader",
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
		{"PlayerFunLib:GetItem",	{ITEM_SEED,20,EVENT_LOG_TITLE,"TieuDietThuyTacDaiDauLinhNhanHatGiong"} },
		{"tbVngTransLog:Write", {"201201_event_tet/", 22, "TieuDietThuyTacDaiDauLinhNhanHatGiong", "20 Hạt Giống", 1}},
	},
}
tbConfig[6] = --一个细节
{
	nId = 6,
	szMessageType = "YDBZguoguan",
	szName = "YDBZ_10",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {10},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_SEED,20,EVENT_LOG_TITLE,"VuotQuaAi10ViemDeNhanHatGiong"} },
		{"tbVngTransLog:Write", {"201201_event_tet/", 22, "VuotQuaAi10ViemDeNhanHatGiong", "20 Hạt Giống", 1}},
	},
}
tbConfig[7] = --一个细节
{
	nId = 7,
	szMessageType = "NpcOnDeath",
	szName = "worldboss",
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
		{"PlayerFunLib:GetItem",	{ITEM_SEED,50,EVENT_LOG_TITLE,"TieuDietBossHoangKimNhanHatGiong"} },
		{"tbVngTransLog:Write", {"201201_event_tet/", 22, "TieuDietBossHoangKimNhanHatGiong", "50 Hạt Giống", 1}},
	},
}
tbConfig[8] = --一个细节
{
	nId = 8,
	szMessageType = "FinishKillerBoss",
	szName = "killer",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {90},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_SEED,3,EVENT_LOG_TITLE,"TieuDietBossSatThuNhanHatGiong"} },
		{"tbVngTransLog:Write", {"201201_event_tet/", 22, "TieuDietBossSatThuNhanHatGiong", "3 Hạt Giống", 1}},
	},
}
tbConfig[9] = --一个细节
{
	nId = 9,
	szMessageType = "NpcOnDeath",
	szName = "killer monster",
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
		{"NpcFunLib:DropSingleItem",	{{szName="Mâm Bạc",tbProp={6,1,3103,1,0,0},nExpiredTime=20120201,},1,"5"} },
	},
}
tbConfig[10] = --一个细节
{
	nId = 10,
	szMessageType = "FinishSongJin",
	szName = "finish songjing and mark >= 1000 and mark < 3000",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {-2,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
		{"PlayerFunLib:CheckTask",	{"751",3000,"","<"} },
		{"PlayerFunLib:CheckTask",	{"751",1000,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ITEM_SEED,20,EVENT_LOG_TITLE,"TongKimDat1000DiemNhanHatGiong"} },
		{"tbVngTransLog:Write", {"201201_event_tet/", 22, "TongKimDat1000DiemNhanHatGiong", "20 Hạt Giống", 1}},
	},
}
tbConfig[11] = --一个细节
{
	nId = 11,
	szMessageType = "ClickNpc",
	szName = "click npc named plutus",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Đại Thần Tài"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"SetDialogTitle",	{"Trong tiết trời xuân ấm áp này, các đại hiệp có thể đến chỗ của ta đây lấy các loại trái cây để hợp thành <color=yellow> Mâm Bạc Ngũ Quả và Mâm Vàng Ngũ Quả <color>. Nhấn chuột sử dụng <color=yellow> Mâm Bạc Ngũ Quả và Mâm Vàng Ngũ Quả <color> sẽ có phần thưởng hậu hĩnh, nếu như may mắn có thể nhận được <color=yellow> Bao Lì Xì Năm Mới, nếu như đại hiệp đưa Bao Lì Xì Năm Mới (nhỏ) <color> và 10 vạn tặng cho lão nạp giao cho ta thì ta sẽ tặng cho ngươi phần thưởng phong phú. Trong suốt thời gian hoạt động ta sẽ luôn ở đây để cung hậu giá đáo cua các chư vị !"} },
		{"AddDialogOpt",	{"Hợp thành Mâm Bạc Ngũ Quả",12} },
		{"AddDialogOpt",	{"Hợp thành Mâm Vàng Ngũ Quả",15} },
		{"AddDialogOpt",	{"Giao nộp Bao Lì Xì Năm Mới (nhỏ)",18} },
		{"AddDialogOpt",	{"Đổi Bao Lì Xì Đỏ",22} },
		{"AddDialogOpt",	{"Miễn phí nhận kinh nghiệm",28} },
		{"AddDialogOpt",	{"Giao nộp mặt nạ hình rồng",30} },
	},
}
tbConfig[12] = --一个细节
{
	nId = 12,
	szMessageType = "CreateDialog",
	szName = "wuguobaiyinpan select",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Hợp thành Mâm Bạc Ngũ Quả có hai cách, cách thứ 1: 1 Nải Chuối + 1 Trái Cam + 1 Trái Bưởi + 1 Trái Hồng + 1 Trái Lê + 1 Mâm Bạc; Cách 2 là: 1 Trái Dừa + 1 Trái Đu Đủ +1 Trái Mảng Cỗu + 1 Trái Sung + 1 Trái Xoài + 1 Mâm Vàng. Đại hiệp muốn sử dụng cách nào. ",0},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Cách 1",13} },
		{"AddDialogOpt",	{"cách 2",14} },
	},
}
tbConfig[13] = --一个细节
{
	nId = 13,
	szMessageType = "CreateCompose",
	szName = "wuguobaiyinpan plan_1",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Mâm Bạc Ngũ Quả",1,1,1,0.02,0,50},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Nải Chuối",{tbProp={6,1,3098,1,0,0},},1} },
		{"AddOneMaterial",	{"Trái Cam",{tbProp={6,1,3095,1,0,0},},1} },
		{"AddOneMaterial",	{"Trái Bưởi",{tbProp={6,1,3097,1,0,0},},1} },
		{"AddOneMaterial",	{"Trái Hồng",{tbProp={6,1,3099,1,0,0},},1} },
		{"AddOneMaterial",	{"Trái Lê",{tbProp={6,1,3096,1,0,0},},1} },
		{"AddOneMaterial",	{"Mâm Bạc",{tbProp={6,1,3103,1,0,0},},1} },
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{szName="Mâm Bạc Ngũ Quả",tbProp={6,1,3105,1,0,0},nExpiredTime=20120201,},1,EVENT_LOG_TITLE,"GhepMamBacNguQua"} },
	},
}
tbConfig[14] = --一个细节
{
	nId = 14,
	szMessageType = "CreateCompose",
	szName = "wuguobaiyinpan plan_2",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Mâm Bạc Ngũ Quả",1,1,1,0.02,0,50},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Xoài",{tbProp={6,1,3093,1,0,0},},1} },
		{"AddOneMaterial",	{"Dừa",{tbProp={6,1,3100,1,0,0},},1} },
		{"AddOneMaterial",	{"Đu đủ",{tbProp={6,1,3101,1,0,0},},1} },
		{"AddOneMaterial",	{"Trái Mãng Cầu",{tbProp={6,1,3094,1,0,0},},1} },
		{"AddOneMaterial",	{"Trái Sung",{tbProp={6,1,3102,1,0,0},},1} },
		{"AddOneMaterial",	{"Mâm Bạc",{tbProp={6,1,3103,1,0,0},},1} },
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{szName="Mâm Bạc Ngũ Quả",tbProp={6,1,3105,1,0,0},nExpiredTime=20120201,},1,EVENT_LOG_TITLE,"GhepMamBacNguQua"} },
	},
}
tbConfig[15] = --一个细节
{
	nId = 15,
	szMessageType = "CreateDialog",
	szName = "wuguohuangjinpan select",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Hợp thành Mâm Vàng Ngũ Quả có hai cách, cách thứ 1: 1 Nải Chuối + 1 Trái Cam + 1 Trái Bưởi + 1 Trái Hồng + 1 Trái Lê + 1 Mâm Vàng; Cách thứ 2: 1 Trái Dừa + 1 Đu Đủ + 1 Mãng Cầu + 1 Trái Sung + 1 Trái Xoài + Mâm Vàng. Đại hiệp muốn sử dụng cách nào.",0},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Cách 1",16} },
		{"AddDialogOpt",	{"cách 2",17} },
	},
}
tbConfig[16] = --一个细节
{
	nId = 16,
	szMessageType = "CreateCompose",
	szName = "wuguohuangjinpan plan_1",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Mâm Vàng Ngũ Quả",1,1,1,0.02,0,50},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Nải Chuối",{tbProp={6,1,3098,1,0,0},},1} },
		{"AddOneMaterial",	{"Trái Cam",{tbProp={6,1,3095,1,0,0},},1} },
		{"AddOneMaterial",	{"Trái Bưởi",{tbProp={6,1,3097,1,0,0},},1} },
		{"AddOneMaterial",	{"Trái Hồng",{tbProp={6,1,3099,1,0,0},},1} },
		{"AddOneMaterial",	{"Trái Lê",{tbProp={6,1,3096,1,0,0},},1} },
		{"AddOneMaterial",	{"Mâm Vàng",{tbProp={6,1,3104,1,0,0},},1} },
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,3106,1,0,0},nExpiredTime=20120201,},1,EVENT_LOG_TITLE,"GhepMamVangNguQua"} },
	},
}
tbConfig[17] = --一个细节
{
	nId = 17,
	szMessageType = "CreateCompose",
	szName = "wuguohuangjinpan plan_2",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Mâm Vàng Ngũ Quả",1,1,1,0.02,0,50},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Xoài",{tbProp={6,1,3093,1,0,0},},1} },
		{"AddOneMaterial",	{"Dừa",{tbProp={6,1,3100,1,0,0},},1} },
		{"AddOneMaterial",	{"Đu đủ",{tbProp={6,1,3101,1,0,0},},1} },
		{"AddOneMaterial",	{"Trái Mãng Cầu",{tbProp={6,1,3094,1,0,0},},1} },
		{"AddOneMaterial",	{"Trái Sung",{tbProp={6,1,3102,1,0,0},},1} },
		{"AddOneMaterial",	{"Mâm Vàng",{tbProp={6,1,3104,1,0,0},},1} },
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,3106,1,0,0},nExpiredTime=20120201,},1,EVENT_LOG_TITLE,"GhepMamVangNguQua"} },
	},
}
tbConfig[18] = --一个细节
{
	nId = 18,
	szMessageType = "CreateCompose",
	szName = "handin redbag",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"",0,0,0,0},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Bao Lì Xì Năm Mới (nhỏ)",{tbProp={6,1,3108,1,0,0},},1} },
		{"AddOneMaterial",	{"Ngân lượng",{nJxb=1},100000} },
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"ThisActivity:CheckTaskDaily",	{TSK_REDBAG_DAILY,MAX_REDBAG_DAILY,"Hôm nay đại hiệp đã giao đủ rồi, đợi ngày mai hãy tiếp tục nhé!","<"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:AddExp",	{1000000,1,EVENT_LOG_TITLE,"NopBaoLiXiNamMoiTaiNPCDaiThanTai"} },
		{"tbVngTransLog:Write", {"201201_event_tet/", 22, "NopBaoLiXiNamMoiTaiNPCDaiThanTai", "1000000 Điểm kinh nghiệm", 1}},
		{"ThisActivity:AddTaskDaily",	{TSK_REDBAG_DAILY,1} },
	},
}
tbConfig[19] = --一个细节
{
	nId = 19,
	szMessageType = "ItemScript",
	szName = "use wuguodebaiyinpan",
	nStartDate = 201201010000,
	nEndDate  = 201202010000,
	tbMessageParam = {{tbProp={6,1,3105,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"PlayerFunLib:CheckInMap",	{"11,1,37,,176,162,78,80,174,121,153,101,99,100,20,53", "Chỉ có thể sử dụng tại các thành thị và các tân thủ thôn."} },
		{"ThisActivity:CheckTask",	{TSK_USED_WUGUOBAIYINPAN,MAX_USED_WUGUOBAIYINPAN,"Đại hiệp đã nhận quá nhiều phần thưởng rồi, hay là thử cái khác xem sao!","<"} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"default"} },
	},
	tbActition = 
	{
		{"ThisActivity:UseWuguobaiyinpan",	{nil} },
	},
}
tbConfig[20] = --一个细节
{
	nId = 20,
	szMessageType = "ItemScript",
	szName = "use wuguodehuangjinpan",
	nStartDate = 201201010000,
	nEndDate  = 201202010000,
	tbMessageParam = {{tbProp={6,1,3106,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"PlayerFunLib:CheckInMap",	{"11,1,37,,176,162,78,80,174,121,153,101,99,100,20,53", "Chỉ có thể sử dụng tại các thành thị và các tân thủ thôn."} },
		{"ThisActivity:CheckTask",	{TSK_USED_WUGUOHUANGJINPAN,MAX_USED_WUGUOHUANGJINPAN,"Đại hiệp đã nhận quá nhiều phần thưởng rồi, hay là thử cái khác xem sao!","<"} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"default"} },
	},
	tbActition = 
	{
		{"ThisActivity:UseWuguohuangjinpan",	{nil} },
	},
}
tbConfig[21] = --一个细节
{
	nId = 21,
	szMessageType = "ItemScript",
	szName = "use zhongzi",
	nStartDate = 201201010000,
	nEndDate  = 201202010000,
	tbMessageParam = {{tbProp={6,1,3107,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"PlayerFunLib:IsFightState",	{1, "Chỉ có thể sử dụng tại các khu vực chiến đấu."} },
		{"PlayerFunLib:CheckInMap",	{"11,1,37,,176,162,78,80,174,121,153,101,99,100,20,53", "Chỉ có thể sử dụng tại các thành thị và các tân thủ thôn."} },
		{"ThisActivity:CheckUseZhongzi",	{nil} },
	},
	tbActition = 
	{
		{"ThisActivity:UseZhongzi",	{nil} },
	},
}
tbConfig[22] = --Đổi bao lì xì đỏ
{
	nId = 22,
	szMessageType = "CreateDialog",
	szName = "bao li xi do select",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Đổi Bao Lì Xì Đỏ có thể dùng một trong các loại bảo thạch sau:",0},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTaskDaily",	{2918,2,"Hôm nay đại hiệp đã đổi đủ rồi, đợi ngày mai hãy tiếp tục nhé!","<"} },
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Dùng Tinh Hồng Bảo Thạch",23} },
		{"AddDialogOpt",	{"Dùng Lam Thủy Tinh",24} },
		{"AddDialogOpt",	{"Dùng Tử Thủy Tinh",25} },
		{"AddDialogOpt",	{"Dùng Lục Thủy Tinh",26} },
	},
}
tbConfig[23] = --dùng tinh hồng đổi bao lì xì đỏ
{
	nId = 23,
	szMessageType = "CreateCompose",
	szName = "baolixido_1",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Bao lì xì đỏ",1,1,1,0.02,0,2},
	tbCondition = 
	{		
		{"AddOneMaterial",	{"Tinh Hồng Bảo Thạch",{tbProp={4,353,1,1,0,0},},1} },
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"ThisActivity:CheckComposeRedEvelopLimit",	{nil} },
	},
	tbActition = 
	{		
		{"ThisActivity:ComposeRedEvelop",	{"DungTinhHongBaoThachDoiBaoLiXiDo"} },
	},
}
tbConfig[24] = --dùng Lam Thủy Tinh đổi bao lì xì đỏ
{
	nId = 24,
	szMessageType = "CreateCompose",
	szName = "baolixido_1",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Bao lì xì đỏ",1,1,1,0.02,0,2},
	tbCondition = 
	{		
		{"AddOneMaterial",	{"Lam Thủy Tinh",{tbProp={4,238,1,1,0,0},},1} },
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"ThisActivity:CheckComposeRedEvelopLimit",	{nil} },
	},
	tbActition = 
	{			
		{"ThisActivity:ComposeRedEvelop",	{"DungLamThuyTinhDoiBaoLiXiDo"} },
	},
}
tbConfig[25] = --dùng Tử Thủy Tinh đổi bao lì xì đỏ
{
	nId = 25,
	szMessageType = "CreateCompose",
	szName = "baolixido_2",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Bao lì xì đỏ",1,1,1,0.02,0,2},
	tbCondition = 
	{		
		{"AddOneMaterial",	{"Tử Thủy Tinh",{tbProp={4,239,1,1,0,0},},1} },
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"ThisActivity:CheckComposeRedEvelopLimit",	{nil} },
	},
	tbActition = 
	{
		{"ThisActivity:ComposeRedEvelop",	{"DungTuThuyTinhDoiBaoLiXiDo"} },		
	},
}
tbConfig[26] = --dùng Lục Thủy Tinh đổi bao lì xì đỏ
{
	nId = 26,
	szMessageType = "CreateCompose",
	szName = "baolixido_2",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Bao lì xì đỏ",1,1,1,0.02,0,2},
	tbCondition = 
	{		
		{"AddOneMaterial",	{"Lục Thủy Tinh",{tbProp={4,240,1,1,0,0},},1} },
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"ThisActivity:CheckComposeRedEvelopLimit",	{nil} },
	},
	tbActition = 
	{
		{"ThisActivity:ComposeRedEvelop",	{"DungLucThuyTinhDoiBaoLiXiDo"} },		
	},
}
tbConfig[27] = --Sử dụng bao lì xì đỏ
{
	nId = 27,
	szMessageType = "ItemScript",
	szName = "use red evelop",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,30169,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },			
	},
	tbActition = 
	{
		{"PlayerFunLib:AddExp",	{2500000,1,EVENT_LOG_TITLE,"SuDungBaoLiXiDo"} },
	},
}
tbConfig[28] =
{
	nId = 28,
	szMessageType = "CreateDialog",
	szName = "Đối thoại nhận phần thưởng free exp",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Vào lúc 0:00-16-1-2012 đến 24:00-17-1-2012, các đại hiệp cấp 150 và 150 trở lên (trùng sinh không giới hạn) có thể đến gặp ta để nhận món quà  là 100 triệu điểm kinh nghiệm không cộng dồn, mỗi nhân vật chỉ có thể nhận một lần duy nhất.",0},
	tbCondition = 
	{		
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Ta muốn nhận thưởng",29} },
	},
}
tbConfig[29] = 
{
	nId = 29,
	szMessageType = "nil",
	szName = "nhận phần thưởng free exp",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"ThisActivity:CheckTimeGetFreeExp",	{nil} },
		{"tbVNG_BitTask_Lib:CheckBitTaskValue", {{nTaskID = 2912,nStartBit = 21,nBitCount = 1,nMaxValue = 1}, 0, "Mỗi nhân vật chỉ được nhận thưởng 1 lần", "=="}},	
	},
	tbActition = 
	{
		{"tbVNG_BitTask_Lib:setBitTask", {{nTaskID = 2912,nStartBit = 21,nBitCount = 1,nMaxValue = 1}, 1}},
		{"PlayerFunLib:AddExp",	{100e6,0,EVENT_LOG_TITLE,"MienPhiNhanThuongDiemKinhNghiem"} },
		{"tbVngTransLog:Write", {"201201_event_tet/", 22, "MienPhiNhanThuongDiemKinhNghiem", "100000000 Điểm kinh nghiệm", 1}},
	},
}
tbConfig[30] = --nộp mặt nạ rồng
{
	nId = 30,
	szMessageType = "CreateCompose",
	szName = "give dragon mask",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Đổi điểm kinh nghiệm",1,1,1,0.02},
	tbCondition = 
	{		
		{"AddOneMaterial",	{"Mặt nạ - Long Châu",{tbProp={0,11,75,1,0,0},},1} },
		{"AddOneMaterial",	{"Mặt nạ - Đầu Rồng",{tbProp={0,11,76,1,0,0},},1} },
		{"AddOneMaterial",	{"Mặt nạ - Thân Rồng",{tbProp={0,11,77,1,0,0},},1} },
		{"AddOneMaterial",	{"Mặt nạ - Đuôi Rồng",{tbProp={0,11,78,1,0,0},},1} },
		{"PlayerFunLib:CheckTotalLevel",	{150,"default",">="} },
		{"ThisActivity:CheckComposeDragonMask",	{nil} },		
	},
	tbActition = 
	{
		{"ThisActivity:ComposeDragonMask",	{nil} },		
	},
}