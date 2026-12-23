Include("\\script\\activitysys\\config\\45\\variables.lua")
tbConfig = {}

tbConfig[1] = --一个细节
{
	nId = 1,
	szMessageType = "Chuanguan",
	szName = "闯关过第28关",
	nStartDate = 201708300000,
	nEndDate  = 201809300000,
	tbMessageParam = {"28"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
	},
	tbActition = 
	{
--		{"PlayerFunLib:GetItem",	{{tbProp={4,417,1,1,0,0,0},nBindState = -2},2,"Event_QuocKhanhVN","Xu Khoa"}},
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,4690,1,0,0}},2,"Event","vuotai28nhanlenhbai"}},		
		{"tbVngTransLog:Write", {strQK_TranslogFolder, nQK_PromotionID, "VuotAi28", "1 Lệnh Bài Chiến Mã", 1}},
	},
}
tbConfig[2] = --一个细节
{
	nId = 2,
	szMessageType = "NpcOnDeath",
	szName = "风陵渡杀死水贼头领",
	nStartDate = 201708300000,
	nEndDate  = 201809300000,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
		{"NpcFunLib:CheckBoatBoss",	{nil} },	
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,4690,1,0,0}},1,"Event_QuocKhanhVN","TieuDietThuyTacDauLinhNhanDayThung"}},
--		{"PlayerFunLib:GetItem",	{{tbProp={4,417,1,1,0,0,0},nBindState = -2},1,"Event_QuocKhanhVN","Xu Khoa"}},		
		{"tbVngTransLog:Write", {strQK_TranslogFolder, nQK_PromotionID, "TieuDietThuyTacDauLinh", "1 Lệnh Bài Chiến Mã", 1}},
	},
}

tbConfig[3] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 3,
	szMessageType = "ClickNpc",
	szName = "Bấm vào Chưởng Tảo Địa Tăng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Tảo Địa Tăng"},
	tbCondition = 
	{
	},
	tbActition = 
	{	
--		{"AddDialogOpt",	{"Ta muốn trùng luyện đồ Hoàng Kim Loại 2 Thành Maxop",4} },
--		{"AddDialogOpt",	{"Ta muốn Trùng Luyện Reset thời hạn Hoàng Kim Loại 2",74} },	
--		{"AddDialogOpt",	{"Ta muốn đổi Mặt Nạ",17} },
--		{"AddDialogOpt",	{"Ta muốn trùng luyện đồ Hoàng Kim Loại 2",6} },
--		{"AddDialogOpt",	{"TTa muốn đổi Mặt Nạ Truyền Thống",25} },		
	},
}

tbConfig[4] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 4,
	szMessageType = "CreateDialog",
	szName = "Bấm vào Chưởng Tảo Địa Tăng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam ={"<npc>Sau khi trùng luyện ngươi có thể nhận được trang bị có thuộc tính đạt giới hạn nhưng không thể gia hạn thời gian cho đồ ngươi hãy cân nhắc cho kỹ nhé!"},
	tbCondition = 
	{
	},
	tbActition = 
	{	
		{"AddDialogOpt",	{"Trùng Luyện Đồ Hoàng Kim Theo Cách 1",5} },	
--		{"AddDialogOpt",	{"Ta muốn đổi Mặt Nạ",17} },
		{"AddDialogOpt",	{"Trùng Luyện Đồ Hoàng Kim Theo Cách 2",6} },	
--		{"AddDialogOpt",	{"Ta muốn đổi Bảo Rương Nhu Tình",6} },		
--		{"AddDialogOpt",	{"Ta muốn đổi Bảo Rương Hiệp Cốt",7} },		
--		{"AddDialogOpt",	{"Ta muốn đổi Bảo Rương Vinh Diệu",8} },
--		{"AddDialogOpt",	{"Ta muốn đổi Bảo Bảo Rương Vô Danh",9} },			
	},
}


