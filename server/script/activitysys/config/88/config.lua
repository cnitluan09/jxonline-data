Include("\\script\\activitysys\\config\\88\\variables.lua")
tbConfig = {}

tbConfig[1] = --一个细节
{
	nId = 1,
	szMessageType = "ClickNpc",
	szName = "Hoàng Kim Lão Nhân",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Hoàng Kim Lão Nhân"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="}},
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Mua Cặp Nhẫn Vô Danh",2}},
		{"AddDialogOpt",	{"Đổi Đồ Hoàng Kim",3}},
	},
}

tbConfig[2] = --一个细节
{
	nId = 2,
	szMessageType = "CreateCompose",
	szName = "Đổi Vô Danh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Đổi Vô Danh",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},500} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,141},nQuality=1,nExpiredTime=43200,  tbParam={60}},1,"[Trang bị Vô Danh]"} },
		{"PlayerFunLib:GetItem",	{{tbProp={0,142},nQuality=1,nExpiredTime=43200,  tbParam={60}},1,"[Trang bị Vô Danh]"} },		
	},
}
tbConfig[3] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 3,
	szMessageType = "CreateDialog",
	szName = "Bấm vào Chưởng Tảo Địa Tăng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam ={"<npc>Sau khi Đổi ngươi có thể nhận được trang bị có thuộc tính đạt giới hạn. Ngươi có muốn Đổi loại nào?"},
	tbCondition = 
	{
	},
	tbActition = 
	{	
		{"AddDialogOpt",	{"Ta muốn Đổi Trang Bị Thiếu Lâm",4} },
		{"AddDialogOpt",	{"Ta muốn Đổi Trang Bị Thiên Vương",8} },
		{"AddDialogOpt",	{"Ta muốn Đổi Trang Bị Nga My",12} },
		{"AddDialogOpt",	{"Ta muốn Đổi Trang Bị Thúy Yên",15} },
		{"AddDialogOpt",	{"Ta muốn Đổi Trang Bị Ngũ Độc",18} },
		{"AddDialogOpt",	{"Ta muốn Đổi Trang Bị Đường Môn",21} },
		{"AddDialogOpt",	{"Ta muốn Đổi Trang Bị Cái Bang",25} },
		{"AddDialogOpt",	{"Ta muốn Đổi Trang Bị Thiên Nhẫn",28} },
		{"AddDialogOpt",	{"Ta muốn Đổi Trang Bị Võ Đang",31} },
		{"AddDialogOpt",	{"Ta muốn Đổi Trang Bị Côn Lôn",34} },	
		
	},
}

