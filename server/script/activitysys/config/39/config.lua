Include("\\script\\activitysys\\config\\39\\variables.lua")
tbConfig = {}
tbConfig[1] = --一个细节
{
	nId = 1,
	szMessageType = "ClickNpc",
	szName = "click yuexialaoren",
	nStartDate = 201202090000,
	nEndDate  = 201203010000,
	tbMessageParam = {"Nguyệt Hạ lão nhân"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Tơ Hồng Thiên Lý Nhân Duyên",3} },
	},
}
tbConfig[2] = --一个细节
{
	nId = 2,
	szMessageType = "ClickNpc",
	szName = "click zhangdenggongnv",
	nStartDate = 201202090000,
	nEndDate  = 201203010000,
	tbMessageParam = {"Chưởng Đăng Cung Nữ"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Tơ Hồng Thiên Lý Nhân Duyên",4} },
		{"AddDialogOpt",	{"Phần thưởng sử dụng Tú Nguyệt Ngưng Lộ",13} },
	},
}
tbConfig[3] = --一个细节
{
	nId = 3,
	szMessageType = "CreateDialog",
	szName = "yuelao_yinyuan",
	nStartDate = 201202090000,
	nEndDate  = 201203010000,
	tbMessageParam = {"Bách Niên Tu Đắc Đồng Thuyền Độ, Thiên Niên Tu Lai Cộng Chẩm Miên, Ta sử dụng Dây Hồng này để ràng buộc nhân duyên trên thế gian này",0},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Giới thiệu hoạt độngLễ Tình Nhân",5} },
		{"AddDialogOpt",	{"Nhận Tơ Hồng",6} },
	},
}
tbConfig[4] = --一个细节
{
	nId = 4,
	szMessageType = "CreateDialog",
	szName = "gongnv_yinyuan",
	nStartDate = 201202090000,
	nEndDate  = 201203010000,
	tbMessageParam = {"Hạt Giống Hoa Hồng và Đậu Hồng một lần ngươi chỉ có thể nhận 1 trong hai loại",0},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Giới thiệu hoạt độngLễ Tình Nhân",5} },
		{"AddDialogOpt",	{"Nhận Hạt Giống Hoa Hồng",7} },
		{"AddDialogOpt",	{"Nhận Đậu Hồng",9} },
--By: NgaVN - Bỏ dòng chọn đổi Càn Khôn Tích Mịch Đơn tại NPC Chưởng Đang Cung Nữ
		--{"AddDialogOpt",	{"Giao nộp Di Hoa Hòa Mộng",12} },
	},
}
tbConfig[5] = --一个细节
{
	nId = 5,
	szMessageType = "CreateDialog",
	szName = "yinyuan introduction",
	nStartDate = 201202090000,
	nEndDate  = 201203010000,
	tbMessageParam = {"Trong thời gian hoạt động, các đại hiệp cấp 120 trở lên mỗi ngày đều có thể đến Nguyệt Hạ Lão Nhân nhận 1 Tơ Hồng, cũng có thể đến Chưởng Đăng Cung Nữ nhận Đậu Hồng hoặc Hạt Giống Hoa Hồng, nhận và trồng Đậu Hồng cần phải đáp ứng được điều kiện của hoạt động, nhận và trồng Hạt Giống Hoa Hồng cần phải đáp ứng được 1 trong 2 điều kiện bất kỳ dưới đây<enter> 1. Hai  người chơi khác nhau về giới tính cùng nhau tổ đội, số nhân duyên và số thành ngẫu trên Tơ Hồng của hai người cùng tổ đội<enter> 2. Phu thê hai người cùng nhau tổ đội <enter> khi cùng nhau trồng Hạt Giống Hoa Hồng, người khác giới tính của đại hiệp cùng đội ngũ cần phải nuôi dưỡng Hạt Giống Hoa Hồng của đối phương, Khi Hoa Hồng trưởng thành, ngươi có thể thu thập Dị Hương Hoa Hồng trên cây của mình. nuôi dưỡng Hồng Đậu không cần tổ đội, chỉ cần nuôi dưỡng hạt giống của mình là được, nuôi dưỡng Hạt Giống Hoa Hồng/Đậu Hồng cần phải kịp thời bắt sâu , nhổ cỏ, v.v kịp thời, như vậy mới nhận được càng nhiều phần thưởng. <enter> trong thời gian hoạt động trong Kỳ Trân Các có Di Hoa Hòa Mộng, đại hiệp có thể lấy Di Hoa Hòa Mộng giao cho Chưởng Đăng Cung Nữ, Chưởng Đăng Cung Nữ sẽ cho ngươi Càn Khôn Tích Lịch Đơn, đại hiệp có thể sử dụng Càn Khôn Tích Lịch Đơn đi ác Lang Cốc tiêu diệt ác Lang Tả Sứ, đánh bại ác Lang Tả Sứ sẽ nhận được nhiều phần thưởng",0},
	tbCondition = 
	{
	},
	tbActition = 
	{
	},
}
tbConfig[6] = --一个细节
{
	nId = 6,
	szMessageType = "nil",
	szName = "get redline from yuelao",
	nStartDate = 201202090000,
	nEndDate  = 201203010000,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{120,"default",">="} },