tbConfig[5] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 5,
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
		{"AddDialogOpt",	{"Ta muốn trùng luyện Trang Bị Thiếu Lâm",7} },
		{"AddDialogOpt",	{"Ta muốn trùng luyện Trang Bị Thiên Vương",11} },
		{"AddDialogOpt",	{"Ta muốn trùng luyện Trang Bị Nga My",15} },
		{"AddDialogOpt",	{"Ta muốn trùng luyện Trang Bị Thúy Yên",18} },
		{"AddDialogOpt",	{"Ta muốn trùng luyện Trang Bị Ngũ Độc",21} },
		{"AddDialogOpt",	{"Ta muốn trùng luyện Trang Bị Đường Môn",24} },
		{"AddDialogOpt",	{"Ta muốn trùng luyện Trang Bị Cái Bang",28} },
		{"AddDialogOpt",	{"Ta muốn trùng luyện Trang Bị Thiên Nhẫn",31} },
		{"AddDialogOpt",	{"Ta muốn trùng luyện Trang Bị Võ Đang",34} },
		{"AddDialogOpt",	{"Ta muốn trùng luyện Trang Bị Côn Lôn",37} },	
		
	},
}
tbConfig[6] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 6,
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
		{"AddDialogOpt",	{"Ta muốn trùng luyện Trang Bị Thiếu Lâm",40} },
		{"AddDialogOpt",	{"Ta muốn trùng luyện Trang Bị Thiên Vương",44} },
		{"AddDialogOpt",	{"Ta muốn trùng luyện Trang Bị Nga My",48} },
		{"AddDialogOpt",	{"Ta muốn trùng luyện Trang Bị Thúy Yên",51} },
		{"AddDialogOpt",	{"Ta muốn trùng luyện Trang Bị Ngũ Độc",54} },
		{"AddDialogOpt",	{"Ta muốn trùng luyện Trang Bị Đường Môn",57} },
		{"AddDialogOpt",	{"Ta muốn trùng luyện Trang Bị Cái Bang",61} },
		{"AddDialogOpt",	{"Ta muốn trùng luyện Trang Bị Thiên Nhẫn",64} },
		{"AddDialogOpt",	{"Ta muốn trùng luyện Trang Bị Võ Đang",67} },
		{"AddDialogOpt",	{"Ta muốn trùng luyện Trang Bị Côn Lôn",70} },		
		
	},
}

tbConfig[7] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 7,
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
		{"AddDialogOpt",	{"Mộng Long Chính Hồng Tăng Mão",8} },
		{"AddDialogOpt",	{"Phục Ma Phổ Độ Tăng Hài",9} },
		{"AddDialogOpt",	{"Tứ Không Nhuyễn Bì Hộ Uyển",10} },
	
		
	},
}
tbConfig[8] = --一个细节
{
	nId = 8,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Mộng Long Chính Hồng Tăng Mão",{tbProp={0,1},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},250} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,220},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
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
		{"AddOneMaterial",	{"Phục Ma Phổ Độ Tăng Hài",{tbProp={0,10},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},250} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,229},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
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
		{"AddOneMaterial",	{"Tứ Không Nhuyễn Bì Hộ Uyển",{tbProp={0,14},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},250} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,233},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[11] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 11,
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
		{"AddDialogOpt",	{" Kế Nghiệp Chu Tước Lăng Vân Ngoa",12} },
		{"AddDialogOpt",	{" Ngự Long Tấn Phong Hộ yển",13} },
		{"AddDialogOpt",	{" Hám Thiên Thừa Long Chiến Ngoa",14} },
			
	},
}

