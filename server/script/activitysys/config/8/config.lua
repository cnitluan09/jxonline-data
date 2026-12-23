

-------局部变量定义 开始---------
-------局部变量定义 结束---------

tbConfig = {}
tbConfig[1] = --一个细节
{
	nId = 1,
	szMessageType = "nil",
	szName = "Phần thưởng sau khi chuyển sinh đạt đến cấp 200 là phiên vũ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTransLifeCount",	{3,"Chỉ có thể ở cấp 200 tiến hành trùng sinh lần 3, đồng thời đạt đến cấp 160 mới có thể nhận được phần thưởng này","=="} },
		{"PlayerFunLib:CheckLevel",	{200,"Chỉ có thể ở cấp 200 tiến hành trùng sinh lần 3, đồng thời đạt đến cấp 200 mới có thể nhận được phần thưởng này","=="} },
		{"PlayerFunLib:CheckTaskBit",	{"2582",1,1,"Chỉ có thể ở cấp 200 tiến hành trùng sinh lần 3, đồng thời đạt đến cấp 200 mới có thể nhận được phần thưởng này"} },
		{"PlayerFunLib:CheckTaskBit",	{"2582",2,0,"Đại hiệp đã nhận phần thưởng này rồi."} },
		{"PlayerFunLib:CheckFreeBagCellWH",	{2,3,1,"default"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,10,7,5,5,0},nExpiredTime=259200,},1,"3rdTransAward"} },
		{"PlayerFunLib:SetTaskBit",	{"2582",2,1} },
	},
}
tbConfig[2] = --一个细节
{
	nId = 2,
	szMessageType = "ClickNpc",
	szName = "Phần thưởng sau khi chuyển sinh đạt đến cấp 200 là phiên vũ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Bắc Đẩu Lão Nhân"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Phần thưởng sau khi chuyển sinh đạt đến cấp 200 là phiên vũ",1} },
	},
}
