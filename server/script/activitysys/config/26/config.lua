Include("\\script\\activitysys\\config\\26\\variables.lua")
tbConfig = {}
tbConfig[1] = --一个细节
{
	nId = 1,
	szMessageType = "ClickNpc",
	szName = "Click vào NPC Bàn Tiệc",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Bàn Tiệc"},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Ta muốn ăn thức ăn",2} },
		{"AddDialogOpt",	{"Ta muốn Đấu Rượu",3} },
		{"SetDialogTitle",	{"Chúc Mừng Năm Mới!"} },
	},
}
tbConfig[2] = --一个细节
{
	nId = 2,
	szMessageType = "nil",
	szName = "Ta muốn ăn thức ăn",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{nPlayerLevel,"Chỉ có những Hiệp Sỹ có đẳng cấp 150 và 150 trở lên hoặc là những Hiệp Sỹ đã trùng sinh mới có thể tham gia hoạt động này.",">="} },
		{"ThisActivity:CheckTask",	{TSK_TotalEatExp,nTotalEatUpExp,"Thiếu Hiệp ngươi ăn thức ăn nhận được kinh nghiệm đã đạt đến giới hạn rồi, không thể ăn thêm được nữa","<"} },
		{"ThisActivity:CheckTaskA",	{TSK_EatExp, TSK_EatExpDate, nEatUpExp,"Xin lỗi, Thiếu Hiệp hôm nay ngươi ăn no qúa rồi, ngày mai lại đến nhé.",nNumber} },
	},
	tbActition = 
	{
		{"ThisActivity:GiveEatAward",	{TSK_EatExp, TSK_EatExpDate, TSK_TotalEatExp, nNumber} },
	},
}
tbConfig[3] = --一个细节
{
	nId = 3,
	szMessageType = "CreateDialog",
	szName = "Ta muốn Đấu Rượu",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Đấu Rượu , Đấu chính là trí tuệ và vận may"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{nPlayerLevel,"Chỉ có những Hiệp Sỹ có đẳng cấp 150 và 150 trở lên hoặc là những Hiệp Sỹ đã trùng sinh mới có thể tham gia hoạt động này.",">="} },
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Giới thiệu quy tắc Đấu Rượu",4} },
		{"AddDialogOpt",	{"Ta muốn bắt đầu đấu rượu",5} },
		{"AddDialogOpt",	{"Ta muốn kiểm tra kết quả đấu rượu",12} },
		{"AddDialogOpt",	{"Ta muốn nhận phần thưởng Đấu Rượu",23} },
		{"AddDialogOpt",	{"Để ta suy nghĩ lại",0} },
	},
}
tbConfig[4] = --一个细节
{
	nId = 4,
	szMessageType = "CreateDialog",
	szName = "Giới thiệu quy tắc Đấu Rượu",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Thiếu Hiệp, ngươi mỗi ngày có thể tham gia 3 trận Đấu Rượu, mỗi trận Đấu Rượu tổng cộng có 12 lượt rượu, Thiếu Hiệp nếu ngươi muốn thắng 1 trận đấu rượu thành công, thì cần phải uống hết 12 luợt rượu của trận Đấu Rượu này, trong mỗi lượt Đấu Rượu, Thiếu Hiệp có thể lựa chọn uống Bát Rượu Nhỏ, Bát Rượu Trung, hay là Bát Rượu Lớn, uống loại rượu không giống nhau sẽ cộng thêm  cho ngươi Độ Say Xỉn và Tửu Lượng không giống nhau, Thiếu Hiệp cần phải đảm bảo trong lúc Độ Say Xỉn nhỏ hơn 100 cố gắng tăng cao Tửu Lượng của mình. Nếu ngươi không thận trọnguống cho Say Xỉn đến 100 hoặc 100 trở lên, thì ngươi đã uống say rồi, thì trận đấu rượu này xem như là thất bại, nếu ngươi uống hết 12 lượt rượu mà Độ Say Xỉn của ngươi vẫn nhỏ hơn 100, thì trận Đấu Rượu này ngươi đã thành công, ta sẽ lấy tất cả Tửu Lượng nhận được của những lần Đấu Rượu thành công trong ngày cộng lại và tiến hành xếp hạng, Xếp hạng ở top 10 thì sẽ được nhận phần thưởng phong phú. Quá trình Đấu Rượu, Bát Rượu Nhỏ cộng thêm 3-6 Độ Say Xỉn, 3 lượng Tửu Lượng, Bát Rượu Trung cộng thêm 2-12 Độ Say Xỉn, 7 lượng Tửu Lượng, Bát Rượu Lớn cộng thêm 3-18 Độ Say Xỉn, 11 lượng Tửu Lượng."},
	tbCondition = 
	{
	},
	tbActition = 
	{
	},
}
tbConfig[5] = --一个细节
{
	nId = 5,
	szMessageType = "nil",
	szName = "Ta muốn bắt đầu đấu rượu",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ThisActivity:BeginDrink",	{nil} },
	},
}
tbConfig[6] = --一个细节
{
	nId = 6,
	szMessageType = "nil",
	szName = "Uống một bát rượu nhỏ",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ThisActivity:DrinkOneRound",	{TSK_ZuiYi,TSK_JiuLiang,TSK_DrinkTimes,TSK_DrinkRound,TSK_WinDrink,TSK_AnWei,TSK_LastTimeDate,1020,"small",5} },
	},
}
tbConfig[7] = --一个细节
{
	nId = 7,
	szMessageType = "nil",
	szName = "Uống 1 Bát Rượu Trung",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ThisActivity:DrinkOneRound",	{TSK_ZuiYi,TSK_JiuLiang,TSK_DrinkTimes,TSK_DrinkRound,TSK_WinDrink,TSK_AnWei,TSK_LastTimeDate,1020,"middle",5} },
	},
}
tbConfig[8] = --一个细节
{
	nId = 8,
	szMessageType = "nil",
	szName = "Uống một bát rượu lớn",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ThisActivity:DrinkOneRound",	{TSK_ZuiYi,TSK_JiuLiang,TSK_DrinkTimes,TSK_DrinkRound,TSK_WinDrink,TSK_AnWei,TSK_LastTimeDate,1020,"big",5} },
	},
}
tbConfig[9] = --一个细节
{
	nId = 9,
	szMessageType = "nil",
	szName = "Chịu thua",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ThisActivity:Lose",	{TSK_DrinkTimes,TSK_DrinkRound,TSK_ZuiYi,TSK_AnWei,TSK_JiuLiang} },
	},
}
tbConfig[10] = --一个细节
{
	nId = 10,
	szMessageType = "ServerStart",
	szName = "Khi mở sever đăng tải cái bàn",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ThisActivity:AddDialogNpc",	{"Bàn Tiệc", 1658, tbDeskPos} },
	},
}
tbConfig[11] = --一个细节
{
	nId = 11,
	szMessageType = "ServerStart",
	szName = "Khi mở sever đăng tải Thẩm Viên Ngoại",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ThisActivity:AddDialogNpc",	{"Thẩm Viên Ngoại", 1659, tbYuanWaiPos} },
	},
}
tbConfig[12] = --一个细节
{
	nId = 12,
	szMessageType = "CreateDialog",
	szName = "Kiểm tra kết quả đấu rượu",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Kiểm tra kết quả đấu rượu",0},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Kiểm tra tửu lượng nhận được hôm nay  của ta.",13} },
		{"AddDialogOpt",	{"Kiểm tra xếp hạng top 10 của Tửu Lượng ngày hôm trước",15} },
		{"AddDialogOpt",	{"Kiểm tra xếp hạng tửu lượng ngày hôm trước của ta.",16} },
	},
}
tbConfig[13] = --一个细节
{
	nId = 13,
	szMessageType = "nil",
	szName = "Kiểm tra tửu lượng nhận được hôm nay  của ta.",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ThisActivity:DisplayCurJiuLiang",	{nil} },
	},
}
tbConfig[14] = --一个细节
{
	nId = 14,
	szMessageType = "nil",
	szName = "Kiểm tra xếp hạng top 10 của Tửu Lượng hiện tại",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ThisActivity:DisplayCurTopTen",	{nil} },
	},
}
tbConfig[15] = --一个细节
{
	nId = 15,
	szMessageType = "nil",
	szName = "Kiểm tra xếp hạng top 10 của Tửu Lượng ngày hôm trước",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ThisActivity:DisplayYTopTen",	{nil} },
	},
}
tbConfig[16] = --一个细节
{
	nId = 16,
	szMessageType = "nil",
	szName = "Kiểm tra xếp hạng tửu lượng ngày hôm trước của ta.",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ThisActivity:DisplayYPlayerPaiMing",	{nil} },
	},
}
tbConfig[17] = --一个细节
{
	nId = 17,
	szMessageType = "ClickNpc",
	szName = "Click vào Thẩm Viên Ngoại",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Thẩm Viên Ngoại"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{nPlayerLevel,"",">="} },
	},
	tbActition = 
	{
		{"SetDialogTitle",	{"<npc>Các chư vị võ lâm hào hiệp, Lão Thẩm tôi đã bày lễ rồi, năm mới cũng gần kề, Ta ở đây đã bày sẵn sơn hào hải vị chiêu đãi các chư vị, xin các vị cứ tự nhiên, đừng khách sáo, ăn uống no say thoải mái đi!"} },
		{"AddDialogOpt",	{"Giới thiệu hoạt động Đại Yến Quần Hiệp",18} },
		{"AddDialogOpt",	{"Nhận hồng bao",19} },
		{"AddDialogOpt",	{"Đổi lấy Giải Tửu Hoàn",20} },
	},
}
tbConfig[18] = --一个细节
{
	nId = 18,
	szMessageType = "CreateDialog",
	szName = "Giới thiệu hoạt động Đại Yến Quần Hiệp",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"<npc>Thời gian từ 0h/23/01/2011 đến 24h/20/02/2011, Thiếu Hiệp ngươi có thể tại chỗ Ta ở đây đã bày sẵn sơn hào hải vị chiêu đãi, ăn uống no say thoải mái đi, Thời gian từ 09/02 đến 11/02, để cầu may cho con trai xa xứ của ta, Thiếu Hiệp ngươi có thể đến chỗ của ta đây nhận 1 Đại Hồng Bao! Thẩm Viên Ngoại ta đây không phải là người keo kiệt đâu, ta đã bỏ vào Hồng Bao đến 300.000.000 kinh nghiệm, Thiếu Hiệp ngươi đừng quên đén nhận Hồng Bao nhé.",0},
	tbCondition = 
	{
	},
	tbActition = 
	{
	},
}
tbConfig[19] = --一个细节
{
	nId = 19,
	szMessageType = "nil",
	szName = "Nhận hồng bao",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"ThisActivity:CheckTask",	{TSK_LiBao,1,"Thiếu Hiệp ngươi đã nhận Hồng Bao ở chỗ của ta rồi, mỗi người chỉ được nhận Hồng Bao 1 lần ở chỗ của ta!","<"} },
		{"lib:CheckDay",	{nGetLiBaoStartDate, nGetLiBaoEndDate, "Vào khoảng ngày 10 tháng 2, con trai của ta phải lên đường tìm kiếm phương trời buôn bán mới, để cầu may cho nó, vào ngày 09 đến ngày 11 tháng 2, Thiếu Hiệp ngươi có thể đến chỗ của ta đây nhận một Đại Hồng Bao! Thẩm Viên Ngoại ta đây không phải là người keo kiệt đâu, ta đã bỏ vào Hồng Bao đến 300.000.000 kinh nghiệm, Thiếu Hiệp ngươi đừng quên đén nhận Hồng Bao nhé."} },
		{"PlayerFunLib:CheckFreeBagCell",	{1,"Hành trang không đủ chỗ trống, ít nhất phải 1 cái 1*1 không gian hành trang"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2694,1,0,0},nBindState = -2,nExpiredTime=20110221,},1,"Đại Yến Quần Hiệp năm 2011, Hồng Bao Thẩm Viên Ngoại"} },
		{"ThisActivity:AddTask",	{TSK_LiBao,1} },
	},
}
tbConfig[20] = --一个细节
{
	nId = 20,
	szMessageType = "CreateCompose",
	szName = "Đổi lấy Giải Tửu Hoàn",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Giải Tửu Hoàn",1,1,1,1},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Ngân lượng",{nJxb=1},100000} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{tbProp={6,1,2695,1,0,0},nExpiredTime=20110221,},1,"Đại Yến Quần Hiệp năm 2011, nhận được Giải Tửu Hoàn"} },
	},
}
tbConfig[21] = --一个细节
{
	nId = 21,
	szMessageType = "ItemScript",
	szName = "Sử dụng Giải Tửu Hoàn",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,2695,-1,-1,-1},}},
	tbCondition = 
	{
		{"ThisActivity:CheckGetDrunk",	{1020,"Không có say thì không cần dùng Giải Tửu Hoàn đâu"} },
	},
	tbActition = 
	{
		{"ThisActivity:JieJiu",	{1020} },
	},
}
tbConfig[22] = --一个细节
{
	nId = 22,
	szMessageType = "ItemScript",
	szName = "Sử dụng Hồng Bao của Thẩm Viên Ngoại",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,2694,-1,-1,-1},}},
	tbCondition = 
	{
		{"ThisActivity:CheckTask",	{TSK_UseLiBao,0,"","=="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:AddExp",	{nLiBaoExp,1,"Đại Yến Quần Hiệp năm 2011, sử dụng Hồng Bao Thẩm Viên Ngoại nhận được kinh nghiệm"} },
		{"ThisActivity:SetTask",	{TSK_UseLiBao,1} },
	},
}
tbConfig[23] = --一个细节
{
	nId = 23,
	szMessageType = "CreateDialog",
	szName = "Nhận phần thưởng Đấu Rượu",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Nhận phần thưởng Đấu Rượu",0},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Nhận phần thưởng xếp hạng Đấu Rượu",24} },
		{"AddDialogOpt",	{"Nhận phần thưởng đấu rượu thành công",29} },
		{"AddDialogOpt",	{"Nhận phần thưởng an ủi",30} },
	},
}
tbConfig[24] = --一个细节
{
	nId = 24,
	szMessageType = "nil",
	szName = "Nhận phần thưởng xếp hạng Đấu Rượu",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ThisActivity:GetPaiMingAward",	{nil} },
	},
}
tbConfig[25] = --一个细节
{
	nId = 25,
	szMessageType = "nil",
	szName = "Nhận phần thưởng đấu rượu xếp hạng 1",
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
tbConfig[26] = --一个细节
{
	nId = 26,
	szMessageType = "nil",
	szName = "Nhận phần thưởng đấu rượu xếp hạng 2",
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
tbConfig[27] = --一个细节
{
	nId = 27,
	szMessageType = "nil",
	szName = "Nhận phần thưởng đấu rượu xếp hạng 3",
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
tbConfig[28] = --一个细节
{
	nId = 28,
	szMessageType = "nil",
	szName = "Nhận phần thưởng đấu rượu xếp hạng từ 4-10",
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
tbConfig[29] = --一个细节
{
	nId = 29,
	szMessageType = "nil",
	szName = "Nhận phần thưởng đấu rượu thành công",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"ThisActivity:CheckTask",	{TSK_WinDrink,1,"Thiếu Hiệp ngươi không có phần thưởng đấu rượu thành công để nhận","=="} },
	},
	tbActition = 
	{
		{"ThisActivity:GetDrinkAward",	{TSK_TotalDrinkExp, nTotalDrinkUpExp, nWinDrinkExp, "Thiếu Hiệp ngươi tham gia đấu rượu nhận được kinh nghiệm đã đạt đến giới hạn, không thể tiếp tục nhận những phần thưởng có liên quan đến đấu rượu", "<", nNumber,"Đại Yến Quần Hiệp năm 2011, nhận phần thưởng đấu rượu thành công."} },
		{"ThisActivity:SetTask",	{TSK_WinDrink,0} },
	},
}
tbConfig[30] = --一个细节
{
	nId = 30,
	szMessageType = "nil",
	szName = "Nhận phần thưởng an ủi",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"ThisActivity:CheckTask",	{TSK_AnWei,1,"Thiếu Hiệp, ngươi không có phần thưởng an ủi để nhận","=="} },
	},
	tbActition = 
	{
		{"ThisActivity:GetDrinkAward",	{TSK_TotalDrinkExp, nTotalDrinkUpExp, nAnWeiExp, "Thiếu Hiệp ngươi tham gia đấu rượu nhận được kinh nghiệm đã đạt đến giới hạn, không thể tiếp tục nhận những phần thưởng có liên quan đến đấu rượu", "<", nNumber,"Đại Yến Quần Hiệp năm 2011, nhận phần thưởng an ủi"} },
		{"ThisActivity:SetTask",	{TSK_AnWei,0} },
	},
}
tbConfig[31] = --一个细节
{
	nId = 31,
	szMessageType = "ServerStart",
	szName = "Khi mở sever đăng tải Đèn Lồng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ThisActivity:AddMulNpc",	{tbNpcs,"Đèn Lồng",1592} },
	},
}
tbConfig[32] = --一个细节
{
	nId = 32,
	szMessageType = "ServerStart",
	szName = "Khi mở sever đăng tải Búp Bê Đầu Bự",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ThisActivity:AddNpcFromFile",	{"Đầu ông địa", 1660, "\\settings\\maps\\dayanqunxia\\datouwawa.txt",176} },
	},
}
tbConfig[33] = --一个细节
{
	nId = 33,
	szMessageType = "ServerStart",
	szName = "Khi mở sever đăng tải Vũ Nam Sư",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ThisActivity:AddNpcFromFile",	{"Nam Sư ", 1661, "\\settings\\maps\\dayanqunxia\\wunanshi.txt",176} },
	},
}
tbConfig[34] = --一个细节
{
	nId = 34,
	szMessageType = "ServerStart",
	szName = "Khi mở sever đăng tải Vũ Bắc Sư",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ThisActivity:AddNpcFromFile",	{"Bắc Sư ", 1662, "\\settings\\maps\\dayanqunxia\\wubeishi.txt",176} },
	},
}