tbConfig[12] = --一个细节
{
	nId = 12,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Kế Nghiệp Chu Tước Lăng Vân Ngoa",{tbProp={0,25},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},250} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,244},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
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
		{"AddOneMaterial",	{"Ngự Long Tấn Phong Hộ yển",{tbProp={0,29},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},250} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,248},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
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
		{"AddOneMaterial",	{"Hám Thiên Thừa Long Chiến Ngoa",{tbProp={0,20},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},250} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,239},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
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
		{"AddDialogOpt",	{" Vô Gian Cầm Vận Hộ Uyển",16} },
		{"AddDialogOpt",	{" Vô Ma Hồng Truy Nhuyễn Tháp Hài",17} },
			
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
		{"AddOneMaterial",	{"Vô Gian Cầm Vận Hộ Uyển",{tbProp={0,34},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},250} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,253},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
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
		{"AddOneMaterial",	{"Vô Ma Hồng Truy Nhuyễn Tháp Hài",{tbProp={0,40},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},250} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,259},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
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
		{"AddDialogOpt",	{" Tê Hoàng Băng Tung Cẩm uyển",19} },
		{"AddDialogOpt",	{" Bích Hải Hồng Linh Kim Ti đái",20} },
			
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
		{"AddOneMaterial",	{"Tê Hoàng Băng Tung Cẩm uyển",{tbProp={0,49},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},250} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,810},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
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
		{"AddOneMaterial",	{"Bích Hải Hồng Linh Kim Ti đái",{tbProp={0,53},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},250} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,272},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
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
		{"AddDialogOpt",	{" U Lung Xích Yết Mật trang",22} },
		{"AddDialogOpt",	{" Minh ảo U Độc ám Y",23} },
			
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
		{"AddOneMaterial",	{"U Lung Xích Yết Mật trang",{tbProp={0,57},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },	
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},250} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,276},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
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
		{"AddOneMaterial",	{"Minh ảo U Độc ám Y",{tbProp={0,62},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },	
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},250} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,281},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[24] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 24,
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
		{"AddDialogOpt",	{"Băng Hàn Huyền Y Thúc Giáp",25} },
		{"AddDialogOpt",	{"Thiên Quang Song Bạo Hàn Thiết Trạc",26} },
		{"AddDialogOpt",	{"Sâm Hoang Tinh Vẫn Phi Lý",27} },		
			
	},
}
tbConfig[25] = --一个细节
{
	nId = 25,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Băng Hàn Huyền Y Thúc Giáp",{tbProp={0,72},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},250} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,291},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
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
		{"AddOneMaterial",	{"Thiên Quang Song Bạo Hàn Thiết Trạc",{tbProp={0,79},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},250} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,298},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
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
		{"AddOneMaterial",	{"Sâm Hoang Tinh Vẫn Phi Lý",{tbProp={0,85},},1} },
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},250} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,304},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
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
		{"AddDialogOpt",	{"Đồng Cừu Phi Long Đầu Hoàn",29} },
		{"AddDialogOpt",	{"Địch Khái Triền Mãng Yêu Đái",30} },	
			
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
		{"AddOneMaterial",	{"Đồng Cừu Phi Long Đầu Hoàn",{tbProp={0,91},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},250} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,310},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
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
		{"AddOneMaterial",	{"Địch Khái Triền Mãng yêu đái",{tbProp={0,98},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},250} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,317},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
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
		{"AddDialogOpt",	{"Ma Sát Cử Hỏa Liêu Thiên uyển",32} },
		{"AddDialogOpt",	{"Ma Thị Huyết Ngọc Thất Sát Bội",33} },	
			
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
		{"AddOneMaterial",	{"Ma Sát Cử Hỏa Liêu Thiên uyển",{tbProp={0,104},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },	
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},250} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,323},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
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
		{"AddOneMaterial",	{"Ma Thị Huyết Ngọc Thất Sát Bội",{tbProp={0,114},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},250} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,333},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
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
		{"AddDialogOpt",	{"Lăng Nhạc Vô Cực Huyền Ngọc Bội",35} },
		{"AddDialogOpt",	{"Cập Phong Thúy Ngọc Huyền Hoàng Bội",36} },	
			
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
		{"AddOneMaterial",	{"Lăng Nhạc Vô Cực Huyền Ngọc Bội",{tbProp={0,119},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},250} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,338},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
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
		{"AddOneMaterial",	{"Cập Phong Thúy Ngọc Huyền Hoàng Bội",{tbProp={0,124},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },	
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},250} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,343},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[37] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 37,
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
		{"AddDialogOpt",	{"Sương Tinh Thiên Tinh Băng Tinh thủ",38} },
		{"AddDialogOpt",	{"Lôi Khung Linh Ngọc Uẩn Lôi",39} },	
			
	},
}
tbConfig[38] = --一个细节
{
	nId = 38,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Sương Tinh Thiên Tinh Băng Tinh thủ",{tbProp={0,129},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},250} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,348},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[39] = --一个细节
{
	nId = 39,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lôi Khung Linh Ngọc Uẩn Lôi",{tbProp={0,134},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},250} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,353},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
----------------------------------trung luyen cach 2---------------------------------------
tbConfig[40] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 40,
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
		{"AddDialogOpt",	{"Mộng Long Chính Hồng Tăng Mão",41} },
		{"AddDialogOpt",	{"Phục Ma Phổ Độ Tăng Hài",42} },
		{"AddDialogOpt",	{"Tứ Không Nhuyễn Bì Hộ Uyển",43} },
	
		
	},
}
tbConfig[41] = --一个细节
{
	nId = 41,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Mộng Long Chính Hồng Tăng Mão",{tbProp={0,1},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},150} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,220},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[42] = --一个细节
{
	nId = 42,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Phục Ma Phổ Độ Tăng Hài",{tbProp={0,10},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},150} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,229},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[43] = --一个细节
{
	nId = 43,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tứ Không Nhuyễn Bì Hộ Uyển",{tbProp={0,14},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},150} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,233},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[44] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 44,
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
		{"AddDialogOpt",	{" Kế Nghiệp Chu Tước Lăng Vân Ngoa",45} },
		{"AddDialogOpt",	{" Ngự Long Tấn Phong Hộ yển",46} },
		{"AddDialogOpt",	{" Hám Thiên Thừa Long Chiến Ngoa",47} },
			
	},
}

tbConfig[45] = --一个细节
{
	nId = 45,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Kế Nghiệp Chu Tước Lăng Vân Ngoa",{tbProp={0,25},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},150} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,244},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}

tbConfig[46] = --一个细节
{
	nId = 46,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Ngự Long Tấn Phong Hộ yển",{tbProp={0,29},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},150} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,248},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[47] = --一个细节
{
	nId = 47,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Hám Thiên Thừa Long Chiến Ngoa",{tbProp={0,20},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},150} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,239},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}

tbConfig[48] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 48,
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
		{"AddDialogOpt",	{" Vô Gian Cầm Vận Hộ Uyển",49} },
		{"AddDialogOpt",	{" Vô Ma Hồng Truy Nhuyễn Tháp Hài",50} },
			
	},
}
tbConfig[49] = --一个细节
{
	nId = 49,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Vô Gian Cầm Vận Hộ Uyển",{tbProp={0,34},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},150} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,253},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[50] = --一个细节
{
	nId = 50,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Vô Ma Hồng Truy Nhuyễn Tháp Hài",{tbProp={0,40},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},150} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,259},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[51] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 51,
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
		{"AddDialogOpt",	{" Tê Hoàng Băng Tung Cẩm uyển",52} },
		{"AddDialogOpt",	{" Bích Hải Hồng Linh Kim Ti đái",53} },
			
	},
}
tbConfig[52] = --一个细节
{
	nId = 52,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tê Hoàng Băng Tung Cẩm uyển",{tbProp={0,49},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},150} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,810},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[53] = --一个细节
{
	nId = 53,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Bích Hải Hồng Linh Kim Ti đái",{tbProp={0,53},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},150} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,272},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[54] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 54,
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
		{"AddDialogOpt",	{" U Lung Xích Yết Mật trang",55} },
		{"AddDialogOpt",	{" Minh ảo U Độc ám Y",56} },
			
	},
}

tbConfig[55] = --一个细节
{
	nId = 55,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"U Lung Xích Yết Mật trang",{tbProp={0,57},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},150} },	
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,276},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}