--By: NgaVN	
		--{"ThisActivity:CheckTaskDaily",	{TSK_GET_REDLINE,0,"Hôm nay ngươi đã nhận Dây Hồng rồi","=="} },
		{"ThisActivity:CheckRedline",	{nil} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"default"} },
	},
	tbActition = 
	{
		--{"ThisActivity:AddTaskDaily",	{TSK_GET_REDLINE,1} },
		{"ThisActivity:GiveRedline",	{nil} },
	},
}
tbConfig[7] = --一个细节
{
	nId = 7,
	szMessageType = "CreateDialog",
	szName = "get rose see from gongnv",
	nStartDate = 201202090000,
	nEndDate  = 201203010000,
	tbMessageParam = {format("Đậu Hồng và Hạt Giống Hoa Hồng mỗi ngày chỉ có thể lĩnh nhận 1 trong hai cái, nếu như trong ngày không nhận, thì sẽ dược cộng dồn sang ngày hôm sau để nhận, nhiều nhất chỉ có thể cộng dồn 3 cái. <enter> hiệp sĩ muốn nhận Hạt Giống Hoa Hồng, cần phải đáp ứng hai điều kiện bất kỳ dưới đây <enter> 1. 2 Người chơi khác giới tính cùng nhau tổ đội<enter> 2. Dây Tơ Hồng","Cửa hàng tinh lực"),0},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{120,"default",">="} },
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Ta muốn nhận Hạt Giống Hoa Hồng",8} },
	},
}
tbConfig[8] = --一个细节
{
	nId = 8,
	szMessageType = "nil",
	szName = "surely get rose see from gongnv",
	nStartDate = 201202090000,
	nEndDate  = 201203010000,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{120,"default",">="} },
		{"ThisActivity:CheckTeamConfig",	{nil} },
		{"ThisActivity:CheckSeedTime",	{TSK_SEEDTIME,TSK_SEEDTIME_EX} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"default"} },
	},
	tbActition = 
	{
		{"ThisActivity:SubSeedTime",	{TSK_SEEDTIME,TSK_SEEDTIME_EX} },
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,3109,1,0,0},nBindState = -2,nExpiredTime=20120301,},1,"EVENT_LOG_TITLE","get rose seed"} },
	},
}
tbConfig[9] = --一个细节
{
	nId = 9,
	szMessageType = "CreateDialog",
	szName = "get redbean from gongnv",
	nStartDate = 201202090000,
	nEndDate  = 201203010000,
	tbMessageParam = {format("Đậu Hồng và Hạt Giống Hoa Hồng mỗi ngày chỉ có thể lĩnh nhận 1 trong hai cái, nếu như trong ngày không nhận, thì sẽ dược cộng dồn sang ngày hôm sau để nhận, nhiều nhất chỉ có thể cộng dồn 3 cái. <enter>%s có Tú Nguyệt Ngưng Lộ, Tú Nguyệt Ngưng Lộ có thể tăng thêm 1 lần nhận 1 Hạt Giống Hoa Hồng hoặc 1 Đậu Hồng <enter> đại hiệp, ngươi chưa tìm được nhân duyên của mình sao, ngươi có thể nhận Đậu Hồng đem đi trồng, có diều là phần thưởng của Đậu Hồng không phong phú bằng Hoa Hồng đâu nhé, hay là đại hiệp ngươi nhanh nhanh đi tìm nhân duyên của mình đi, cùng với anh ta (cô ta) đi trồng cây thì thú vị hơn.","Cửa hàng tinh lực"),0},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{120,"default",">="} },
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Ta muốn nhận Đậu Hồng",10} },
	},
}
tbConfig[10] = --一个细节
{
	nId = 10,
	szMessageType = "nil",
	szName = "surely get redbean from gongnv",
	nStartDate = 201202090000,
	nEndDate  = 201203010000,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{120,"default",">="} },
		{"ThisActivity:CheckSeedTime",	{TSK_SEEDTIME,TSK_SEEDTIME_EX} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"default"} },
	},
	tbActition = 
	{
		{"ThisActivity:SubSeedTime",	{TSK_SEEDTIME,TSK_SEEDTIME_EX} },
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,3110,1,0,0},nBindState = -2,nExpiredTime=20120301,},1,EVENT_LOG_TITLE,"get redbean"} },
	},
}
tbConfig[11] = --一个细节
{
	nId = 11,
	szMessageType = "ItemScript",
	szName = "use xiuyueninglv",
	nStartDate = 201202090000,
	nEndDate  = 201203010000,
	tbMessageParam = {{tbProp={6,1,3115,1,0,0},}},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{120,"default",">="} },
		{"ThisActivity:CheckDateEx",	{nil} },
