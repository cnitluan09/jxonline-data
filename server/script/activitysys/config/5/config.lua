

-------局部变量定义 开始---------
local fn		= function(nItemIndex) local szMsg=format("Chúc mừng cao thủ %s đã nhận được %s",GetName(),GetItemName(nItemIndex)) AddGlobalNews(szMsg) Msg2SubWorld(szMsg) end
-------局部变量定义 结束---------

tbConfig = {}
tbConfig[1] = --一个细节
{
	nId = 1,
	szMessageType = "CreateDialog",
	szName = "Đổi hoàn mỹ hồng ảnh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Các hạ muốn đổi loại trang bị nào?"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Đổi [Hoàn mỹ] Hồng ảnh hồng tụ chiêu",2} },
		{"AddDialogOpt",	{"Đổi [Hoàn mỹ] Hồng ảnh qua kiếm tây phương",3} },
		{"AddDialogOpt",	{"Đổi [Hoàn mỹ] Hồng ảnh thẩm viên uyển",4} },
		{"AddDialogOpt",	{"Ta muốn đổi [Hoàn Mỹ] Hồng ảnh Mục Túc",5} },
	},
}
tbConfig[2] = --一个细节
{
	nId = 2,
	szMessageType = "CreateCompose",
	szName = "Đổi [Hoàn mỹ] Hồng ảnh hồng tụ chiêu",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"[Hoàn Mỹ] Hồng ảnh Hồng Tụ Chiêu",0,0,0,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Hoàn Mỹ Kim Bài",{tbProp={6,1,2129,1,0,0},},50} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,437},nQuality=1,},1,"MidAutumn,Exchange"} },
	},
}
tbConfig[3] = --一个细节
{
	nId = 3,
	szMessageType = "CreateCompose",
	szName = "Đổi [Hoàn mỹ] Hồng ảnh qua kiếm tây phương",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"[Hoàn Mỹ] Hồng ảnh Kiếm Qua Tây Phương",0,0,0,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Hoàn Mỹ Kim Bài",{tbProp={6,1,2129,1,0,0},},50} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,435},nQuality=1,},1,"MidAutumn,Exchange"} },
	},
}
tbConfig[4] = --一个细节
{
	nId = 4,
	szMessageType = "CreateCompose",
	szName = "Đổi [Hoàn mỹ] Hồng ảnh thẩm viên uyển",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"[Hoàn Mỹ] Hồng ảnh Trầm Viên Vãn Túy",0,0,0,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Hoàn Mỹ Kim Bài",{tbProp={6,1,2129,1,0,0},},50} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,434},nQuality=1,},1,"MidAutumn,Exchange"} },
	},
}
tbConfig[5] = --一个细节
{
	nId = 5,
	szMessageType = "CreateCompose",
	szName = "Ta muốn đổi [Hoàn Mỹ] Hồng ảnh Mục Túc",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"[Hoàn Mỹ] Hồng ảnh Mục Túc Tương Vong",0,0,0,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Hoàn Mỹ Kim Bài",{tbProp={6,1,2129,1,0,0},},50} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,436},nQuality=1,},1,"MidAutumn,Exchange"} },
	},
}
tbConfig[6] = --一个细节
{
	nId = 6,
	szMessageType = "nil",
	szName = "Đổi kim bài thành trang bị hoàng kim",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ex_goldequp_coin",	{nil} },
	},
}
tbConfig[7] = --一个细节
{
	nId = 7,
	szMessageType = "CreateDialog",
	szName = "Đổi cực phẩm hồng ảnh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Các hạ muốn đổi loại trang bị nào?"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Ta muốn đổi [Cực phẩm] Hồng ảnh Hồng Tụ Chiêu",8} },
		{"AddDialogOpt",	{"Ta muốn đổi [Cực phẩm] Hồng ảnh Kiếm Qua Tây Phương",9} },
		{"AddDialogOpt",	{"Ta muốn đổi [Cực phẩm] Hồng ảnh Trầm Viên Vãn Túy",10} },
		{"AddDialogOpt",	{"Ta muốn đổi [Cực phẩm] Hồng ảnh Mục Túc Tương Vong",11} },
	},
}
tbConfig[8] = --一个细节
{
	nId = 8,
	szMessageType = "CreateCompose",
	szName = "Ta muốn đổi [Cực phẩm] Hồng ảnh Hồng Tụ Chiêu",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"[Cực phẩm] Hồng ảnh Hồng Tụ Chiêu",0,0,0,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Hoàn Mỹ Kim Bài",{tbProp={6,1,2129,1,0,0},},50} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,535},nQuality=1,CallBack=fn},1,"duihuan_jipinhongyin"} },
	},
}
tbConfig[9] = --一个细节
{
	nId = 9,
	szMessageType = "CreateCompose",
	szName = "Ta muốn đổi [Cực phẩm] Hồng ảnh Kiếm Qua Tây Phương",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"[Cực phẩm]Hồng ảnh Kiếm Qua Tây Phương",0,0,0,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Hoàn Mỹ Kim Bài",{tbProp={6,1,2129,1,0,0},},50} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,533},nQuality=1,CallBack=fn},1,"duihuan_jipinhongyin"} },
	},
}
tbConfig[10] = --一个细节
{
	nId = 10,
	szMessageType = "CreateCompose",
	szName = "Ta muốn đổi [Cực phẩm] Hồng ảnh Trầm Viên Vãn Túy",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"[Cực phẩm] Hồng ảnh Trầm Viên Vãn Túy",0,0,0,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Hoàn Mỹ Kim Bài",{tbProp={6,1,2129,1,0,0},},50} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,532},nQuality=1,CallBack=fn,},1,"duihuan_jipinhongyin"} },
	},
}
tbConfig[11] = --一个细节
{
	nId = 11,
	szMessageType = "CreateCompose",
	szName = "Ta muốn đổi [Cực phẩm] Hồng ảnh Mục Túc Tương Vong",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"[Cực phẩm] Hồng ảnh Mục Túc Tương Vong",0,0,0,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Hoàn Mỹ Kim Bài",{tbProp={6,1,2129,1,0,0},},50} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={0,534},nQuality=1,CallBack=fn,},1,"duihuan_jipinhongyin"} },
	},
}
tbConfig[12] = --一个细节
{
	nId = 12,
	szMessageType = "ClickNpc",
	szName = "Bấm vào Lễ Quan",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Lễ Quan"},
	tbCondition = 
	{
		{"NpcFunLib:IsInCity",	{nil} },
	},
	tbActition = 
	{
--Change request 04/06/2011, đóng chế tạo trang bị bạch kim - Modified by DinhHQ - 20110605
--		{"AddDialogOpt",	{"Đổi kim bài thành trang bị hoàng kim",6} },
--		{"AddDialogOpt",	{"Đổi cực phẩm hồng ảnh",7} },
--		{"AddDialogOpt",	{"Đổi hoàn mỹ hồng ảnh",1} },
--		{"AddDialogOpt",	{"Đổi kim bài trang bị hoàng kim (tiếp theo)",13} },
	},
}
tbConfig[13] = --一个细节
{
	nId = 13,
	szMessageType = "nil",
	szName = "Đổi kim bài trang bị hoàng kim (tiếp theo)",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ex_goldequp_coin_2",	{nil} },
	},
}