tbConfig[56] = --一个细节
{
	nId = 56,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Minh ảo U Độc ám Y",{tbProp={0,62},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},150} },	
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,281},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[57] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 57,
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
		{"AddDialogOpt",	{"Băng Hàn Huyền Y Thúc Giáp",58} },
		{"AddDialogOpt",	{"Thiên Quang Song Bạo Hàn Thiết Trạc",59} },
		{"AddDialogOpt",	{"Sâm Hoang Tinh Vẫn Phi Lý",60} },		
			
	},
}
tbConfig[58] = --一个细节
{
	nId = 58,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Băng Hàn Huyền Y Thúc Giáp",{tbProp={0,72},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},150} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,291},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[59] = --一个细节
{
	nId = 59,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Thiên Quang Song Bạo Hàn Thiết Trạc",{tbProp={0,79},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},150} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,298},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[60] = --一个细节
{
	nId = 60,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Sâm Hoang Tinh Vẫn Phi Lý",{tbProp={0,85},},1} },
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},150} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,304},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}

tbConfig[61] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 61,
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
		{"AddDialogOpt",	{"Đồng Cừu Phi Long Đầu Hoàn",62} },
		{"AddDialogOpt",	{"Địch Khái Triền Mãng Yêu Đái",63} },	
			
	},
}
tbConfig[62] = --一个细节
{
	nId = 62,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Đồng Cừu Phi Long Đầu Hoàn",{tbProp={0,91},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},150} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,310},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}

tbConfig[63] = --一个细节
{
	nId = 63,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Địch Khái Triền Mãng yêu đái",{tbProp={0,98},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},150} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,317},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[64] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 64,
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
		{"AddDialogOpt",	{"Ma Sát Cử Hỏa Liêu Thiên uyển",65} },
		{"AddDialogOpt",	{"Ma Thị Huyết Ngọc Thất Sát Bội",66} },	
			
	},
}
tbConfig[65] = --一个细节
{
	nId = 65,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Ma Sát Cử Hỏa Liêu Thiên uyển",{tbProp={0,104},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},150} },	
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,323},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[66] = --一个细节
{
	nId = 66,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Ma Thị Huyết Ngọc Thất Sát Bội",{tbProp={0,114},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},150} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,333},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[67] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 67,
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
		{"AddDialogOpt",	{"Lăng Nhạc Vô Cực Huyền Ngọc Bội",68} },
		{"AddDialogOpt",	{"Cập Phong Thúy Ngọc Huyền Hoàng Bội",69} },	
			
	},
}
tbConfig[68] = --一个细节
{
	nId = 68,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lăng Nhạc Vô Cực Huyền Ngọc Bội",{tbProp={0,119},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},150} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,339},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[69] = --一个细节
{
	nId = 69,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Cập Phong Thúy Ngọc Huyền Hoàng Bội",{tbProp={0,124},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},150} },	
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,343},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[70] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 70,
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
		{"AddDialogOpt",	{"Sương Tinh Thiên Tinh Băng Tinh thủ",71} },
		{"AddDialogOpt",	{"Lôi Khung Linh Ngọc Uẩn Lôi",72} },	
			
	},
}
tbConfig[71] = --一个细节
{
	nId = 71,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Sương Tinh Thiên Tinh Băng Tinh thủ",{tbProp={0,129},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},150} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,348},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[72] = --一个细节
{
	nId = 72,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lôi Khung Linh Ngọc Uẩn Lôi",{tbProp={0,134},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},150} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,353},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[73] = --一个细节
{
	nId = 73,
	szMessageType = "YDBZguoguan",
	szName = "炎帝闯过第十关",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {10},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"",">="} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"Hành trang của bạn không còn chỗ trống, phần thưởng lần này không nhận được"} },		
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={4,417,1,1,0,0,0},nBindState = -2},2,"Event_QuocKhanhVN","VuotAiViemDe10NhanDayThung"}},	
		{"tbVngTransLog:Write", {strQK_TranslogFolder, nQK_PromotionID, "VuotAiViemDe10", "2 Tiền Đồng", 1}},
	},
}
-----------RESET DO HOANG KIM LOAI 2-------------------------
tbConfig[74] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 74,
	szMessageType = "CreateDialog",
	szName = "Bấm vào Chưởng Tảo Địa Tăng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam ={"<npc>Sau Khi trùng luyện thuộc tính sẽ thay đổi và thời hạn đồ Hoàng Kim được reset lại ban đầu ngươi có muốn thử không?"},
	tbCondition = 
	{
	},
	tbActition = 
	{	
		{"AddDialogOpt",	{"Reset Đồ Hoàng Kim Theo Cách 1",108} },	
--		{"AddDialogOpt",	{"Ta muốn đổi Mặt Nạ",17} },
		{"AddDialogOpt",	{"Reset Đồ Hoàng Kim Theo Cách 2",109} },	
--		{"AddDialogOpt",	{"Ta muốn đổi Bảo Rương Nhu Tình",6} },		
--		{"AddDialogOpt",	{"Ta muốn đổi Bảo Rương Hiệp Cốt",7} },		
--		{"AddDialogOpt",	{"Ta muốn đổi Bảo Rương Vinh Diệu",8} },
--		{"AddDialogOpt",	{"Ta muốn đổi Bảo Bảo Rương Vô Danh",9} },			
	},
}
tbConfig[75] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 75,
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
		{"AddDialogOpt",	{"Mộng Long Chính Hồng Tăng Mão",76} },
		{"AddDialogOpt",	{"Phục Ma Phổ Độ Tăng Hài",77} },
		{"AddDialogOpt",	{"Tứ Không Nhuyễn Bì Hộ Uyển",78} },

	},
}
tbConfig[76] = --一个细节
{
	nId = 76,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Mộng Long Chính Hồng Tăng Mão",{tbProp={0,1},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20}},
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},200} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,1},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[77] = --一个细节
{
	nId = 77,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Phục Ma Phổ Độ Tăng Hài",{tbProp={0,10},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},200} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,10},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[78] = --一个细节
{
	nId = 78,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tứ Không Nhuyễn Bì Hộ Uyển",{tbProp={0,14},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},200} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,14},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[79] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 79,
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
		{"AddDialogOpt",	{" Kế Nghiệp Chu Tước Lăng Vân Ngoa",80} },
		{"AddDialogOpt",	{" Ngự Long Tấn Phong Hộ yển",81} },
		{"AddDialogOpt",	{" Hám Thiên Thừa Long Chiến Ngoa",82} },
			
	},
}