tbConfig[4] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 4,
	szMessageType = "CreateDialog",
	szName = "Bấm vào Chưởng Tảo Địa Tăng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam ={"<npc>Sau khi trùng luyện ngươi có thể nhận được trang bị có thuộc tính đạt giới hạn. Ngươi có muốn Trùng luyện loại nào?"},
	tbCondition = 
	{
	},
	tbActition = 
	{	
		{"AddDialogOpt",	{"Mộng Long Chính Hồng Tăng Mão",5} },
		{"AddDialogOpt",	{"Phục Ma Phổ Độ Tăng Hài",6} },
		{"AddDialogOpt",	{"Tứ Không Nhuyễn Bì Hộ Uyển",7} },
	
		
	},
}
tbConfig[5] = --一个细节
{
	nId = 5,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Đồ phổ Hoàng Kim ",{tbProp={6,1,4689,1,0,0},},5000} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,1},nQuality=1, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[6] = --一个细节
{
	nId = 6,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Đồ phổ Hoàng Kim ",{tbProp={6,1,4689,1,0,0},},5000} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,10},nQuality=1, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[7] = --一个细节
{
	nId = 7,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Đồ phổ Hoàng Kim ",{tbProp={6,1,4689,1,0,0},},5000} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,14},nQuality=1, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[8] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 8,
	szMessageType = "CreateDialog",
	szName = "Bấm vào Chưởng Tảo Địa Tăng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam ={"<npc>Sau khi trùng luyện ngươi có thể nhận được trang bị có thuộc tính đạt giới hạn. Ngươi có muốn Trùng luyện loại nào?"},
	tbCondition = 
	{
	},
	tbActition = 
	{	
		{"AddDialogOpt",	{" Kế Nghiệp Chu Tước Lăng Vân Ngoa",9} },
		{"AddDialogOpt",	{" Ngự Long Tấn Phong Hộ yển",10} },
		{"AddDialogOpt",	{" Hám Thiên Thừa Long Chiến Ngoa",11} },
			
	},
}

tbConfig[9] = --一个细节
{
	nId = 9,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Đồ phổ Hoàng Kim ",{tbProp={6,1,4689,1,0,0},},5000} },	
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,25},nQuality=1, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}

tbConfig[10] = --一个细节
{
	nId = 10,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Đồ phổ Hoàng Kim ",{tbProp={6,1,4689,1,0,0},},5000} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,29},nQuality=1, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[11] = --一个细节
{
	nId = 11,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Đồ phổ Hoàng Kim ",{tbProp={6,1,4689,1,0,0},},5000} },	
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,20},nQuality=1, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}

tbConfig[12] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 12,
	szMessageType = "CreateDialog",
	szName = "Bấm vào Chưởng Tảo Địa Tăng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam ={"<npc>Sau khi trùng luyện ngươi có thể nhận được trang bị có thuộc tính đạt giới hạn. Ngươi có muốn Trùng luyện loại nào?"},
	tbCondition = 
	{
	},
	tbActition = 
	{	
		{"AddDialogOpt",	{" Vô Gian Cầm Vận Hộ Uyển",13} },
		{"AddDialogOpt",	{" Vô Ma Hồng Truy Nhuyễn Tháp Hài",14} },
			
	},
}
tbConfig[13] = --一个细节
{
	nId = 13,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Đồ phổ Hoàng Kim ",{tbProp={6,1,4689,1,0,0},},5000} },	
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,34},nQuality=1, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[14] = --一个细节
{
	nId = 14,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Đồ phổ Hoàng Kim ",{tbProp={6,1,4689,1,0,0},},5000} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,40},nQuality=1, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[15] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 15,
	szMessageType = "CreateDialog",
	szName = "Bấm vào Chưởng Tảo Địa Tăng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam ={"<npc>Sau khi trùng luyện ngươi có thể nhận được trang bị có thuộc tính đạt giới hạn. Ngươi có muốn Trùng luyện loại nào?"},
	tbCondition = 
	{
	},
	tbActition = 
	{	
		{"AddDialogOpt",	{" Tê Hoàng Băng Tung Cẩm uyển",16} },
		{"AddDialogOpt",	{" Bích Hải Hồng Linh Kim Ti đái",17} },
			
	},
}
tbConfig[16] = --一个细节
{
	nId = 16,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Đồ phổ Hoàng Kim ",{tbProp={6,1,4689,1,0,0},},5000} },	
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,49},nQuality=1, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[17] = --一个细节
{
	nId = 17,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Đồ phổ Hoàng Kim ",{tbProp={6,1,4689,1,0,0},},5000} },	
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,53},nQuality=1, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[18] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 18,
	szMessageType = "CreateDialog",
	szName = "Bấm vào Chưởng Tảo Địa Tăng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam ={"<npc>Sau khi trùng luyện ngươi có thể nhận được trang bị có thuộc tính đạt giới hạn. Ngươi có muốn Trùng luyện loại nào?"},
	tbCondition = 
	{
	},
	tbActition = 
	{	
		{"AddDialogOpt",	{" U Lung Xích Yết Mật trang",19} },
		{"AddDialogOpt",	{" Minh ảo U Độc ám Y",20} },
			
	},
}

tbConfig[19] = --一个细节
{
	nId = 19,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Đồ phổ Hoàng Kim ",{tbProp={6,1,4689,1,0,0},},5000} },			
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,57},nQuality=1, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}

tbConfig[20] = --一个细节
{
	nId = 20,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Đồ phổ Hoàng Kim ",{tbProp={6,1,4689,1,0,0},},5000} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,62},nQuality=1, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[21] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 21,
	szMessageType = "CreateDialog",
	szName = "Bấm vào Chưởng Tảo Địa Tăng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam ={"<npc>Sau khi trùng luyện ngươi có thể nhận được trang bị có thuộc tính đạt giới hạn. Ngươi có muốn Trùng luyện loại nào?"},
	tbCondition = 
	{
	},
	tbActition = 
	{	
		{"AddDialogOpt",	{"Băng Hàn Huyền Y Thúc Giáp",22} },
		{"AddDialogOpt",	{"Thiên Quang Song Bạo Hàn Thiết Trạc",23} },
		{"AddDialogOpt",	{"Sâm Hoang Tinh Vẫn Phi Lý",24} },		
			
	},
}
tbConfig[22] = --一个细节
{
	nId = 22,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Đồ phổ Hoàng Kim ",{tbProp={6,1,4689,1,0,0},},5000} },	
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,72},nQuality=1, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[23] = --一个细节
{
	nId = 23,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Đồ phổ Hoàng Kim ",{tbProp={6,1,4689,1,0,0},},5000} },	
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,79},nQuality=1, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[24] = --一个细节
{
	nId = 24,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Đồ phổ Hoàng Kim ",{tbProp={6,1,4689,1,0,0},},5000} },	
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,85},nQuality=1, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}