--By: NgaVN
		{"ThisActivity:CheckTaskDaily",	{TSK_GET_REDLINE,2,"Hôm nay ngươi đã sử dụng 2 lần Tú Nguyệt Ngưng Lộ, mai hãy sử dụng tiếp","<"} },		
	},
	tbActition = 
	{
		{"ThisActivity:AddTask",	{TSK_SEEDTIME_EX,1} },
		{"ThisActivity:AddTaskDaily",	{TSK_GET_REDLINE,1} },
		{"PlayerFunLib:SimpleMsg",	{"Msg2Player","Ngươi nhận được thêm một lần cơ hội nhận Hạt Giống Hoa Hồng hoặc Đậu Hồng"} },
	},
}
tbConfig[12] = --一个细节
{
	nId = 12,
	szMessageType = "CreateCompose",
	szName = "handin yihuahemeng",
	nStartDate = 201202090000,
	nEndDate  = 201203010000,
	tbMessageParam = {"Càn Khôn Phích Lịch Đơn",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Di Hoa Hòa Mộng",{tbProp={6,1,3112,1,0,0},},1} },
	},
	tbActition = 
	{
--By: NgaVN - Bỏ dòng chọn đổi Càn Khôn Tích Mịch Đơn tại NPC Chưởng Đang Cung Nữ
		--{"PlayerFunLib:GetItem",	{{tbProp={6,1,3116,1,0,0},nExpiredTime=20120301,},1,EVENT_LOG_TITLE,"handin yihuahemeng get pilidan"} },
	},
}
tbConfig[13] = --一个细节
{
	nId = 13,
	szMessageType = "nil",
	szName = "Phần thưởng sử dụng Tú Nguyệt Ngưng Lộ",
	nStartDate = 201202090000,
	nEndDate  = 201203010000,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{120,"default",">="} },
		{"ThisActivity:CheckTaskDaily",	{TSK_REDLINE_NUM,0,"Đại Hiệp đã nhận rồi, Hay mai nhận nữa","=="} },
		{"ThisActivity:CheckTaskDaily",	{TSK_GET_REDLINE,2,"Hôm nay chưa sử dụng 2 Tú Nguyệt Ngưng Lộ","=="} },
	},
	tbActition = 
	{
		{"ThisActivity:AddTaskDaily",	{TSK_REDLINE_NUM,1} },
		{"PlayerFunLib:AddExp",	{60000000,1,EVENT_LOG_TITLE,"PhanthuongsudungTuNguyetNgungLo"} },
	},
}