tbConfig[80] = --一个细节
{
	nId = 80,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Kế Nghiệp Chu Tước Lăng Vân Ngoa",{tbProp={0,25},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},200} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,25},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}

tbConfig[81] = --一个细节
{
	nId = 81,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Ngự Long Tấn Phong Hộ yển",{tbProp={0,29},},1} },
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},200} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,29},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[82] = --一个细节
{
	nId = 82,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Hám Thiên Thừa Long Chiến Ngoa",{tbProp={0,20},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},200} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,20},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}

tbConfig[83] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 83,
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
		{"AddDialogOpt",	{" Vô Gian Cầm Vận Hộ Uyển",84} },
		{"AddDialogOpt",	{" Vô Ma Hồng Truy Nhuyễn Tháp Hài",85} },
			
	},
}
tbConfig[84] = --一个细节
{
	nId = 84,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Vô Gian Cầm Vận Hộ Uyển",{tbProp={0,34},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},200} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,34},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[85] = --一个细节
{
	nId = 85,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Vô Ma Hồng Truy Nhuyễn Tháp Hài",{tbProp={0,40},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},200} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,40},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[86] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 86,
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
		{"AddDialogOpt",	{" Tê Hoàng Băng Tung Cẩm uyển",87} },
		{"AddDialogOpt",	{" Bích Hải Hồng Linh Kim Ti đái",88} },
			
	},
}
tbConfig[87] = --一个细节
{
	nId = 87,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tê Hoàng Băng Tung Cẩm uyển",{tbProp={0,49},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},200} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,49},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[88] = --一个细节
{
	nId = 88,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Bích Hải Hồng Linh Kim Ti đái",{tbProp={0,53},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},200} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,53},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[89] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 89,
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
		{"AddDialogOpt",	{" U Lung Xích Yết Mật trang",90} },
		{"AddDialogOpt",	{" Minh ảo U Độc ám Y",91} },
			
	},
}

tbConfig[90] = --一个细节
{
	nId = 90,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"U Lung Xích Yết Mật trang",{tbProp={0,57},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },	
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},200} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,57},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}

