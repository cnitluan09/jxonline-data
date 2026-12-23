

-------局部变量定义 开始---------
local TASK_TIME_LEFT_A		= 2662
local TASK_TIME_LEFT_B		= 2663
local TASK_ITEM_USED_A		= 2664
local TASK_ITEM_USED_B		= 2665
-------局部变量定义 结束---------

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
	szMessageType = "nil",
	szName = "Tích Huyết Cốc",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckLevel",	{130,"Cấp bậc quá thấp, e rằng quá nguy hiểm với đại hiệp!",">="} },
		{"PlayerFunLib:CheckTask",	{TASK_TIME_LEFT_A,0,"Thời gian tu luyện của các hạ đã hết!",">"} },
	},
	tbActition = 
	{
		{"NewWorld",	{917,1816,3392} },
	},
}
tbConfig[3] = --一个细节
{
	nId = 3,
	szMessageType = "nil",
	szName = "ác Nhân Cốc",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckLevel",	{130,"Cấp bậc quá thấp, e rằng quá nguy hiểm với đại hiệp!",">="} },
		{"PlayerFunLib:CheckTask",	{TASK_TIME_LEFT_A,0,"Thời gian tu luyện của các hạ đã hết!",">"} },
	},
	tbActition = 
	{
		{"NewWorld",	{918,1816,3392} },
	},
}
tbConfig[4] = --一个细节
{
	nId = 4,
	szMessageType = "nil",
	szName = "Thực Cốt Nhai",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckLevel",	{130,"Cấp bậc quá thấp, e rằng quá nguy hiểm với đại hiệp!",">="} },
		{"PlayerFunLib:CheckTask",	{TASK_TIME_LEFT_A,0,"Thời gian tu luyện của các hạ đã hết!",">"} },
	},
	tbActition = 
	{
		{"NewWorld",	{919,1608,3168} },
	},
}
tbConfig[5] = --一个细节
{
	nId = 5,
	szMessageType = "nil",
	szName = "Hắc Mộc Nhai",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckLevel",	{130,"Cấp bậc quá thấp, e rằng quá nguy hiểm với đại hiệp!",">="} },
		{"PlayerFunLib:CheckTask",	{TASK_TIME_LEFT_A,0,"Thời gian tu luyện của các hạ đã hết!",">"} },
	},
	tbActition = 
	{
		{"NewWorld",	{920,1608,3168} },
	},
}
tbConfig[6] = --一个细节
{
	nId = 6,
	szMessageType = "nil",
	szName = "Thiên Phụ Sơn",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckLevel",	{130,"Cấp bậc quá thấp, e rằng quá nguy hiểm với đại hiệp!",">="} },
		{"PlayerFunLib:CheckTask",	{TASK_TIME_LEFT_B,0,"Thời gian tu luyện của các hạ đã hết!",">"} },
	},
	tbActition = 
	{
		{"NewWorld",	{921,1560,3104} },
	},
}
tbConfig[7] = --一个细节
{
	nId = 7,
	szMessageType = "nil",
	szName = "Bàn Long Sơn",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckLevel",	{130,"Cấp bậc quá thấp, e rằng quá nguy hiểm với đại hiệp!",">="} },
		{"PlayerFunLib:CheckTask",	{TASK_TIME_LEFT_B,0,"Thời gian tu luyện của các hạ đã hết!",">"} },
	},
	tbActition = 
	{
		{"NewWorld",	{922,1560,3104} },
	},
}
tbConfig[8] = --一个细节
{
	nId = 8,
	szMessageType = "nil",
	szName = "Địa Mẫu Sơn",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckLevel",	{130,"Cấp bậc quá thấp, e rằng quá nguy hiểm với đại hiệp!",">="} },
		{"PlayerFunLib:CheckTask",	{TASK_TIME_LEFT_B,0,"Thời gian tu luyện của các hạ đã hết!",">"} },
	},
	tbActition = 
	{
		{"NewWorld",	{923,2008,4080} },
	},
}
tbConfig[9] = --一个细节
{
	nId = 9,
	szMessageType = "nil",
	szName = "Uyển Phụng Sơn",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckLevel",	{130,"Cấp bậc quá thấp, e rằng quá nguy hiểm với đại hiệp!",">="} },
		{"PlayerFunLib:CheckTask",	{TASK_TIME_LEFT_B,0,"Thời gian tu luyện của các hạ đã hết!",">"} },
	},
	tbActition = 
	{
		{"NewWorld",	{924,2008,4080} },
	},
}
tbConfig[10] = --一个细节
{
	nId = 10,
	szMessageType = "ItemScript",
	szName = "Sử dụng Bạch Cốt Lệnh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"return {tbProp={6,1,2255,1,0,0},}"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckLevel",	{130,"Phải là người chơi nộp thẻ và cấp 130 trở lên mới có thể sử dụng",">="} },
		{"PlayerFunLib:IsCharged",	{"Phải là người chơi nộp thẻ và cấp 130 trở lên mới có thể sử dụng"} },
		{"PlayerFunLib:CheckTask",	{TASK_TIME_LEFT_A,1020,"Thời gian tu luyện của bạch cốt nhiều nhất chỉ được tích lũy 1080 phút!","<="} },
		{"PlayerFunLib:CheckTaskDaily",	{TASK_ITEM_USED_A,3,"Đạo cụ này mỗi ngày chỉ được sử dụng 3 lần!","<"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:AddTaskDaily",	{TASK_ITEM_USED_A,1} },
		{"dostring",	{"local nLeftTime = GetTask(2662); if  nLeftTime < 0 then nLeftTime = 60; else nLeftTime = nLeftTime + 60; end SetTask(2662, nLeftTime);"} },
		{"dostring",	{"Msg2Player(format([[Thời gian tích lũy tu luyện của bạch cốt là %d phút]], GetTask(2662)))"} },
	},
}
tbConfig[11] = --一个细节
{
	nId = 11,
	szMessageType = "ItemScript",
	szName = "Sử dụng Thiên Long Lệnh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"return {tbProp={6,1,2256,1,0,0},}"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckLevel",	{130,"Phải là người chơi nộp thẻ và cấp 130 trở lên mới có thể sử dụng",">="} },
		{"PlayerFunLib:IsCharged",	{"Phải là người chơi nộp thẻ và cấp 130 trở lên mới có thể sử dụng"} },
		{"PlayerFunLib:CheckTask",	{TASK_TIME_LEFT_B,1020,"Thời gian tích lũy tu luyện nhiều nhất của thiên long là 1080 phút","<="} },
		{"PlayerFunLib:CheckTaskDaily",	{TASK_ITEM_USED_B,3,"Đạo cụ này mỗi ngày chỉ được sử dụng 3 lần!","<"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:AddTaskDaily",	{TASK_ITEM_USED_B,1} },
		{"dostring",	{"local nLeftTime = GetTask(2663); if  nLeftTime < 0 then nLeftTime = 60; else nLeftTime = nLeftTime + 60; end SetTask(2663, nLeftTime);"} },
		{"dostring",	{"Msg2Player(format([[Thời gian tích lũy tu luyện của thiên long là %d phút]], GetTask(2663)))"} },
	},
}
tbConfig[12] = --一个细节
{
	nId = 12,
	szMessageType = "ClickNpc",
	szName = "Bấm vào xa phu",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Xa phu"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		--{"AddDialogOpt",	{"Đi đến bản đồ mới",13} },
	},
}
tbConfig[13] = --一个细节
{
	nId = 13,
	szMessageType = "CreateDialog",
	szName = "Chọn dòng chọn bản đồ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Khách quan muốn đi đâu?"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Tích Huyết Cốc",2} },
		{"AddDialogOpt",	{"ác Nhân Cốc",3} },
		{"AddDialogOpt",	{"Thực Cốt Nhai",4} },
		{"AddDialogOpt",	{"Hắc Mộc Nhai",5} },
		{"AddDialogOpt",	{"Thiên Phụ Sơn",6} },
		{"AddDialogOpt",	{"Bàn Long Sơn",7} },
		{"AddDialogOpt",	{"Địa Mẫu Sơn",8} },
		{"AddDialogOpt",	{"Uyển Phụng Sơn",9} },
	},
}
