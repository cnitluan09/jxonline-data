Include("\\script\\activitysys\\config\\47\\variables.lua")
tbConfig = {}

tbConfig[1] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 1,
	szMessageType = "ClickNpc",
	szName = "Bấm vào Bạch Mã Ôn",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Bạch Mã Ôn"},
	tbCondition = 
	{
	},
	tbActition = 
	{	
--		{"AddDialogOpt",	{"Ta muốn Đổi Phần Phần Thưởng Tín Sứ",7}},	
		{"AddDialogOpt",	{"Ta muốn Đổi Chiến Mã Bôn Tiêu",3} },
		{"AddDialogOpt",	{"Ta muốn Đổi Chiến Mã Phiên Vũ",4}},
--		{"AddDialogOpt",	{"Ta muốn Reset Thời Gian Chiến Mã Xích Long Câu",5} },
--		{"AddDialogOpt",	{"Ta muốn Reset Thời Gian Chiến Mã Siêu Quang",6} },		
--		{"AddDialogOpt",	{"Ta muốn Reset Thời Gian Chiến Mã Phi Vân",11} },	
--		{"AddDialogOpt",	{"Ta muốn Reset Thời Gian Chiến Mã Bôn Tiêu",12} },		
--		{"AddDialogOpt",	{"Ta muốn Reset Thời Gian Chiến Mã Phiên Vũ",13} },		
--		{"AddDialogOpt",	{"Ta muốn Reset Thời Gian Chiến Mã Xích Long Câu",14} },
	},
}

tbConfig[2] = --一个细节
{
	nId = 2,
	szMessageType = "",
	szName = "",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {""},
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
	szMessageType = "CreateCompose",
	szName = "Đổi Chiến Mã Bôn Tiêu",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Đổi Chiến Mã Bôn Tiêu",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lệnh Bài Chiến Mã",{tbProp={6,1,4690,1,0,0},},5000} },
--		{"AddOneMaterial",	{"100 xu",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,10,6,10,0,0,0},tbParam={60}},1,"[Đổi Chiến Mã Bôn Tiêu]"} },		
	},
}
tbConfig[4] = --一个细节
{
	nId = 4,
	szMessageType = "CreateCompose",
	szName = "Đổi Chiến Mã Phiên Vũ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Đổi Chiến Mã Phiên Vũ",0,1,1,1},
	tbCondition = 
	{
--		{"AddOneMaterial",	{"Chiến Mã Xích Long Câu",{tbProp={0, 10, 9, 1, 5, 0},},1}},
		{"AddOneMaterial",	{"Lệnh Bài Chiến Mã",{tbProp={6,1,4690,1,0,0},},10000} },
--		{"AddOneMaterial",	{"100 xu",{tbProp={4,417,1,1,0,0,0},},100} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,10,7,10,0,0,0}, tbParam={60}},1,"[Đổi Chiến Mã Phiên Vũ]"}},
	},
}


tbConfig[5] = --一个细节
{
	nId = 5,
	szMessageType = "CreateCompose",
	szName = "Gia Hạn Chiến Mã Xích Long Câu",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Gia Hạn Chiến Mã Xích Long Câu",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Chiến Mã Xích Long Câu",{tbProp={0, 10, 9, 1, 5, 0},},1}},
		{"AddOneMaterial",	{"Lệnh Bài Chiến Mã",{tbProp={6,1,4664,1,0,0},},20} },
		{"AddOneMaterial",	{"500 xu",{tbProp={4,417,1,1,0,0,0},},500} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
--		{"PlayerFunLib:GetItem",	{{tbProp={0, 10, 6, 1, 5, 0},nExpiredTime=43200, tbParam={60}},1,"[Gia Hạn Chiến Mã Bôn Tiêu]"} },
		{"PlayerFunLib:GetItem",	{{tbProp={0, 10, 9, 1, 5, 0},nExpiredTime=43200, tbParam={60}},1,"[Gia Hạn Chiến Xích Long Câu]"} },		
	},
}
tbConfig[6] = --一个细节
{
	nId = 6,
	szMessageType = "CreateCompose",
	szName = "Gia Hạn Chiến Mã Siêu Quang",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Gia Hạn Chiến Mã Siêu Quang",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Chiến Mã Siêu Quang",{tbProp={0, 10, 13, 1, 5, 0},},1}},
		{"AddOneMaterial",	{"Lệnh Bài Thủy Tặc",{tbProp={6,1,4659,1,0,0},},20} },
		{"AddOneMaterial",	{"500 xu",{tbProp={4,417,1,1,0,0,0},},500} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0, 10, 13, 1, 5, 0},nExpiredTime=43200, tbParam={60}},1,"[Gia Hạn Chiến Mã Siêu Quang]"}},
	},
}

