tbConfig = {}
tbConfig[1] = --一个细节
{
	nId = 1,
	szMessageType = "ClickNpc",
	szName = "Bấm vào long nhi",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Lễ Quan"},
	tbCondition = 
	{
		--{"ThisActivity:IsOpen",	{nil} },
	},
	tbActition = 
	{
		--{"AddDialogOpt",	{"Ta muốn đổi phi phong",2} },
	},
}
tbConfig[2] = --一个细节
{
	nId = 2,
	szMessageType = "CreateDialog",
	szName = "Ta muốn đổi phi phong",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Chỉ có đại hiệp danh tiếng lẫy lừng, mới xứng đáng nhận được phi phong tuyệt đẹp của ta, đại hiệp ngài muốn chon loại nào?"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Phi phong Lăng Vân",4} },
		{"AddDialogOpt",	{"Phi phong Tuyệt Thế",5} },
		{"AddDialogOpt",	{"Phi phong Phá Quân",6} },
		{"AddDialogOpt",	{"Phi phong Ngạo Tuyết",10} },
		{"AddDialogOpt",	{"Phi phong Kinh Lôi",11} },
		{"AddDialogOpt",	{"Trang kế ",3} },
	},
}
tbConfig[3] = --一个细节
{
	nId = 3,
	szMessageType = "CreateDialog",
	szName = "Ta muốn đổi phi phong",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Chỉ có đại hiệp danh tiếng lẫy lừng, mới xứng đáng nhận được phi phong tuyệt đẹp của ta, đại hiệp ngài muốn chon loại nào?"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Phi phong Ngự Phong",12} },
		{"AddDialogOpt",	{"Trang trước",2} },
	},
}
tbConfig[4] = --一个细节
{
	nId = 4,
	szMessageType = "CreateCompose",
	szName = "Phi phong Lăng Vân",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Phi phong Lăng Vân",0,1,1,1},
	tbCondition = 
	{
		{"ThisActivity:CheckFortuneRank",	{1} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"default"} },
		{"AddOneMaterial",	{"Tinh lực",{nCount=1,pGetCount=function () return GetEnergy() end,pConsume=function (self, nConsumeCount) return ReduceEnergy(nConsumeCount) end,},66} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nQuality=1,tbProp={0,3465},nBindState = -2,nExpiredTime=10080,},1,"Mua phi phong"} },
	},
}
tbConfig[5] = --一个细节
{
	nId = 5,
	szMessageType = "CreateCompose",
	szName = "Phi phong Tuyệt Thế",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Phi phong Tuyệt Thế",0,1,1,1},
	tbCondition = 
	{
		{"ThisActivity:CheckFortuneRank",	{2} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"default"} },
		{"AddOneMaterial",	{"Tinh lực",{nCount=1,pGetCount=function () return GetEnergy() end,pConsume=function (self, nConsumeCount) return ReduceEnergy(nConsumeCount) end,},462} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nQuality=1,tbProp={0,3466},nBindState = -2,nExpiredTime=10080,},1,"Mua phi phong"} },
	},
}
tbConfig[6] = --一个细节
{
	nId = 6,
	szMessageType = "CreateCompose",
	szName = "Phi phong Phá Quân",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Phi phong Phá Quân",0,1,1,1},
	tbCondition = 
	{
		{"ThisActivity:CheckFortuneRank",	{3} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"default"} },
		{"AddOneMaterial",	{"Tinh lực",{nCount=1,pGetCount=function () return GetEnergy() end,pConsume=function (self, nConsumeCount) return ReduceEnergy(nConsumeCount) end,},1386} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nQuality=1,tbProp={0,3467},nBindState = -2,nExpiredTime=10080,},1,"Mua phi phong"} },
	},
}
tbConfig[7] = --一个细节
{
	nId = 7,
	szMessageType = "CreateCompose",
	szName = "Phi phong Ngao tuyết (Dịch chuyển tức thời)",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Phi phong Ngao tuyết (Dịch chuyển tức thời)",0,1,1,1},
	tbCondition = 
	{
		{"ThisActivity:CheckFortuneRank",	{4} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"default"} },
		{"AddOneMaterial",	{"Tinh lực",{nCount=1,pGetCount=function () return GetEnergy() end,pConsume=function (self, nConsumeCount) return ReduceEnergy(nConsumeCount) end,},2310} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nQuality=1,tbProp={0,3468},nBindState = -2,nExpiredTime=10080,},1,"Mua phi phong"} },
	},
}
tbConfig[8] = --一个细节
{
	nId = 8,
	szMessageType = "CreateCompose",
	szName = "Phi phong Kinh Lôi (Dịch chuyển tức thời)",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Phi phong Kinh Lôi (Dịch chuyển tức thời)",0,1,1,1},
	tbCondition = 
	{
		{"ThisActivity:CheckFortuneRank",	{5} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"default"} },
		{"AddOneMaterial",	{"Tinh lực",{nCount=1,pGetCount=function () return GetEnergy() end,pConsume=function (self, nConsumeCount) return ReduceEnergy(nConsumeCount) end,},3234} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nQuality=1,tbProp={0,3470},nBindState = -2,nExpiredTime=10080,},1,"Mua phi phong"} },
	},
}
tbConfig[9] = --一个细节
{
	nId = 9,
	szMessageType = "CreateCompose",
	szName = "Phi phong Ngự Phong (Dịch chuyển tức thời )",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Phi phong Ngự Phong (Dịch chuyển tức thời )",0,1,1,1},
	tbCondition = 
	{
		{"ThisActivity:CheckFortuneRank",	{6} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"default"} },
		{"AddOneMaterial",	{"Tinh lực",{nCount=1,pGetCount=function () return GetEnergy() end,pConsume=function (self, nConsumeCount) return ReduceEnergy(nConsumeCount) end,},4620} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nQuality=1,tbProp={0,3473},nBindState = -2,nExpiredTime=10080,},1,"Mua phi phong"} },
	},
}
tbConfig[10] = --一个细节
{
	nId = 10,
	szMessageType = "CreateDialog",
	szName = "Phi phong Ngạo Tuyết",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc><color=yellow>Phi phong Ngạo Tuyết <color> có mấy loại dưới đây , đại hiệp ngài muốn chọn loại nào?"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Phi phong Ngao tuyết (Dịch chuyển tức thời)",7} },
		{"AddDialogOpt",	{"Phi phong Ngạo Tuyết (Xác suất hóa giải sát thương)",13} },
	},
}
tbConfig[11] = --一个细节
{
	nId = 11,
	szMessageType = "CreateDialog",
	szName = "Phi phong Kinh Lôi",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc><color=yellow>Phi phong Kinh Lôi <color>có mấy loại dưới đay, đại hiệp ngài muốn chọn loại nào?"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Phi phong Kinh Lôi (Dịch chuyển tức thời)",8} },
		{"AddDialogOpt",	{"Phi phong Kinh Lôi (Xác suất hóa giải sát thương)",14} },
		{"AddDialogOpt",	{"Phi phong Kinh Lôi ( Trọng kích )",15} },
	},
}
tbConfig[12] = --一个细节
{
	nId = 12,
	szMessageType = "CreateDialog",
	szName = "Phi phong Ngự Phong",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc><color=yellow>Phi phong Ngự Phong<color> có mấy loại dưới đây, đại hiệp ngài muốn chọn loại nào?"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Phi phong Ngự Phong (Dịch chuyển tức thời )",9} },
		{"AddDialogOpt",	{"Phi phong Ngự Phong (Xác suất hóa giải sát thương)",16} },
		{"AddDialogOpt",	{"Phi phong Ngự Phong (Trọng kích)",17} },
	},
}
tbConfig[13] = --一个细节
{
	nId = 13,
	szMessageType = "CreateCompose",
	szName = "Phi phong Ngạo Tuyết (Xác suất hóa giải sát thương)",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Phi phong Ngạo Tuyết (Xác suất hóa giải sát thương)",0,1,1,1},
	tbCondition = 
	{
		{"ThisActivity:CheckFortuneRank",	{4} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"default"} },
		{"AddOneMaterial",	{"Tinh lực",{nCount=1,pGetCount=function () return GetEnergy() end,pConsume=function (self, nConsumeCount) return ReduceEnergy(nConsumeCount) end,},2310} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nQuality=1,tbProp={0,3469},nBindState = -2,nExpiredTime=10080,},1,"Mua phi phong"} },
	},
}
tbConfig[14] = --一个细节
{
	nId = 14,
	szMessageType = "CreateCompose",
	szName = "Phi phong Kinh Lôi (Xác suất hóa giải sát thương)",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Phi phong Kinh Lôi (Xác suất hóa giải sát thương)",0,1,1,1},
	tbCondition = 
	{
		{"ThisActivity:CheckFortuneRank",	{5} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"default"} },
		{"AddOneMaterial",	{"Tinh lực",{nCount=1,pGetCount=function () return GetEnergy() end,pConsume=function (self, nConsumeCount) return ReduceEnergy(nConsumeCount) end,},3234} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nQuality=1,tbProp={0,3471},nBindState = -2,nExpiredTime=10080,},1,"Mua phi phong"} },
	},
}
tbConfig[15] = --一个细节
{
	nId = 15,
	szMessageType = "CreateCompose",
	szName = "Phi phong Kinh Lôi ( Trọng kích )",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Phi phong Kinh Lôi ( Trọng kích )",0,1,1,1},
	tbCondition = 
	{
		{"ThisActivity:CheckFortuneRank",	{5} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"default"} },
		{"AddOneMaterial",	{"Tinh lực",{nCount=1,pGetCount=function () return GetEnergy() end,pConsume=function (self, nConsumeCount) return ReduceEnergy(nConsumeCount) end,},3234} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nQuality=1,tbProp={0,3472},nBindState = -2,nExpiredTime=10080,},1,"Mua phi phong"} },
	},
}
tbConfig[16] = --一个细节
{
	nId = 16,
	szMessageType = "CreateCompose",
	szName = "Phi phong Ngự Phong (Xác suất hóa giải sát thương)",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Phi phong Ngự Phong (Xác suất hóa giải sát thương)",0,1,1,1},
	tbCondition = 
	{
		{"ThisActivity:CheckFortuneRank",	{6} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"default"} },
		{"AddOneMaterial",	{"Tinh lực",{nCount=1,pGetCount=function () return GetEnergy() end,pConsume=function (self, nConsumeCount) return ReduceEnergy(nConsumeCount) end,},4620} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nQuality=1,tbProp={0,3474},nBindState = -2,nExpiredTime=10080,},1,"Mua phi phong"} },
	},
}
tbConfig[17] = --一个细节
{
	nId = 17,
	szMessageType = "CreateCompose",
	szName = "Phi phong Ngự Phong (Trọng kích)",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Phi phong Ngự Phong (Trọng kích)",0,1,1,1},
	tbCondition = 
	{
		{"ThisActivity:CheckFortuneRank",	{6} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"default"} },
		{"AddOneMaterial",	{"Tinh lực",{nCount=1,pGetCount=function () return GetEnergy() end,pConsume=function (self, nConsumeCount) return ReduceEnergy(nConsumeCount) end,},4620} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nQuality=1,tbProp={0,3475},nBindState = -2,nExpiredTime=10080,},1,"Mua phi phong"} },
	},
}