tbConfig[91] = --一个细节
{
	nId = 91,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Minh ảo U Độc ám Y",{tbProp={0,62},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },	
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},200} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,62},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[92] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 92,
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
		{"AddDialogOpt",	{"Băng Hàn Huyền Y Thúc Giáp",93} },
		{"AddDialogOpt",	{"Thiên Quang Song Bạo Hàn Thiết Trạc",94} },
		{"AddDialogOpt",	{"Sâm Hoang Tinh Vẫn Phi Lý",95} },		
			
	},
}
tbConfig[93] = --一个细节
{
	nId = 93,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Băng Hàn Huyền Y Thúc Giáp",{tbProp={0,72},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},200} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,72},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[94] = --一个细节
{
	nId = 94,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Thiên Quang Song Bạo Hàn Thiết Trạc",{tbProp={0,79},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},200} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,79},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[95] = --一个细节
{
	nId = 95,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Sâm Hoang Tinh Vẫn Phi Lý",{tbProp={0,85},},1} },
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},200} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,85},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}

tbConfig[96] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 96,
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
		{"AddDialogOpt",	{"Đồng Cừu Phi Long Đầu Hoàn",97} },
		{"AddDialogOpt",	{"Địch Khái Triền Mãng Yêu Đái",98} },	
			
	},
}
tbConfig[97] = --一个细节
{
	nId = 97,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Đồng Cừu Phi Long Đầu Hoàn",{tbProp={0,91},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},200} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,91},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}

tbConfig[98] = --一个细节
{
	nId = 98,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Địch Khái Triền Mãng yêu đái",{tbProp={0,98},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},200} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,98},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[99] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 99,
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
		{"AddDialogOpt",	{"Ma Sát Cử Hỏa Liêu Thiên uyển",100} },
		{"AddDialogOpt",	{"Ma Thị Huyết Ngọc Thất Sát Bội",101} },	
			
	},
}
tbConfig[100] = --一个细节
{
	nId = 100,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Ma Sát Cử Hỏa Liêu Thiên uyển",{tbProp={0,104},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },	
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},200} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,104},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[101] = --一个细节
{
	nId = 101,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Ma Thị Huyết Ngọc Thất Sát Bội",{tbProp={0,114},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},200} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,114},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[102] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 102,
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
		{"AddDialogOpt",	{"Lăng Nhạc Vô Cực Huyền Ngọc Bội",103} },
		{"AddDialogOpt",	{"Cập Phong Thúy Ngọc Huyền Hoàng Bội",104} },	
			
	},
}
tbConfig[103] = --一个细节
{
	nId = 103,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lăng Nhạc Vô Cực Huyền Ngọc Bội",{tbProp={0,119},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},200} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,119},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[104] = --一个细节
{
	nId = 104,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Cập Phong Thúy Ngọc Huyền Hoàng Bội",{tbProp={0,124},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },	
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},200} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,124},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[105] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 105,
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
		{"AddDialogOpt",	{"Sương Tinh Thiên Tinh Băng Tinh thủ",106} },
		{"AddDialogOpt",	{"Lôi Khung Linh Ngọc Uẩn Lôi",107} },	
			
	},
}
tbConfig[106] = --一个细节
{
	nId = 106,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Sương Tinh Thiên Tinh Băng Tinh thủ",{tbProp={0,129},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},200} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,129},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[107] = --一个细节
{
	nId = 107,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lôi Khung Linh Ngọc Uẩn Lôi",{tbProp={0,134},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},20} },
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},200} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,134},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}

