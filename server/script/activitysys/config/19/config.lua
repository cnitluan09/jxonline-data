Include("\\script\\activitysys\\config\\19\\variables.lua")
tbConfig = {}
tbConfig[1] = --一个细节
{
	nId = 1,
	szMessageType = "ClickNpc",
	szName = "Click Nguyệt Lão",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Nguyệt Hạ lão nhân"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Tơ Hồng Thiên Lý Nhân Duyên",3} },
	},
}
tbConfig[2] = --一个细节
{
	nId = 2,
	szMessageType = "ClickNpc",
	szName = "Bấm vào chưởng đăng cung nữ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Chưởng Đăng Cung Nữ"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Tơ Hồng Thiên Lý Nhân Duyên",4} },
	},
}
tbConfig[3] = --一个细节
{
	nId = 3,
	szMessageType = "CreateDialog",
	szName = "Tơ HồngThiên Lý Nhân Duyên của Nguyệt Lão",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Bách Niên Tu Đắc Đồng Thuyền Độ, Thiên Niên Tu Lai Cộng Chẩm Miên, Ta sử dụng Dây Hồng này để ràng buộc nhân duyên trên thế gian này"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"Đẳng cấp của Ngươi không đủ, không thể tham gia hoạt động",">="} },
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Giới thiệu hoạt động'Tơ Hồng Thiên Lý Nhân Duyên'",5} },
		{"AddDialogOpt",	{"Nhận 'Dây Hồng'",6} },
	},
}
tbConfig[4] = --一个细节
{
	nId = 4,
	szMessageType = "CreateDialog",
	szName = "Tơ Hồng Thiên Lý Nhân Duyên của Chưởng Đăng Cung Nữ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Hạt Giống Cây Hoa Hồng và Đậu Tương Tư ngươi chỉ đựoc nhận một trong 2 loại"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{150,"Đẳng cấp của Ngươi không đủ, không thể tham gia hoạt động",">="} },
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Giới thiệu hoạt động'Tơ Hồng Thiên Lý Nhân Duyên'",5} },
		{"AddDialogOpt",	{"Nhận Hạt Giống Hoa Hồng",7} },
		{"AddDialogOpt",	{"Nhận Đậu Tương Tư",8} },
	},
}
tbConfig[5] = --一个细节
{
	nId = 5,
	szMessageType = "CreateDialog",
	szName = "Giới Thiệu hoạt động Tơ Hồng Thiên Lý Nhân Duyên",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Vào lúc 0h/13/02/2011 đến 24h/23/02/2011, những hiệp sỹ có đẳng cáp 150 và 150 trở lên có thể mua Hạt Giống Cây Tình Nhân tại shop Tinh Lực, Hiệp sỹ ngươi có thể đem Hạt Giống Cây Tình Nhân trồng Cây Tình Nhân ở ngoài Thất Đại Thành Thị và Bát Đại Tân Thủ Thôn, khi Hạt Giống Cây Tình Nhân lớn lên trở thành Cây Tình Nhân, Hiệp Sỹ có thể thu hoạch Lễ Hộp Tình Nhân ở trên Cây Tình Nhân, mỗi ngày Hiệp Sỹ có thể đến chỗ của Nguyệt Hạ Lão Nhân để nhận một Dây Hồng, trên mỗi Dây Hồng đều có một Số Nhân Duyên , khi Ngươi nhận xong Dây Hồng thì có thể đến chỗ của Chưởng Đăng Cung Nữ nhận Đậu Tương Tư hoặc là Hạt Giống Hoa Hồng, mỗi ngày Hiệp Sỹ có  2 cơ hội nhận Hạt Giống Hoa Hồng hoặc Đậu Tương Tư, mỗi một cơ hội ngươi có thể lựa chọn nhận 1 Hạt Giống Hoa Hồng hoặc Đậu Tương Tư, nếu như trong ngày cơ hội nhận Hạt Giống Hoa Hồng hoặc Đậu Tương Tư của Ngươi chưa dùng hết , như vậy ngươi có thể tích lũy cơ hội nhận đến ngày hôm sau tiếp tục nhận, mỗi Hiệp Sỹ chỉ được tích lũy cơ hội nhận Hạt Giống Hoa Hồng hoặc Đậu Tương Tư tối đa là 6 lần, vượt quá 6 lần thì không thể tiếp tục tích lũy được nữa, vật phẩm Quỳnh Tương Ngọc Dịch tại shop Tinh Lực có thể giúp Ngươi tăng thêm một lần cơ hội nhận Hạt Giống Hoa Hồng hoặc Đậu Tương Tư, nhận và trồng Đậu Tương Tư không có hạn chế, nhận và trồng Hạt Giống Hoa Hồng yêu cầu phải thỏa mãn 1 trong hai điều kiện dưới đây.\n1. hai người chơi khác giới tính cùng tổ đội với nhau số Nhân Duyên trên Dây Hồng của 2 người chơi cùng tổ đội phải hợp thành đôi ( số cặp chẵn ). \n2.Phu thê 2 người tổ đội \nhiệp sỹ ngươi có thể cùng với người bạn khác giới của mình cùng nhau đến bên ngoài Thất Đại Thành Thị và Bát Đại Tân Thủ Thôn để trồng Hạt Giống Hoa Hồng, hai người khác giới tính cùng tổ đội sẽ cùng nhau chăm sóc Mầm Cây Hoa Hồng mà người kia trồng xuống, trong thời gian Mầm Cây Hoa Hồng lớn lên thành Cây Hoa Hồng Nở Đầy Hoa, Hiệp sỹ phải kịp thời tiến hành tưới nước, bón phân, bắt sâu, nhổ cỏ , việc mà ngươi bắt sâu tưới nước, nhổ cỏ, bón phân càng kịp thời nhanh chóng thì trên Cây Hoa Hồng cuối cùng được chăm sóc sẽ cho càng nhiều Lễ Hộp Hoa Hồng, khi Cây Hoa Hồng lớn lên thành Cây Hoa Hồng Nở Đầy Hoa, Ngươi có thể thu hoạch Lễ Hộp Hoa Hồng ở trên Cây Hoa Hồng của ngươi trồng, trồng Đậu Tương Tư không cần tổ đội , trồng Cây Tương Tư cũng phải tưới nước, bắt sâu, nhổ cỏ, bón phân, nếu việc Ngươi tưới nước, nhổ cỏ, bón phân, bắt sâu càng kịp thời đúng lúc thì phần thưởng nhận đựoc cuối cùng càng phong phú, sau khi Cây Tương Tư trưởng thành , Hiệp sỹ ngươi có thể thu hoạch Lễ Hộp Tương Tư với số lượng tương ứng."},
	tbCondition = 
	{
	},
	tbActition = 
	{
	},
}
tbConfig[6] = --一个细节
{
	nId = 6,
	szMessageType = "nil",
	szName = "Nhận Dây Hồng ở chỗ Nguyệt Lão",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"ThisActivity:CheckTaskDaily",	{GetHongXian,0,"Hôm nay ngươi đã nhận Dây Hồng rồi","=="} },
		{"ThisActivity:CheckHongXian",	{nil} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"Hành trang không đủ, không thể nhận đạo cụ"} },
	},
	tbActition = 
	{
		{"ThisActivity:GiveHongXian",	{nil} },
		{"ThisActivity:SetValentineRandNumber",	{ValentineNumber} },
		{"ThisActivity:AddTaskDaily",	{GetHongXian,1} },
	},
}
tbConfig[7] = --一个细节
{
	nId = 7,
	szMessageType = "CreateDialog",
	szName = "Nhận Hạt Giống Hoa Hồng ở chỗ Chưởng Đăng Cung Nữ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Đậu Tương Tư và Hạt Giống Cây Hoa Hồng tiểu hiệp ngươi chỉ được nhận 1 trong hai loại, tiểu hiệp nếu ngươi muốn nhận Hạt Giống Cây Hoa Hồng, cần phải thỏa mãn 1 trong 2 điều kiện dưới đây<enter>1. Hai người chơi khác giới tính tổ đội với nhau, Số Nhân Duyên của 2 người chơi cùng tổ đội phải là số chẵn ( số cặp chẵn )<enter>2. Phu thê 2 người tổ đội với nhau"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Ta muốn nhận Hạt Giống Hoa Hồng",9} },
		{"AddDialogOpt",	{"Để ta suy nghĩ kỹ lại xem",4} },
	},
}
tbConfig[8] = --一个细节
{
	nId = 8,
	szMessageType = "CreateDialog",
	szName = "Nhận Đậu Tương Tư ở chỗ Chưởng Đăng Cung Nữ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Đậu Tương Tư và Hạt Giống Cây Hoa Hồng tiểu hiệp ngươi chỉ có thể nhận 1 trong 2 loại này, tiểu hiệp ngươi chưa tìm được nhân duyên của mình ư, ngươi có thể nhận 1 Đậu Tương Tư ở chỗ của ta rồi đi trồng, chỉ có điều phần thưởng trồng Đậu Tương Tư không phong phú bằng trồng Cây Hoa Hồng, tiểu hiệp hay là ngươi nhanh chóng đi tìm nhân duyên của mình đi."},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Ta muốn nhận Đậu Tương Tư",10} },
		{"AddDialogOpt",	{"Để ta suy nghĩ kỹ lại xem",4} },
	},
}
tbConfig[9] = --一个细节
{
	nId = 9,
	szMessageType = "nil",
	szName = "Nhận Hạt Giống Hoa Hồng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"ThisActivity:CheckGetMeiGuiHuaZiCondition",	{nil} },
		{"ThisActivity:CheckValentineSeedTime",	{ValentineGetSeedTime,0,"Số lần nhận đã dùng hết",">",2,6,QJYY_ExGetSeedTime} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"Hành trang không đủ, không thể nhận đạo cụ"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2697,1,0,0},nBindState = -2,nExpiredTime=1440,},1,"Lễ Tình Nhân năm 2011, nhận được Hạt Giống Hoa Hồng"} },
		{"ThisActivity:SubSeedTime",	{ValentineGetSeedTime,QJYY_ExGetSeedTime} },
	},
}
tbConfig[10] = --一个细节
{
	nId = 10,
	szMessageType = "nil",
	szName = "Nhận Đậu Tương Tư",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"ThisActivity:CheckValentineSeedTime",	{ValentineGetSeedTime,0,"Số lần nhận đã dùng hết",">",2,6,QJYY_ExGetSeedTime} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"Hành trang không đủ, không thể nhận đạo cụ"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2698,1,0,0},nBindState = -2,nExpiredTime=1440,},1,"Lễ Tình Nhân năm 2011, nhận được Đậu Tương Tư"} },
		{"ThisActivity:SubSeedTime",	{ValentineGetSeedTime,QJYY_ExGetSeedTime} },
	},
}
tbConfig[11] = --一个细节
{
	nId = 11,
	szMessageType = "ItemScript",
	szName = "Sử dụng Quỳnh Tương Ngọc Diệp",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,2703,1,0,0},}},
	tbCondition = 
	{
		{"ThisActivity:CheckQJYYTime",	{nil} },
		{"PlayerFunLib:CheckTotalLevel",	{150,"Đẳng cấp của ngươi chưa đủ",">="} },
	},
	tbActition = 
	{
		{"ThisActivity:AddTask",	{QJYY_ExGetSeedTime,1} },
	},
}
tbConfig[12] = --一个细节
{
	nId = 12,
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
tbConfig[13] = --一个细节
{
	nId = 13,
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
tbConfig[14] = --一个细节
{
	nId = 14,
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
tbConfig[15] = --一个细节
{
	nId = 15,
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
tbConfig[16] = --一个细节
{
	nId = 16,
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
