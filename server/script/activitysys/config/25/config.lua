Include("\\script\\activitysys\\config\\25\\variables.lua")
tbConfig = {}
tbConfig[1] = --一个细节
{
	nId = 1,
	szMessageType = "nil",
	szName = "nil",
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
tbConfig[2] = --一个细节
{
	nId = 2,
	szMessageType = "ClickNpc",
	szName = "Click vào Nguyên Đản",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Nguyên Đản"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Giới thiệu hoạt động đập trứng vui vẻ",3} },
		{"AddDialogOpt",	{"Dùng Chùy Vàng Nguyên Đản đập trứng",21} },
		{"AddDialogOpt",	{"Dùng Chùy Bạc Nguyên Đản đập trứng",22} },
		{"AddDialogOpt",	{"Dùng Chùy Đồng Nguyên Đản đập trứng",23} },
		{"AddDialogOpt",	{"Nhận phần thưởng sử dụng Chùy Bạc và Chùy Vàng Nguyên Đản đạt đến 200 lần",7} },
		{"SetDialogTitle",	{"<lua random(1,100) < 100 and [[ đau ]] or [[ đại hiệp xin đừng ]]/>"} },
	},
}
tbConfig[3] = --一个细节
{
	nId = 3,
	szMessageType = "CreateDialog",
	szName = "Giới thiệu hoạt động đập trứng vui vẻ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Từ 0h ngày 21 tháng 12 năm 2010 đến 24h ngày 10 tháng 1 năm 2011,đại hiệp ngươi có thể cầm Chùy Đồng Nguyên Đản, Chùy Bạc Nguyên Đản, Chùy Vàng Nguyên Đản đến chỗ của 'Nguyên Đản' để đập trứng, ngươi sẽ nhận được niềm vui bất ngờ, đại hiệp nếu ngươi muốn dùng Chùy Bạc Nguyên Đản, Chùy Đồng Nguyên Đản để đập trứng, ngoài việc ngươi cần có chùy tương ứng ra, còn cần phải thỏa mãn 2 điều kiện dưới đây<enter>1, cần phải tổ đội với 3 người, tổ đội 3 người cần phải đeo Mặt Nạ Dị Dung nhận ở Lễ Quan tại Biện Kinh, Tương Dương hoặc Lâm An<enter>2, tổ đội 3 người cần phải đeo Mặt Nạ Dị Dung có màu sắc giống nhau, hình dáng bên ngoài thì không giống nhau <enter> dùng Chùy Vàng Nguyên Đản thì không cần điều kiện gì cả, trong đó Chùy Đồng Nguyên Đản ngươi có thể nhận ở Lễ Quan, Chùy Bạc Nguyên Đản đại hiệp có thể tham gia các hệ thống trò chơi trong game thì nhận được, Chùy Vàng Nguyên Đản bạn có thể lấy nó ở Kỳ Trân Các."},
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
	szName = "Dùng Chùy Vàng Nguyên Đản đập trứng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{80,"default",">="} },
		{"ThisActivity:CheckTask",	{TaskVarIdx_UseSilverHammerTime,200,"Chùy Bạc và Chùy Vàng Nguyên Đản sử dụng trong hoạt động lần này nhiều nhất 200 lần","<"} },
		{"PlayerFunLib:CheckItemInBag",	{{tbProp={6,1,2608,1,0,0},},1,format("Không có <color=yellow>%s<color> không thể đập trứng","Chùy Vàng Nguyên Đản")} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"default"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ItemGoldAward,1,format("Phần thưởng sử dụng %s đập trứng","Chùy Vàng Nguyên Đản")} },
		{"ThisActivity:GetGoldExp",	{GoldExpAward,1,format("Phần thưởng sử dụng %s đập trứng","Chùy Vàng Nguyên Đản"),TaskVarIdx_GetGoldExpSum,GoldExpLimit} },
		{"PlayerFunLib:ConsumeEquiproomItem",	{{tbProp={6,1,2608,1,0,0},},1} },
		{"ThisActivity:AddTask",	{TaskVarIdx_UseSilverHammerTime,1} },
	},
}
tbConfig[5] = --一个细节
{
	nId = 5,
	szMessageType = "nil",
	szName = "Dùng Chùy Bạc Nguyên Đản đập trứng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{80,"default",">="} },
		{"ThisActivity:CheckTask",	{TaskVarIdx_UseSilverHammerTime,200,"Chùy Bạc và Chùy Vàng Nguyên Đản sử dụng trong hoạt động lần này nhiều nhất 200 lần","<"} },
		{"ThisActivity:CheckCondition",	{nil} },
		{"PlayerFunLib:CheckItemInBag",	{{tbProp={6,1,2607,1,0,0},},1,format("Không có <color=yellow>%s<color> không thể đập trứng","Chùy Bạc Nguyên Đản")} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"default"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ItemSilverAward,1,format("Phần thưởng sử dụng %s đập trứng","Chùy Bạc Nguyên Đản")} },
		{"PlayerFunLib:AddExp",	{SilverExpAward,1,format("Phần thưởng sử dụng %s đập trứng","Chùy Bạc Nguyên Đản")} },
		{"PlayerFunLib:ConsumeEquiproomItem",	{{tbProp={6,1,2607,1,0,0},},1} },
		{"ThisActivity:AddTask",	{TaskVarIdx_UseSilverHammerTime,1} },
	},
}
tbConfig[6] = --一个细节
{
	nId = 6,
	szMessageType = "nil",
	szName = "Dùng Chùy Đồng Nguyên Đản đập trứng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{80,"default",">="} },
		{"ThisActivity:CheckTaskDaily",	{TaskVarIdx_UseBronzeHammerTime,5,"Chùy Đồng Nguyên Đản mỗi ngày chỉ sử dụng nhiều nhất 5 lần","<"} },
		{"ThisActivity:CheckCondition",	{nil} },
		{"PlayerFunLib:CheckItemInBag",	{{tbProp={6,1,2606,1,0,0},},1,format("Không có <color=yellow>%s<color> không thể đập trứng","Chùy Đồng Nguyên Đản")} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"default"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{ItemBronzeAward,1,format("Phần thưởng sử dụng %s đập trứng","Chùy Đồng Nguyên Đản")} },
		{"PlayerFunLib:AddExp",	{BronzeExpAward,1,format("Phần thưởng sử dụng %s đập trứng","Chùy Đồng Nguyên Đản")} },
		{"PlayerFunLib:ConsumeEquiproomItem",	{{tbProp={6,1,2606,1,0,0},},1} },
		{"ThisActivity:AddTaskDaily",	{TaskVarIdx_UseBronzeHammerTime,1} },
	},
}
tbConfig[7] = --一个细节
{
	nId = 7,
	szMessageType = "nil",
	szName = "Nhận phần thưởng sử dụng Chùy Bạc và Chùy Vàng Nguyên Đản đạt đến 200 lần",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{80,"default",">="} },
		{"ThisActivity:CheckTask",	{TaskVarIdx_UseSilverHammerTime,200,"Đại hiệp ngươi chưa sử dụng đủ 200 lần Chùy Bạc và Chùy Vàng Nguyên Đản, Tiếp tục cố gắng nhé!",">="} },
		{"ThisActivity:CheckTask",	{TaskVarIdx_IsGet300Award,0,"Bạn đã  lĩnh thưởng rồi","=="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:AddExp",	{Get300Award,1,"Nhận phần thưởng sử dụng Chùy Bạc Nguyên Đản đạt đến 200 lần"} },
		{"ThisActivity:AddTask",	{TaskVarIdx_IsGet300Award,1} },
	},
}
tbConfig[8] = --一个细节
{
	nId = 8,
	szMessageType = "Chuanguan",
	szName = format("Phần thưởng vượt ải đạt đến %d ải",17),
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"17"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2607,1,0,0},nExpiredTime=20110121,},1,format("Phần thưởng vượt ải đạt đến %d ải",17)} },
	},
}
tbConfig[9] = --一个细节
{
	nId = 9,
	szMessageType = "FinishSongJin",
	szName = format("Phần thưởng điểm tích lũy Tống Kim cao cấp đạt đến %d",3000),
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {-2,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTask",	{"751",3000,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2607,1,0,0},nExpiredTime=20110121,},1,format("Phần thưởng điểm tích lũy Tống Kim cao cấp đạt đến %d",3000)} },
	},
}
tbConfig[10] = --一个细节
{
	nId = 10,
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
		{"AddDialogOpt",	{"Hoạt động Đập Trứng vui vẻ",25} },
	},
}
tbConfig[11] = --一个细节
{
	nId = 11,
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
		{"NpcFunLib:DropSingleItem",	{{tbProp={6,1,2607,1,0,0},nExpiredTime=20110121,},10,"100"} },
	},
}
tbConfig[12] = --一个细节
{
	nId = 12,
	szMessageType = "NpcOnDeath",
	szName = "Nhiệm vụ Sát thủ ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckKillerdBoss",	{90} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2607,1,0,0},nExpiredTime=20110121,},2,format("%s phần thưởng","Nhiệm vụ Sát thủ ")} },
	},
}
tbConfig[13] = --一个细节
{
	nId = 13,
	szMessageType = "CaiJiHuiHuangZhiGuo",
	szName = "Nhặt quả huy hoàng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckFreeBagCell",	{1,"default"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2607,1,0,0},nExpiredTime=20110121,},1,format("%s phần thưởng","Nhặt quả huy hoàng")} },
	},
}
tbConfig[14] = --一个细节
{
	nId = 14,
	szMessageType = "NpcOnDeath",
	szName = "Boss Thế Giới rơi ra",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckWorldBoss",	{nil} },
	},
	tbActition = 
	{
		{"NpcFunLib:DropSingleItem",	{{tbProp={6,1,2607,1,0,0},nExpiredTime=20110121,},15,"100"} },
	},
}
tbConfig[15] = --一个细节
{
	nId = 15,
	szMessageType = "nil",
	szName = "Nhận Chùy Bạc Nguyên Đản",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{80,"default",">="} },
		{"ThisActivity:CheckTaskDaily",	{TaskVarIdx_ShiLianTangYinChui,0,format("Hôm nay ngươi đã nhận ở chỗ của ta %s rồi","Chùy Bạc Nguyên Đản"),"=="} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"default"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2607,1,0,0},nExpiredTime=20110121,},2,"Nhận ở Thí Luyện Đường"} },
		{"ThisActivity:AddTaskDaily",	{TaskVarIdx_ShiLianTangYinChui,1} },
	},
}
tbConfig[16] = --一个细节
{
	nId = 16,
	szMessageType = "Chuanguan",
	szName = format("Phần thưởng vượt ải đạt đến %d ải",28),
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"28"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2607,1,0,0},nExpiredTime=20110121,},2,format("Phần thưởng vượt ải đạt đến %d ải",28)} },
	},
}
tbConfig[17] = --一个细节
{
	nId = 17,
	szMessageType = "ClickNpc",
	szName = "Bấm vào Lễ Quan",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Lễ Quan"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Hoạt động Đập Trứng vui vẻ",24} },
	},
}
tbConfig[18] = --一个细节
{
	nId = 18,
	szMessageType = "nil",
	szName = "Nhận Mặt Nạ Dị Dung",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{80,"default",">="} },
		{"ThisActivity:CheckTaskDaily",	{TaskVarIdx_GetYiRongMianJu,0,format("Hôm nay ngươi đã nhận ở chỗ của ta %s rồi","Mặt Nạ Dị Dung Nguyên Đản"),"=="} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"default"} },
	},
	tbActition = 
	{
		{"ThisActivity:AddTaskDaily",	{TaskVarIdx_GetYiRongMianJu,1} },
		{"PlayerFunLib:GetItem",	{ItemMianJuAward,1,"Nhận từ Lễ Quan"} },
	},
}
tbConfig[19] = --一个细节
{
	nId = 19,
	szMessageType = "nil",
	szName = "Nhận Chùy Đồng Nguyên Đản",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{80,"default",">="} },
		{"ThisActivity:CheckTaskDaily",	{TaskVarIdx_GetTongChui,0,format("Hôm nay ngươi đã nhận ở chỗ của ta %s rồi","Chùy Đồng Nguyên Đản"),"=="} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"default"} },
	},
	tbActition = 
	{
		{"ThisActivity:AddTaskDaily",	{TaskVarIdx_GetTongChui,1} },
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2606,1,0,0},nExpiredTime=20110121,},5,"Nhận từ Lễ Quan"} },
	},
}
tbConfig[20] = --一个细节
{
	nId = 20,
	szMessageType = "ServerStart",
	szName = "Khởi động sever",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ThisActivity:AddYuanDanDialogNpc",	{nil} },
	},
}
tbConfig[21] = --一个细节
{
	nId = 21,
	szMessageType = "CreateDialog",
	szName = "Phải chăng sử dụng Chùy Vàng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {format("Ngươi xác định muốn sử dụng <color=yellow>%s<color> không?","Chùy Vàng Nguyên Đản")},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Xác nhận",4} },
	},
}
tbConfig[22] = --一个细节
{
	nId = 22,
	szMessageType = "CreateDialog",
	szName = "Phải chăng sử dụng Chùy Bạc",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {format("Ngươi xác định muốn sử dụng <color=yellow>%s<color> không?","Chùy Bạc Nguyên Đản")},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Xác nhận",5} },
	},
}
tbConfig[23] = --一个细节
{
	nId = 23,
	szMessageType = "CreateDialog",
	szName = "Phải chăng sử dụng Chùy Đồng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {format("Ngươi xác định muốn sử dụng <color=yellow>%s<color> không?","Chùy Đồng Nguyên Đản")},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Xác nhận",6} },
	},
}
tbConfig[24] = --一个细节
{
	nId = 24,
	szMessageType = "CreateDialog",
	szName = "Đối thoại Lễ Quan",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Huan nghênh tham gia hoạt động Đập Trứng vui vẻ"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Nhận Mặt Nạ Dị Dung",18} },
		{"AddDialogOpt",	{"Nhận Chùy Đồng Nguyên Đản",19} },
	},
}
tbConfig[25] = --一个细节
{
	nId = 25,
	szMessageType = "CreateDialog",
	szName = "Đối thoại Trưởng Lão Thí Luyện Đường",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Hoan nghênh tham gia hoạt động Đập Trứng vui vẻ"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Nhận Chùy Bạc Nguyên Đản",15} },
	},
}