tbConfig[108] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 108,
	szMessageType = "CreateDialog",
	szName = "Bấm vào Chưởng Tảo Địa Tăng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam ={"<npc>Sau khi trùng luyện thuộc tính trang bị sẽ thay đổi và thời hạn đồ sẽ được Reset lại trạng thái ban đầu ngươi có muốn thử không."},
	tbCondition = 
	{
	},
	tbActition = 
	{	
		{"AddDialogOpt",	{"Ta muốn Reset thời hạn Trang Bị Thiếu Lâm",75} },
		{"AddDialogOpt",	{"Ta muốn Reset thời hạn Trang Bị Thiên Vương",79} },
		{"AddDialogOpt",	{"Ta muốn Reset thời hạn Trang Bị Nga My",83} },
		{"AddDialogOpt",	{"Ta muốn Reset thời hạn Trang Bị Thúy Yên",86} },
		{"AddDialogOpt",	{"Ta muốn Reset thời hạn Trang Bị Ngũ Độc",89} },
		{"AddDialogOpt",	{"Ta muốn Reset thời hạn Trang Bị Đường Môn",92} },
		{"AddDialogOpt",	{"Ta muốn Reset thời hạn Trang Bị Cái Bang",96} },
		{"AddDialogOpt",	{"Ta muốn Reset thời hạn Trang Bị Thiên Nhẫn",99} },
		{"AddDialogOpt",	{"Ta muốn Reset thời hạn Trang Bị Võ Đang",102} },
		{"AddDialogOpt",	{"Ta muốn Reset thời hạn Trang Bị Côn Lôn",105} },
		
	},
}
tbConfig[109] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 109,
	szMessageType = "CreateDialog",
	szName = "Bấm vào Chưởng Tảo Địa Tăng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam ={"<npc>Sau khi trùng luyện thuộc tính trang bị sẽ thay đổi và thời hạn đồ sẽ được Reset lại trạng thái ban đầu ngươi có muốn thử không."},
	tbCondition = 
	{
	},
	tbActition = 
	{	
		{"AddDialogOpt",	{"Ta muốn Reset thời hạn Trang Bị Thiếu Lâm",110} },
		{"AddDialogOpt",	{"Ta muốn Reset thời hạn Trang Bị Thiên Vương",114} },
		{"AddDialogOpt",	{"Ta muốn Reset thời hạn Trang Bị Nga My",118} },
		{"AddDialogOpt",	{"Ta muốn Reset thời hạn Trang Bị Thúy Yên",121} },
		{"AddDialogOpt",	{"Ta muốn Reset thời hạn Trang Bị Ngũ Độc",124} },
		{"AddDialogOpt",	{"Ta muốn Reset thời hạn Trang Bị Đường Môn",127} },
		{"AddDialogOpt",	{"Ta muốn Reset thời hạn Trang Bị Cái Bang",131} },
		{"AddDialogOpt",	{"Ta muốn Reset thời hạn Trang Bị Thiên Nhẫn",134} },
		{"AddDialogOpt",	{"Ta muốn Reset thời hạn Trang Bị Võ Đang",137} },
		{"AddDialogOpt",	{"Ta muốn Reset thời hạn Trang Bị Côn Lôn",140} },	
		
	},
}
-----------RESET DO HOANG KIM LOAI 2-------------------------

tbConfig[110] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 110,
	szMessageType = "CreateDialog",
	szName = "Bấm vào Chưởng Tảo Địa Tăng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam ={"<npc>Sau khi trùng luyện thuộc tính trang bị sẽ thay đổi và thời hạn đồ sẽ được Reset lại trạng thái ban đầu ngươi có muốn thử không?"},
	tbCondition = 
	{
	},
	tbActition = 
	{	
		{"AddDialogOpt",	{"Mộng Long Chính Hồng Tăng Mão",111} },
		{"AddDialogOpt",	{"Phục Ma Phổ Độ Tăng Hài",112} },
		{"AddDialogOpt",	{"Tứ Không Nhuyễn Bì Hộ Uyển",113} },

	},
}
tbConfig[111] = --一个细节
{
	nId = 111,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Mộng Long Chính Hồng Tăng Mão",{tbProp={0,1},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},100}},
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,1},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[112] = --一个细节
{
	nId = 112,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Phục Ma Phổ Độ Tăng Hài",{tbProp={0,10},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},100}},
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,10},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[113] = --一个细节
{
	nId = 113,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tứ Không Nhuyễn Bì Hộ Uyển",{tbProp={0,14},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},100}},
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,14},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[114] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 114,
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
		{"AddDialogOpt",	{" Kế Nghiệp Chu Tước Lăng Vân Ngoa",115} },
		{"AddDialogOpt",	{" Ngự Long Tấn Phong Hộ yển",116} },
		{"AddDialogOpt",	{" Hám Thiên Thừa Long Chiến Ngoa",117} },
			
	},
}

tbConfig[115] = --一个细节
{
	nId = 115,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Kế Nghiệp Chu Tước Lăng Vân Ngoa",{tbProp={0,25},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},100}},
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,25},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}

tbConfig[116] = --一个细节
{
	nId = 116,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Ngự Long Tấn Phong Hộ yển",{tbProp={0,29},},1} },
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},100}},
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,29},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[117] = --一个细节
{
	nId = 117,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Hám Thiên Thừa Long Chiến Ngoa",{tbProp={0,20},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},100}},
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,20},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}

tbConfig[118] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 118,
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
		{"AddDialogOpt",	{" Vô Gian Cầm Vận Hộ Uyển",119} },
		{"AddDialogOpt",	{" Vô Ma Hồng Truy Nhuyễn Tháp Hài",120} },
			
	},
}
tbConfig[119] = --一个细节
{
	nId = 119,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Vô Gian Cầm Vận Hộ Uyển",{tbProp={0,34},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},100}},
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,34},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[120] = --一个细节
{
	nId = 120,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Vô Ma Hồng Truy Nhuyễn Tháp Hài",{tbProp={0,40},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},100}},
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,40},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[121] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 121,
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
		{"AddDialogOpt",	{" Tê Hoàng Băng Tung Cẩm uyển",122} },
		{"AddDialogOpt",	{" Bích Hải Hồng Linh Kim Ti đái",123} },
			
	},
}
tbConfig[122] = --一个细节
{
	nId = 122,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Tê Hoàng Băng Tung Cẩm uyển",{tbProp={0,49},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},100}},
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,49},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[123] = --一个细节
{
	nId = 123,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Bích Hải Hồng Linh Kim Ti đái",{tbProp={0,53},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},100}},
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,53},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[124] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 124,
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
		{"AddDialogOpt",	{" U Lung Xích Yết Mật trang",125} },
		{"AddDialogOpt",	{" Minh ảo U Độc ám Y",126} },
			
	},
}

