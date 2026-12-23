Include("\\script\\activitysys\\config\\32\\variables.lua")
tbConfig = {}
tbConfig[1] = --一个细节
{
	nId = 1,
	szMessageType = "ClickNpc",
	szName = "Đối thoại Võ Lâm Minh Chủ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Võ Lâm Minh Chủ"},
	tbCondition = 
	{
		{"ThisActivity:IsOpen",	{nil} },
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Nhiệm vụ Võ Lâm Minh Chủ",2} },
	},
}
tbConfig[2] = --一个细节
{
	nId = 2,
	szMessageType = "CreateDialog",
	szName = "Nhiệm vụ hàng ngày",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"'Hiệp Chi Đại Giả, Vì Nước Vì Dân'. Lần này ta phụng mệnh sư phụ, đến đây để tìm các chư vị anh hùng hào kiệt. Sư phụ ta nói rằng chỉ cần chúng ta đồng tâm hiệp lực, ắt sẽ có 1 ngày sẽ đánh đuổi được Thát Tử. Noà ngươi có phải là người mà ta muốn tìm không?",0},
	tbCondition = 
	{
		{"ThisActivity:IsOpen",	{nil} },
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Ta đến nhận nhiệm vụ Võ Lâm Minh Chủ",3} },
		{"AddDialogOpt",	{"Ta đến nhận thưởng nhiệm vụ",4} },
	},
}
tbConfig[3] = --一个细节
{
	nId = 3,
	szMessageType = "CreateDialog",
	szName = "Ta đến nhận nhiệm vụ hàng ngày",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"những đại hiệp cấp 120 trở lên hoặc đã trùng sinh mỗi ngày có thể đến chỗ của ta đây nhận nhiệm vụ Võ Lâm Minh Chủ, mỗi loại nhiệm vụ mỗi ngày có thể hoàn thành 1 lần, sau khi hoàn thành nhiệm vụ ta sẽ cho ngươi phần thưởng xứng đáng!",0},
	tbCondition = 
	{
		{"ThisActivity:IsOpen",	{nil} },
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Nhận nhiệm vụ giết quái",5} },
		{"AddDialogOpt",	{"Nhận nhiệm vụ đối thoại",6} },
		{"AddDialogOpt",	{"Nhận nhiệm vụ thu thập",7} },
		{"AddDialogOpt",	{"Ta không cẩn thận lầm mất thư của ngươi rồi",11} },
	},
}
tbConfig[4] = --一个细节
{
	nId = 4,
	szMessageType = "CreateDialog",
	szName = "Ta đến nhận thưởng nhiệm vụ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"những đại hiệp cấp 120 trở lên hoặc đã trùng sinh mỗi nagyf có thể đến chỗ của ta đây nhận nhiệm vụ hàng ngày, mỗi loại nhiệm vụ mỗi ngày có thể hoàn thành 1 lần, sau khi hoàn thành nhiệm vụ ta sẽ cho ngươi phần thưởng xứng đáng!",0},
	tbCondition = 
	{
		{"ThisActivity:IsOpen",	{nil} },
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Nhận phần thưởng nhiệm vụ giết quái",8} },
		{"AddDialogOpt",	{"Nhận phần thưởng nhiệm vụ đối thoại",9} },
		{"AddDialogOpt",	{"Nhận phần thưởng nhiệm vụ thu thập",10} },
	},
}
tbConfig[5] = --一个细节
{
	nId = 5,
	szMessageType = "nil",
	szName = "Nhận nhiệm vụ giết quái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{120,"default",">="} },
	},
	tbActition = 
	{
		{"ThisActivity:AcceptKillTask",	{nil} },
	},
}
tbConfig[6] = --一个细节
{
	nId = 6,
	szMessageType = "nil",
	szName = "Nhận nhiệm vụ đối thoại",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{120,"default",">="} },
	},
	tbActition = 
	{
		{"ThisActivity:AcceptTalkTask",	{nil} },
	},
}
tbConfig[7] = --一个细节
{
	nId = 7,
	szMessageType = "nil",
	szName = "Nhận nhiệm vụ thu thập",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{120,"default",">="} },
	},
	tbActition = 
	{
		{"ThisActivity:AcceptGatherTask",	{nil} },
	},
}
tbConfig[8] = --一个细节
{
	nId = 8,
	szMessageType = "nil",
	szName = "Nhận phần thưởng nhiệm vụ giết quái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ThisActivity:CompletKillTask",	{nil} },
	},
}
tbConfig[9] = --一个细节
{
	nId = 9,
	szMessageType = "nil",
	szName = "Nhận phần thưởng nhiệm vụ đối thoại",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ThisActivity:CompletTalkTask",	{nil} },
	},
}
tbConfig[10] = --一个细节
{
	nId = 10,
	szMessageType = "nil",
	szName = "Nhận phần thưởng nhiệm vụ thu thập",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ThisActivity:CompletGatherTask",	{nil} },
	},
}
tbConfig[11] = --一个细节
{
	nId = 11,
	szMessageType = "nil",
	szName = "Ta không cẩn thận lầm mất thư của ngươi rồi",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTask",	{TSK_TALK_TASK_ID,0,"Vị <lua GetSex() == 1 and \"Tỷ Tỷ này\" or \"Ca Ca\"/> ta vẫn chưa cần ngươi giúp ta đưa thư.",">"} },
		{"PlayerFunLib:CheckTask",	{TSK_TALK_TASK_STATE,0,"Vị <lua GetSex() == 1 and \"Tỷ Tỷ này\" or \"Ca Ca\"/> ngươi đã giúp ta đưa thư đến nơi rồi, thật là cảm tạ.","=="} },
		{"PlayerFunLib:CheckItemInPlayer",	{{tbProp={6,1,2571,1,-1,0},},1,"Vị <lua GetSex() == 1 and \"Tỷ Tỷ này\" or \"Ca Ca\"/> trong người ngươi hoặc trong rương chứa đồ của ngươi đã có thư của ta rồi, ngươi tìm kỹ lại xem." } },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"default"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2571,1,0,0},},1,"Nhận lại thư của Long Nhi",""} },
		{"Talk",	{1,"","Được rồi , vậy để ta viết lại cho ngươi, cũng như là luyện chữ thôi mà."} },
	},
}
tbConfig[12] = --一个细节
{
	nId = 12,
	szMessageType = "ClickNpc",
	szName = "Đối thoại Tống Kim Tiểu Kỳ Nhi",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Tiểu Kỳ Nhi"},
	tbCondition = 
	{
		{"ThisActivity:IsOpen",	{nil} },
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Ta đến trao thư cho ngươi",15} },
	},
}
tbConfig[13] = --一个细节
{
	nId = 13,
	szMessageType = "ClickNpc",
	szName = "Đối thoại Phụng Phụng vượt ải",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Phụng Phụng"},
	tbCondition = 
	{
		{"ThisActivity:IsOpen",	{nil} },
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Ta đến trao thư cho ngươi",15} },
	},
}
tbConfig[14] = --一个细节
{
	nId = 14,
	szMessageType = "ClickNpc",
	szName = "Đối thoại Tiểu Chiêu Phong Lăng Độ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Tiểu Chiêu"},
	tbCondition = 
	{
		{"ThisActivity:IsOpen",	{nil} },
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Ta đến trao thư cho ngươi",15} },
	},
}
tbConfig[15] = --一个细节
{
	nId = 15,
	szMessageType = "nil",
	szName = "Ta đến trao thư cho ngươi",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ThisActivity:TalkToNpc",	{nil} },
	},
}
tbConfig[16] = --一个细节
{
	nId = 16,
	szMessageType = "ServerStart",
	szName = "Khởi động sever",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"ThisActivity:IsOpen",	{nil} },
	},
	tbActition = 
	{
		{"ThisActivity:Init",	{nil} },
	},
}
tbConfig[17] = --一个细节
{
	nId = 17,
	szMessageType = "ClickNpc",
	szName = "Đối thoại Tiêu Trấn Thiên Bảo Khố",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Tiêu Trấn"},
	tbCondition = 
	{
		{"ThisActivity:IsOpen",	{nil} },
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Ta đến trao thư cho ngươi",15} },
	},
}
