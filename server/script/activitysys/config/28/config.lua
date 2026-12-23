Include("\\script\\activitysys\\config\\28\\variables.lua")
tbConfig = {}
tbConfig[1] = --一个细节
{
	nId = 1,
	szMessageType = "ClickNpc",
	szName = "Người choi click vào Lão Nông Cần Cù",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Lão Nông Cần Cù"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"SetDialogTitle",	{"<npc>Mùa xuân đã đến, ta muốn trồng thêm một ít hoa màu ở ngoài thôn chúng ta"} },
		{"AddDialogOpt",	{"Giới thiệu hoạt động Tiết Trồng Cây",2} },
		{"AddDialogOpt",	{"Nhận Thùng Gỗ",3} },
		{"AddDialogOpt",	{"Đưa Lão Nông một Thùng Nước",4} },
		{"AddDialogOpt",	{"Đưa Lão Nông Long Âm Thánh Thủy",5} },
	},
}
tbConfig[2] = --一个细节
{
	nId = 2,
	szMessageType = "CreateDialog",
	szName = "Giới thiệu hoạt động Tiết Trồng Cây",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Mùa xuân đã đến, ta muốn trồng thêm hoa màu, vào khoảng thời gian 0h/28/03/2011 đến 24h/04/04/2011, tiểu hiệp ngươi có thể đến chỗ của ta đây để lấy Thùng Gỗ sau đó đến bên Đầm Nước tại Chu Tiên Trấn (206,189), Long Tuyền Thôn (223,189) hoặc Thạch Cổ Trấn (217,184) để giúp ta lấy nước, mỗi ngày mỗi người chỉ có thể lấy nước nhiều nhất 5 lần, tiểu hiệp ngươi hy lấy nước đầy thùng cho ta, ta sẽ cho ngươi phần thưởng thật hậu hĩnh; nếu như nhà ngươi có thể đem Long Âm Thánh Thủy lại đây cho ta, ta sẽ tặng ngươi phần thưởng phong phú, khi ta nhận được Long Âm Thánh Thủy đạt đến số lượng 500 lần, thì ở ngoài thôn của chúng ta sẽ xuất hiện 1 Mộc Khách rất dũng mãnh, nếu trong vòng 15 phút nhà ngươi có thể đánh bại hắn, thì sẽ nhận được phần thưởng đáng giá, nếu trong vòng 15 phút ngươi không đánh bại được hắn thì Mộc Khách sẽ rời khỏi đó, Long Âm Thánh Thủy ngươi có thể đi tìm ở trong Kỳ Trân Các.",0},
	tbCondition = 
	{
	},
	tbActition = 
	{
	},
}
tbConfig[3] = --一个细节
{
	nId = 3,
	szMessageType = "nil",
	szName = "Nhận Thùng Gỗ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"ThisActivity:CheckActivityTime",	{nil} },
		{"PlayerFunLib:CheckTotalLevel",	{nActivityPlayerLevelLimit,"Đẳng cấp của ngươi không đủ, không thể nhận Thùng Gỗ",">="} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"Hành trang không đủ"} },
		{"ThisActivity:CheckMuTong",	{nil} },
		{"ThisActivity:CheckTaskDaily",	{nTskIdx_DaylyGiveWater,nMaxDaylyGiveWaterCount,"Hôm nay ngươi đã vất vả lắm rồi, ngày mai lại đến nhé","<"} },
	},
	tbActition = 
	{
		{"ThisActivity:OnGetMuTong",	{nil} },
	},
}
tbConfig[4] = --一个细节
{
	nId = 4,
	szMessageType = "nil",
	szName = "Đưa Lão Nông một Thùng Nước",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"ThisActivity:CheckActivityTime",	{nil} },
		{"PlayerFunLib:CheckTotalLevel",	{nActivityPlayerLevelLimit,"Đẳng cấp của ngươi không đủ, không thể tham gia hoạt động",">="} },
		{"PlayerFunLib:CheckItemInBag",	{{tbProp={6,1,2737,1,0,0},},1,"Nhanh chân đi lấy đầy nước cho ta"} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"Hành trang không đủ"} },
		{"ThisActivity:CheckTaskDaily",	{nTskIdx_DaylyGiveWater,nMaxDaylyGiveWaterCount,"Hôm nay ngươi đã vất vả lắm rồi, hay là nghỉ ngơi đi rồi ngày mai lại đến nhé","<"} },
	},
	tbActition = 
	{
		{"ThisActivity:OnGiveMuTong",	{nil} },
	},
}
tbConfig[5] = --一个细节
{
	nId = 5,
	szMessageType = "CreateCompose",
	szName = "Đưa Lão Nông Long Âm Thánh Thủy",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"",1,1,1,0},
	tbCondition = 
	{
		{"ThisActivity:CheckActivityTime",	{nil} },
		{"PlayerFunLib:CheckTotalLevel",	{nActivityPlayerLevelLimit,"Đẳng cấp của ngươi không đủ, không thể tham gia hoạt động",">="} },
		{"PlayerFunLib:CheckItemInBag",	{{tbProp={6,1,2738,1,0,0},},1,"Ta không có Long Âm Thánh Thủy"} },
		{"AddOneMaterial",	{"Long Âm Thánh Thủy",{tbProp={6,1,2738,1,0,0},},1} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"Hành trang không đủ"} },
	},
	tbActition = 
	{
		{"ThisActivity:OnGiveLongYinShengShui",	{nil} },
	},
}
tbConfig[6] = --一个细节
{
	nId = 6,
	szMessageType = "ServerStart",
	szName = "Sever mở sẽ đăng tải NPC",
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