tbConfig[125] = --一个细节
{
	nId = 125,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"U Lung Xích Yết Mật trang",{tbProp={0,57},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},100}},	
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,57},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}

tbConfig[126] = --一个细节
{
	nId = 126,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Minh ảo U Độc ám Y",{tbProp={0,62},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},100}},	
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,62},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[127] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 127,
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
		{"AddDialogOpt",	{"Băng Hàn Huyền Y Thúc Giáp",128} },
		{"AddDialogOpt",	{"Thiên Quang Song Bạo Hàn Thiết Trạc",129} },
		{"AddDialogOpt",	{"Sâm Hoang Tinh Vẫn Phi Lý",130} },		
			
	},
}
tbConfig[128] = --一个细节
{
	nId = 128,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Băng Hàn Huyền Y Thúc Giáp",{tbProp={0,72},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},100}},
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,72},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[129] = --一个细节
{
	nId = 129,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Thiên Quang Song Bạo Hàn Thiết Trạc",{tbProp={0,79},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},100}},
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,79},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[130] = --一个细节
{
	nId = 130,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Sâm Hoang Tinh Vẫn Phi Lý",{tbProp={0,85},},1} },
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},100}},
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,85},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}

tbConfig[131] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 131,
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
		{"AddDialogOpt",	{"Đồng Cừu Phi Long Đầu Hoàn",132} },
		{"AddDialogOpt",	{"Địch Khái Triền Mãng Yêu Đái",133} },	
			
	},
}
tbConfig[132] = --一个细节
{
	nId = 132,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Đồng Cừu Phi Long Đầu Hoàn",{tbProp={0,91},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},100}},
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,91},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}

tbConfig[133] = --一个细节
{
	nId = 133,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Địch Khái Triền Mãng yêu đái",{tbProp={0,98},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},100}},
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,98},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[134] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 134,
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
		{"AddDialogOpt",	{"Ma Sát Cử Hỏa Liêu Thiên uyển",135} },
		{"AddDialogOpt",	{"Ma Thị Huyết Ngọc Thất Sát Bội",136} },	
			
	},
}
tbConfig[135] = --一个细节
{
	nId = 135,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Ma Sát Cử Hỏa Liêu Thiên uyển",{tbProp={0,104},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},100}},	
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,104},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[136] = --一个细节
{
	nId = 136,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Ma Thị Huyết Ngọc Thất Sát Bội",{tbProp={0,114},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},100}},
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,114},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[137] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 137,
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
		{"AddDialogOpt",	{"Lăng Nhạc Vô Cực Huyền Ngọc Bội",138} },
		{"AddDialogOpt",	{"Cập Phong Thúy Ngọc Huyền Hoàng Bội",139} },	
			
	},
}
tbConfig[138] = --一个细节
{
	nId = 138,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lăng Nhạc Vô Cực Huyền Ngọc Bội",{tbProp={0,119},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},100}},
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,119},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[139] = --一个细节
{
	nId = 139,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Cập Phong Thúy Ngọc Huyền Hoàng Bội",{tbProp={0,124},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},100}},	
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,124},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[140] = --Đối thoại Chưởng Đăng Cung Nữ
{
	nId = 140,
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
		{"AddDialogOpt",	{"Sương Tinh Thiên Tinh Băng Tinh thủ",141} },
		{"AddDialogOpt",	{"Lôi Khung Linh Ngọc Uẩn Lôi",142} },	
			
	},
}
tbConfig[141] = --一个细节
{
	nId = 141,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Sương Tinh Thiên Tinh Băng Tinh thủ",{tbProp={0,129},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},100}},
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,129},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}
tbConfig[142] = --一个细节
{
	nId = 142,
	szMessageType = "CreateCompose",
	szName = "Trùng Luyện Đồ Hoàng Kim Môn Phái",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Trùng Luyện Đồ Hoàng Kim Môn Phái",0,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lôi Khung Linh Ngọc Uẩn Lôi",{tbProp={0,134},},1} },	
		{"AddOneMaterial",	{"Lệnh Bài Vượt ải",{tbProp={6,1,4655,1,0,0},},100}},
		{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0,0},},100} },		
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,134},nQuality=1,nExpiredTime=43200, tbParam={60}},1,"[Trùng Luyện Trang Bị Hoàng Kim Môn Phái]"} },
		
	},
}