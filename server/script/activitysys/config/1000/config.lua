Include("\\script\\activitysys\\config\\1000\\variables.lua")
tbConfig = {}
tbConfig[1] = --Tống kim 1000 điểm
{
	nId = 1,
	szMessageType = "FinishSongJin",
	szName = "Tống kim cao cấp 1000 điểm",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {-2,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{1000,">="} },
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{3000,"<"} },
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30112,1,0,0},nExpiredTime=nItemExpiredTime,},20,"Event_MungPBM\tTongKim1000"} },
	},
}
tbConfig[2] = --Tống kim 3000 điểm
{
	nId = 2,
	szMessageType = "FinishSongJin",
	szName = "Tống kim cao cấp 3000 điểm",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {-2,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{3000,">="} },
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30112,1,0,0},nExpiredTime=nItemExpiredTime,},30,"Event_MungPBM\tTongKim3000"} },
	},
}
tbConfig[3] =
{
	nId = 3,
	szMessageType = "Chuanguan",
	szName = "Vượt qua ải 17 giai đoạn 1",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"17"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30112,1,0,0},nExpiredTime=nItemExpiredTime,},10,"Event_MungPBM\tVuotAi17"} },
	},
}
tbConfig[4] =
{
	nId = 4,
	szMessageType = "Chuanguan",
	szName = "Vượt qua ải 28 giai đoạn 1",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"28"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30112,1,0,0},nExpiredTime=nItemExpiredTime,},10,"Event_MungPBM\tVuotAi28"} },
	},
}
tbConfig[5] = --Thủy tặc đầu lĩnh
{
	nId = 5,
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
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30112,1,0,0},nExpiredTime=nItemExpiredTime,},10,"Event_MungPBM\tTieuDietThuyTacDauLinh"} },
	},
}
tbConfig[6] = --thuỷ tặc đại đầu lĩnh
{
	nId = 6,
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
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30112,1,0,0},nExpiredTime=nItemExpiredTime,},20,"Event_MungPBM\tTieuDietThuyTacDaiDauLinh"} },
	},
}
tbConfig[7] = --Viêm đế
{
	nId = 7,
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
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30112,1,0,0},nExpiredTime=nItemExpiredTime,},30,"Event_MungPBM\tVuotAiViemDe10"} },
	},
}
tbConfig[8] = --Boss thế giới
{
	nId = 8,
	szMessageType = "NpcOnDeath",
	szName = "Tiêu diệt boss thế giới",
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
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30112,1,0,0},nExpiredTime=nItemExpiredTime,},50,"Event_MungPBM\tTieuDietBossTheGioi"} },
	},
}
tbConfig[9] = --boss sát thủ
{
	nId = 9,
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
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30112,1,0,0},nExpiredTime=nItemExpiredTime,},2,"Event_MungPBM\tTieuDietBossSátThủ"} },
	},
}
--Giai đoạn 2
tbConfig[10] = --Tống kim 1000 điểm
{
	nId = 10,
	szMessageType = "FinishSongJin",
	szName = "Tống kim cao cấp 1000 điểm",
	nStartDate = nPhase2StartDate,
	nEndDate  = nPhase2EndDate,
	tbMessageParam = {-2,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{1000,">="} },
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{3000,"<"} },
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30113,1,0,0},nExpiredTime=nItemExpiredTime,},5,"Event_MungPBM\tTongKim1000"} },
	},
}
tbConfig[11] = --Tống kim 3000 điểm
{
	nId = 11,
	szMessageType = "FinishSongJin",
	szName = "Tống kim cao cấp 3000 điểm",
	nStartDate = nPhase2StartDate,
	nEndDate  = nPhase2EndDate,
	tbMessageParam = {-2,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{3000,">="} },
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30113,1,0,0},nExpiredTime=nItemExpiredTime,},10,"Event_MungPBM\tTongKim3000"} },
	},
}
tbConfig[12] =
{
	nId = 12,
	szMessageType = "Chuanguan",
	szName = "Vượt qua ải 17 giai đoạn 2",
	nStartDate = nPhase2StartDate,
	nEndDate  = nPhase2EndDate,
	tbMessageParam = {"17"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30113,1,0,0},nExpiredTime=nItemExpiredTime,},5,"Event_MungPBM\tVuotAi17"} },
	},
}
tbConfig[13] =
{
	nId = 13,
	szMessageType = "Chuanguan",
	szName = "Vượt qua ải 28 giai đoạn 2",
	nStartDate = nPhase2StartDate,
	nEndDate  = nPhase2EndDate,
	tbMessageParam = {"28"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30113,1,0,0},nExpiredTime=nItemExpiredTime,},5,"Event_MungPBM\tVuotAi28"} },
	},
}
tbConfig[14] = --Thủy tặc đầu lĩnh
{
	nId = 14,
	szMessageType = "NpcOnDeath",
	szName = "Giết chết 1 thủy tặc đầu lĩnh",
	nStartDate = nPhase2StartDate,
	nEndDate  = nPhase2EndDate,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckBoatBoss",	{nil} },
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30113,1,0,0},nExpiredTime=nItemExpiredTime,},3,"Event_MungPBM\tTieuDietThuyTacDauLinh"} },
	},
}
tbConfig[15] = --thuỷ tặc đại đầu lĩnh
{
	nId = 15,
	szMessageType = "NpcOnDeath",
	szName = "Tiêu diệt thuỷ tặc đại đầu lĩnh",
	nStartDate = nPhase2StartDate,
	nEndDate  = nPhase2EndDate,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
		{"NpcFunLib:CheckId",	{"1692"} },
		{"NpcFunLib:CheckInMap",	{"337,338,339"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30113,1,0,0},nExpiredTime=nItemExpiredTime,},10,"Event_MungPBM\tTieuDietThuyTacDaiDauLinh"} },
	},
}
tbConfig[16] = --Viêm đế
{
	nId = 16,
	szMessageType = "YDBZguoguan",
	szName = "Vượt qua ải Viêm Đế thứ 10",
	nStartDate = nPhase2StartDate,
	nEndDate  = nPhase2EndDate,
	tbMessageParam = {10},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30113,1,0,0},nExpiredTime=nItemExpiredTime,},10,"Event_MungPBM\tVuotAiViemDe10"} },
	},
}
--add dòng đối thoại npc
tbConfig[17] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 17,
	szMessageType = "ClickNpc",
	szName = "Bấm vào Chưởng Đăng Cung Nữ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Chưởng Đăng Cung Nữ"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Hoạt động chào mừng phiên bản mới",18} },		
	},
}
tbConfig[18] =
{
	nId = 18,
	szMessageType = "CreateDialog",
	szName = "Đối thoại với Chưởng Đăng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Xem ra giang hồ lại có một phen dậy sóng"},

	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Hợp thành nguyên liệu", 23} },
		{"AddDialogOpt",	{"Tặng hoa cho Chưởng Đăng Cung Nữ", 26} },
		{"AddDialogOpt",	{"Nhận phần thưởng tham gia tính năng tuần", 19} },
	},
}
tbConfig[19] =
{
	nId = 19,
	szMessageType = "CreateDialog",
	szName = "Đối thoại với Chưởng Đăng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Trong tuần, hãy thường xuyên tham gia các tính năng Tống Kim, Vượt ải, Viêm Đế rồi đến gặp ta để nhận phần thưởng"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Xem số lần tham gia tính năng tuần này",29} },
		{"AddDialogOpt",	{"Nhận phần thưởng tham gia 15 trận Tống Kim",20} },
		{"AddDialogOpt",	{"Nhận phần thưởng tham gia 15 lần Vượt ải",21} },
		{"AddDialogOpt",	{"Nhận phần thưởng tham gia 10 lần Viêm Đế",22} },
	},
}
--Phần thưởng tính năng hàng tuần
tbConfig[20] = --Tống Kim tuần
{
	nId = 20,
	szMessageType = "nil",
	szName = "Nhận thưởng hoàn thành 15 lần Tống Kim 2000 điểm",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"Đẳng cấp của ngươi không đủ, lần sau hãy đến nhé!",">="} },
		{"ThisActivity:VngCheckWeeklyTaskCount", {nTSK_TONGKIM_WEEKLY_MATCH_COUNT, 15, ">=", "Ngươi vẫn chưa tham gia đủ 15 trận Tống Kim, cần phải cố gắng hơn"}},
		{"ThisActivity:VngCheckWeeklyTaskCount", {nTSK_TONGKIM_WEEKLY_AWARD, 0, "<=", "Tuần này ngươi đã nhận thưởng rồi, hãy chăm chỉ tham gia các tính năng, tuần sau rồi hãy quay lại nhận thưởng."}},
	},
	tbActition = 
	{
		{"ThisActivity:VngAddWeeklyTaskCount", {nTSK_TONGKIM_WEEKLY_AWARD, 1},},
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30115,1,0,0},nExpiredTime=nItemExpiredTime, nBindState = -2},10,"Event_MungPBM\tPhanThuongTongKimTrongTuan"} },
	},
}
tbConfig[21] = --Vượt ải tuần
{
	nId = 21,
	szMessageType = "nil",
	szName = "Nhận thưởng hoàn thành 15 lần vượt ải",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"Đẳng cấp của ngươi không đủ, lần sau hãy đến nhé!",">="} },
		{"ThisActivity:VngCheckWeeklyTaskCount", {nTSK_VUOTAI_WEEKLY_MATCH_COUNT, 15, ">=", "Ngươi vẫn chưa hoàn thành 15 lần vượt ải, đừng nghĩ tới chuyện nhận thưởng"}},
		{"ThisActivity:VngCheckWeeklyTaskCount", {nTSK_VUOTAI_WEEKLY_AWARD, 0, "<=", "Ngươi đã nhận phần thưởng của tuần này rồi, tuần sau rồi hãy quay lại"}},
	},
	tbActition = 
	{
		{"ThisActivity:VngAddWeeklyTaskCount", {nTSK_VUOTAI_WEEKLY_AWARD, 1},},
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30115,1,0,0},nExpiredTime=nItemExpiredTime, nBindState = -2},10,"Event_MungPBM\tPhanThuongVuotAiTrongTuan"} },
	},
}
tbConfig[22] = --Viêm Đế
{
	nId = 22,
	szMessageType = "nil",
	szName = "Nhận thưởng hoàn thành 10 lần vượt ải Viêm Đế",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"Đẳng cấp của ngươi không đủ, lần sau hãy đến nhé!",">="} },
		{"ThisActivity:VngCheckWeeklyTaskCount", {nTSK_VIEMDE_WEEKLY_MATCH_COUNT, 10, ">=", "Ngươi không đủ điều kiện nhận thưởng, cần phải cố gắng hơn nữa"}},
		{"ThisActivity:VngCheckWeeklyTaskCount", {nTSK_VIEMDE_WEEKLY_AWARD, 0, "<=", "Mỗi tuần chỉ nhận được phần thưởng này 1 lần, hãy cố gắng để nhận phần thưởng của tuần tới nhé!"}},
	},
	tbActition = 
	{
		{"ThisActivity:VngAddWeeklyTaskCount", {nTSK_VIEMDE_WEEKLY_AWARD, 1},},
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30115,1,0,0},nExpiredTime=nItemExpiredTime, nBindState = -2},10,"Event_MungPBM\tPhanThuongViemDeTrongTuan"} },
	},
}
--Ghép nguyên liệu
tbConfig[23] =
{
	nId = 23,
	szMessageType = "CreateDialog",
	szName = "Đối thoại với Chưởng Đăng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Hợp thành nguyên liệu"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Hợp thành Bình Hồ Lô",24} },
		{"AddDialogOpt",	{"Hợp thành Thiết Tâm Tửu",25} },
	},
}
tbConfig[24] = --đổi bình hồ lô
{
	nId = 24,
	szMessageType = "CreateCompose",
	szName = "Đổi bình hồ lô",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Bình hồ lô",1,1,1,0.02},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"Đẳng cấp của ngươi không đủ, lần sau hãy đến nhé!",">="} },
		{"AddOneMaterial",	{"Hoa cúc vàng",{tbProp={6,1,30112,-1,-1,-1},nExpiredTime=nItemExpiredTime,},1} },
		{"AddOneMaterial",	{"Hoa cúc tím",{tbProp={6,1,30114,-1,-1,-1},nExpiredTime=nItemExpiredTime,},1} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30115,1,0,0},nExpiredTime=nItemExpiredTime,},1,"Event_MungPBM\tHopThanhBinhHoLo"} },
	},
}
tbConfig[25] = --đổi thiết tâm tửu
{
	nId = 25,
	szMessageType = "CreateCompose",
	szName = "Đổi thiết tâm tửu",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Thiết tâm tửu",1,1,1,0.02},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"Đẳng cấp của ngươi không đủ, lần sau hãy đến nhé!",">="} },
		{"AddOneMaterial",	{"Hoa cúc vàng",{tbProp={6,1,30112,-1,-1,-1},nExpiredTime=nItemExpiredTime,},1} },
		{"AddOneMaterial",	{"Hoa cúc trắng",{tbProp={6,1,30113,-1,-1,-1},nExpiredTime=nItemExpiredTime,},1} },
		{"AddOneMaterial",	{"Hoa cúc tím",{tbProp={6,1,30114,-1,-1,-1},nExpiredTime=nItemExpiredTime,},1} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,30116,1,0,0},nExpiredTime=nItemExpiredTime,},1,"Event_MungPBM\tHopThanhThietTamTuu"} },
	},
}
tbConfig[26] = --tặng hoa cúc vàng
{
	nId = 26,
	szMessageType = "CreateCompose",
	szName = "Nộp hoa cúc vàng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Tặng Hoa cúc vàng",1,1,1,0},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"Đẳng cấp của ngươi không đủ, lần sau hãy đến nhé!",">="} },
		{"ThisActivity:VngGiveDaisyLimit", {nil}},
		{"AddOneMaterial",	{"Hoa cúc vàng",{tbProp={6,1,30112,-1,-1,-1},nExpiredTime=nItemExpiredTime,},1} },		
	},
	tbActition = 
	{
		{"ThisActivity:VngGiveDaisy", {nil}},
	},
}
tbConfig[27] = --sử dụng bình hồ lô
{
	nId = 27,
	szMessageType = "ItemScript",
	szName = "Sử dụng bình hồ lô",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,30115,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"Đẳng cấp của ngươi không đủ, không thể sử dụng vật phẩm",">="} },		
		{"PlayerFunLib:CheckFreeBagCell",	{1,"default"} },
		{"ThisActivity:VngGourdUseLimit", {nil}},
	},
	tbActition = 
	{
		{"ThisActivity:VngUseGourd", {nil}},
	},
}
tbConfig[28] = --sử dụng thiết tâm tửu
{
	nId = 28,
	szMessageType = "ItemScript",
	szName = "Sử dụng thiết tâm tửu",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,30116,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"Đẳng cấp của ngươi không đủ, không thể sử dụng vật phẩm",">="} },		
		{"PlayerFunLib:CheckFreeBagCell",	{1,"default"} },
		{"PlayerFunLib:CheckTaskDaily",	{nTSK_GOURD_USE_DAYLIMIT,10,"Hôm nay đã sử dụng 10 Thiết Tâm Tửu, mai hãy sử dụng tiếp.","<"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:AddTaskDaily",	{nTSK_GOURD_USE_DAYLIMIT,1} },
		{"ThisActivity:VngUseSteelHeartWine", {nil}},
	},
}
tbConfig[29] = --xem số lần tham gia tính năng
{
	nId = 29,
	szMessageType = "nil",
	szName = "kiểm tra số lần tham gia tính năng tuần",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"Đẳng cấp của ngươi không đủ, lần sau hãy đến nhé!",">="} },		
	},
	tbActition = 
	{
		{"ThisActivity:VngCheckWeeklyFeatureMatchCount", {nTSK_TONGKIM_WEEKLY_MATCH_COUNT, nTSK_VUOTAI_WEEKLY_MATCH_COUNT, nTSK_VIEMDE_WEEKLY_MATCH_COUNT},},		
	},
}