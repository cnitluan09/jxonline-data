Include("\\script\\activitysys\\g_activity.lua")
local tbConfig = {}
tbConfig[1] = --一个细节
{
	nId = 1,
	szMessageType = "DailogOption",
	szName = "Ta muốn dùng nhánh cây đổi lấy kinh nghiệm",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Tuyết mai","",""},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"PlayerFunLib:ShowSubDailog",	{"shitouer1","Các hạ muốn dùng cách nào để đổi?"} },
	},
}
tbConfig[2] = --一个细节
{
	nId = 2,
	szMessageType = "ComposeDailogOption",
	szName = format("Sử dụng %s đổi thành %u kinh nghiệm", "Nhánh cây tiểu", 4000000),
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"shitouer1","Đổi kinh nghiệm",0,0,0,"",0},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Nhánh cây tiểu","return {tbProp={6,1,2141,1,0,0},}",1} },
		{"PlayerFunLib:CheckTask",	{2647,300,"Sử dụng nhánh cây tiểu, nhánh cây trung, nhánh cây đại nhiều nhất chỉ được 300.000.000 kinh nghiệm","<"} },
	},
	tbActition = 
	{
		{"G_ACTIVITY:ExecActivityDetail",	{18} },
	},
}
tbConfig[3] = --一个细节
{
	nId = 3,
	szMessageType = "ComposeDailogOption",
	szName = format("Sử dụng %s đổi thành %u kinh nghiệm", "Nhánh cây trung", 6000000),
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"shitouer1","Đổi kinh nghiệm",0,0,0,"",0},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Nhánh cây trung","return {tbProp={6,1,2142,1,0,0},}",1} },
		{"PlayerFunLib:CheckTask",	{2647,300,"Sử dụng nhánh cây tiểu, nhánh cây trung, nhánh cây đại nhiều nhất chỉ được 300.000.000 kinh nghiệm","<"} },
	},
	tbActition = 
	{
		{"G_ACTIVITY:ExecActivityDetail",	{19} },
	},
}
tbConfig[4] = --一个细节
{
	nId = 4,
	szMessageType = "ComposeDailogOption",
	szName = format("Sử dụng %s đổi thành %u kinh nghiệm", "Nhánh cây đại", 10000000),
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"shitouer1","Đổi kinh nghiệm",0,0,0,"",0},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Nhánh cây đại","return {tbProp={6,1,2143,1,0,0},}",1} },
		{"PlayerFunLib:CheckTask",	{2647,300,"Sử dụng nhánh cây tiểu, nhánh cây trung, nhánh cây đại nhiều nhất chỉ được 300.000.000 kinh nghiệm","<"} },
	},
	tbActition = 
	{
		{"G_ACTIVITY:ExecActivityDetail",	{20} },
	},
}
tbConfig[5] = --一个细节
{
	nId = 5,
	szMessageType = "DailogOption",
	szName = format("Nhận được %s", "điểm trang trí"),
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Tuyết mai","",""},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"PlayerFunLib:ShowSubDailog",	{"shitouer2","Các hạ muốn dùng cách nào để đổi?"} },
	},
}
tbConfig[6] = --一个细节
{
	nId = 6,
	szMessageType = "ComposeDailogOption",
	szName = format("Sử dụng %s đổi %d %s", "Nhánh cây tiểu", 1, "điểm trang trí"),
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"shitouer2","Đổi điểm trang trí",0,0,0,"",0},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Nhánh cây tiểu","return {tbProp={6,1,2141,1,0,0},}",1} },
		{"PlayerFunLib:IsHaveTong",	{"Các hạ vẫn chưa có bang hội"} },
		{"tbZhongQiu200909:IsTimeAct",	{nil} },
	},
	tbActition = 
	{
		{"tbZhongQiu200909:AddExploit",	{1} },
		{"G_ACTIVITY:ExecActivityDetail",	{18} },
	},
}
tbConfig[7] = --一个细节
{
	nId = 7,
	szMessageType = "ComposeDailogOption",
	szName = format("Sử dụng %s đổi %d %s", "Nhánh cây trung", 2, "điểm trang trí"),
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"shitouer2","Đổi điểm trang trí",0,0,0,"",0},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Nhánh cây trung","return {tbProp={6,1,2142,1,0,0},}",1} },
		{"PlayerFunLib:IsHaveTong",	{"Các hạ vẫn chưa có bang hội"} },
		{"tbZhongQiu200909:IsTimeAct",	{nil} },
	},
	tbActition = 
	{
		{"tbZhongQiu200909:AddExploit",	{2} },
		{"G_ACTIVITY:ExecActivityDetail",	{19} },
	},
}
tbConfig[8] = --一个细节
{
	nId = 8,
	szMessageType = "ComposeDailogOption",
	szName = format("Sử dụng %s đổi %d %s", "Nhánh cây đại", 3, "điểm trang trí"),
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"shitouer2","Đổi điểm trang trí",0,0,0,"",0},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Nhánh cây đại","return {tbProp={6,1,2143,1,0,0},}",1} },
		{"PlayerFunLib:IsHaveTong",	{"Các hạ vẫn chưa có bang hội"} },
		{"tbZhongQiu200909:IsTimeAct",	{nil} },
	},
	tbActition = 
	{
		{"tbZhongQiu200909:AddExploit",	{3} },
		{"G_ACTIVITY:ExecActivityDetail",	{20} },
	},
}
tbConfig[9] = --一个细节
{
	nId = 9,
	szMessageType = "DailogOption",
	szName = "Xem điểm trang trí bang hội",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Tuyết mai","",""},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"PlayerFunLib:ShowSubDailog",	{"shitouer3","Đại hiệp muốn xem cái gì?"} },
	},
}
tbConfig[10] = --一个细节
{
	nId = 10,
	szMessageType = "DailogOption",
	szName = "Xem tình hình điểm trang trí của bổn bang",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"shitouer3","",""},
	tbCondition = 
	{
		{"PlayerFunLib:IsHaveTong",	{"Các hạ vẫn chưa có bang hội"} },
	},
	tbActition = 
	{
		{"tbZhongQiu200909:TongInfo",	{nil} },
	},
}
tbConfig[11] = --一个细节
{
	nId = 11,
	szMessageType = "DailogOption",
	szName = "Xem tình hình bảng xếp hạng điểm trang trí bang hội",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"shitouer3","",""},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"PlayerFunLib:ShowSubDailog",	{"shitouer3.1","Chọn xem 1 bang xếp hạng"} },
	},
}
tbConfig[12] = --一个细节
{
	nId = 12,
	szMessageType = "DailogOption",
	szName = "Bảng xếp hạng mỗi đợt",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"shitouer3.1","",""},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"PlayerFunLib:ShowSubDailog",	{"shitouer3.1.1", format("<lua LadderFunLib:GetInfo(10263,\"%s\",\"%s\",\"%s\")/>", "STT", "Tên bang hội", "Số lượng" ) } },
	},
}
tbConfig[13] = --一个细节
{
	nId = 13,
	szMessageType = "DailogOption",
	szName = "Bảng xếp hạng tuần",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"shitouer3.1","",""},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"PlayerFunLib:ShowSubDailog",	{"shitouer3.1.2",format("<lua LadderFunLib:GetInfo(10264,\"%s\",\"%s\",\"%s\")/>", "STT", "Tên bang hội", "Số lượng")} },
	},
}
tbConfig[14] = --一个细节
{
	nId = 14,
	szMessageType = "DailogOption",
	szName = "Bảng xếp hạng suốt hoạt động",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"shitouer3.1","",""},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"PlayerFunLib:ShowSubDailog",	{"shitouer3.1.3",format("<lua LadderFunLib:GetInfo(10265,\"%s\",\"%s\",\"%s\")/>",  "STT", "Tên bang hội", "Số lượng")} },
	},
}
tbConfig[15] = --一个细节
{
	nId = 15,
	szMessageType = "DailogOption",
	szName = "Nhận thưởng xếp hạng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Tuyết mai","",""},
	tbCondition = 
	{
		{"PlayerFunLib:IsHaveTong",	{"Các hạ vẫn chưa có bang hội"} },
	},
	tbActition = 
	{
		{"tbZhongQiu200909:GetAwardDailog",	{nil} },
	},
}
tbConfig[16] = --一个细节
{
	nId = 16,
	szMessageType = "DailogOption",
	szName = "Đi đến địa điểm thường xuất hiện cây giáng sinh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Xa phu","",""},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"tbZhongQiu200909:FlyToTree",	{nil} },
	},
}
tbConfig[17] = --一个细节
{
	nId = 17,
	szMessageType = "SetDailogTitle",
	szName = "设置雪梅标题",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Tuyết mai","<npc>".."Ta đang cần tìm những nhánh thông thật đẹp để trang trí cho những Cây Giáng Sinh quanh đây càng thêm lộng lẫy. Đại hiệp có thể giúp ta tìm những nhánh thông thật tuyệt vời không?"},
	tbCondition = 
	{
	},
	tbActition = 
	{
	},
}
tbConfig[18] = --一个细节
{
	nId = 18,
	szMessageType = "nil",
	szName = "Tăng thêm điểm công đức đồng thời tăng điểm kinh nghiệm",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTask",	{2647,300,"Sử dụng nhánh cây tiểu, nhánh cây trung, nhánh cây đại nhiều nhất chỉ được 300.000.000 kinh nghiệm","<"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:AddExp",	{4000000,0,"shuzhi huan jingyan"} },
		{"PlayerFunLib:AddTask",	{2647,4} },
	},
}
tbConfig[19] = --一个细节
{
	nId = 19,
	szMessageType = "nil",
	szName = "Tăng thêm điểm công đức đồng thời tăng điểm kinh nghiệm",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTask",	{2647,300,"Sử dụng nhánh cây tiểu, nhánh cây trung, nhánh cây đại nhiều nhất chỉ được 300.000.000 kinh nghiệm","<"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:AddExp",	{6000000,0,"shuzhi huan jingyan"} },
		{"PlayerFunLib:AddTask",	{2647,6} },
	},
}
tbConfig[20] = --一个细节
{
	nId = 20,
	szMessageType = "nil",
	szName = "Tăng thêm điểm công đức đồng thời tăng điểm kinh nghiệm",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTask",	{2647,300,"Sử dụng nhánh cây tiểu, nhánh cây trung, nhánh cây đại nhiều nhất chỉ được 300.000.000 kinh nghiệm","<"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:AddExp",	{10000000,0,"shuzhi huan jingyan"} },
		{"PlayerFunLib:AddTask",	{2647,10} },
	},
}
G_ACTIVITY:RegisteActivityDetailConfig(7, tbConfig)