tbConfig[25] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 25,
	szMessageType = "CreateDialog",
	szName = "Bấm vào Chưởng Tảo Địa Tăng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam ={"<npc>Sau khi trùng luyện ngươi có thể nhận được trang bị có thuộc tính đạt giới hạn. Ngươi có muốn Trùng luyện loại nào?"},
	tbCondition = 
	{
	},
	tbActition = 
	{	
		{"AddDialogOpt",	{"Đồng Cừu Phi Long Đầu Hoàn",26} },
		{"AddDialogOpt",	{"Địch Khái Triền Mãng Yêu Đái",27} },	
			
	},
}
tbConfig[26] = --一个细节
{
	nId = 26,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Đồ phổ Hoàng Kim ",{tbProp={6,1,4689,1,0,0},},5000} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,91},nQuality=1, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}

tbConfig[27] = --一个细节
{
	nId = 27,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Đồ phổ Hoàng Kim ",{tbProp={6,1,4689,1,0,0},},5000} },	
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,98},nQuality=1, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[28] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 28,
	szMessageType = "CreateDialog",
	szName = "Bấm vào Chưởng Tảo Địa Tăng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam ={"<npc>Sau khi trùng luyện ngươi có thể nhận được trang bị có thuộc tính đạt giới hạn. Ngươi có muốn Trùng luyện loại nào?"},
	tbCondition = 
	{
	},
	tbActition = 
	{	
		{"AddDialogOpt",	{"Ma Sát Cử Hỏa Liêu Thiên uyển",29} },
		{"AddDialogOpt",	{"Ma Thị Huyết Ngọc Thất Sát Bội",30} },	
			
	},
}
tbConfig[29] = --一个细节
{
	nId = 29,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{	
		{"AddOneMaterial",	{"Đồ phổ Hoàng Kim ",{tbProp={6,1,4689,1,0,0},},5000} },			
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,104},nQuality=1, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[30] = --一个细节
{
	nId = 30,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{	
		{"AddOneMaterial",	{"Đồ phổ Hoàng Kim ",{tbProp={6,1,4689,1,0,0},},5000} },	
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,114},nQuality=1, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[31] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 31,
	szMessageType = "CreateDialog",
	szName = "Bấm vào Chưởng Tảo Địa Tăng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam ={"<npc>Sau khi trùng luyện ngươi có thể nhận được trang bị có thuộc tính đạt giới hạn. Ngươi có muốn Trùng luyện loại nào?"},
	tbCondition = 
	{
	},
	tbActition = 
	{	
		{"AddDialogOpt",	{"Lăng Nhạc Vô Cực Huyền Ngọc Bội",32} },
		{"AddDialogOpt",	{"Cập Phong Thúy Ngọc Huyền Hoàng Bội",33} },	
			
	},
}
tbConfig[32] = --一个细节
{
	nId = 32,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Đồ phổ Hoàng Kim ",{tbProp={6,1,4689,1,0,0},},5000} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,119},nQuality=1, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[33] = --一个细节
{
	nId = 33,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Đồ phổ Hoàng Kim ",{tbProp={6,1,4689,1,0,0},},5000} },			
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,124},nQuality=1, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[34] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 34,
	szMessageType = "CreateDialog",
	szName = "Bấm vào Chưởng Tảo Địa Tăng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam ={"<npc>Sau khi trùng luyện ngươi có thể nhận được trang bị có thuộc tính đạt giới hạn. Ngươi có muốn Trùng luyện loại nào?"},
	tbCondition = 
	{
	},
	tbActition = 
	{	
		{"AddDialogOpt",	{"Sương Tinh Thiên Tinh Băng Tinh thủ",35} },
		{"AddDialogOpt",	{"Lôi Khung Linh Ngọc Uẩn Lôi",36} },
			
	},
}
tbConfig[35] = --一个细节
{
	nId = 35,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Đồ phổ Hoàng Kim ",{tbProp={6,1,4689,1,0,0},},5000} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,129},nQuality=1, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[36] = --一个细节
{
	nId = 36,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{	
		{"AddOneMaterial",	{"Đồ phổ Hoàng Kim ",{tbProp={6,1,4689,1,0,0},},5000} },	
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,134},nQuality=1, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