tbConfig[7] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 7,
	szMessageType = "CreateDialog",
	szName = "Bấm vào Bạch Mã Ôn",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam ={"<npc> Ta có thể giúp ngươi đổi vật phẩm từ hoạt động Tín Sứ. Ngươi muốn đổi loại nào?"},
	tbCondition = 
	{
	},
	tbActition = 
	{	
		{"AddDialogOpt",	{"Đổi Không Cần Tiền Đồng",8}},	
		{"AddDialogOpt",	{"Ta Muốn Dùng Thêm Tiền Đồng",11}},

	},
}
tbConfig[8] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 8,
	szMessageType = "CreateDialog",
	szName = "Bấm vào Bạch Mã Ôn",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam ={"<npc> Ta có thể giúp ngươi đổi vật phẩm từ hoạt động Tín Sứ. Ngươi muốn đổi loại nào?"},
	tbCondition = 
	{
	},
	tbActition = 
	{	
		{"AddDialogOpt",	{"Mặt Nạ áo Dài",9}},	
		{"AddDialogOpt",	{"Mặt Nạ Cổ Truyền",10}},

	},
}
--------------------------------------
tbConfig[9] = --一个细节
{
	nId = 9,
	szMessageType = "CreateCompose",
	szName = "Gia Hạn Chiến Mã Siêu Quang",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Đổi Mạt Nạ Tín Sứ",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lệnh Bài Tín Sứ",{tbProp={6,1,4684,1,0,0},},200}},
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="}},
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,11,470,1,0,0},nExpiredTime=10080, tbParam={60}},1,"[Đổi Mạt Nạ Ao Dai]"}},
	},
}
tbConfig[10] = --一个细节
{
	nId = 10,
	szMessageType = "CreateCompose",
	szName = "Gia Hạn Chiến Mã Siêu Quang",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Đổi Mạt Nạ Tín Sứ",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lệnh Bài Tín Sứ",{tbProp={6,1,4684,1,0,0},},200}},
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,11,469,1,0,0},nExpiredTime=10080, tbParam={60}},1,"[Đổi Mạt Nạ Tín Sứ]"}},
	},
}
---------------------------------------------------
tbConfig[11] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 11,
	szMessageType = "CreateDialog",
	szName = "Bấm vào Bạch Mã Ôn",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam ={"<npc> Ta có thể giúp ngươi đổi vật phẩm từ hoạt động Tín Sứ. Ngươi muốn đổi loại nào?"},
	tbCondition = 
	{
	},
	tbActition = 
	{	
		{"AddDialogOpt",	{"Mặt Nạ áo Dài",12}},	
		{"AddDialogOpt",	{"Mặt Nạ Cổ Truyền",13}},

	},
}

tbConfig[12] = --一个细节
{
	nId = 12,
	szMessageType = "CreateCompose",
	szName = "Gia Hạn Chiến Mã Siêu Quang",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Đổi Mạt Nạ Tín Sứ",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lệnh Bài Tín Sứ",{tbProp={6,1,4684,1,0,0},},50}},
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},200}},
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,11,470,1,0,0},nExpiredTime=10080, tbParam={60}},1,"[Đổi Mạt Nạ Tín Sứ]"}},
	},
}
tbConfig[13] = --一个细节
{
	nId = 13,
	szMessageType = "CreateCompose",
	szName = "Gia Hạn Chiến Mã Siêu Quang",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Đổi Mạt Nạ Tín Sứ",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lệnh Bài Tín Sứ",{tbProp={6,1,4684,1,0,0},},50}},
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},200}},
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,11,469,1,0,0},nExpiredTime=10080, tbParam={60}},1,"[Đổi Mạt Nạ Tín Sứ]"}},
	},
}