---------------Youtube PGaming---------------
local nYear  = tonumber(date("%y"));
local nTime = "20"..nYear.."0201"
tbConfig = {}
tbConfig[1] = --Tống Kim 1000 Điểm
{
	nId = 1,
	szMessageType = "FinishSongJin",
	szName = "Tống Kim Cao Cấp 1000 Điểm",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {-2,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{1000,">="} },
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{3000,"<"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1652,1,0,0},},10,"[Event_Mừng Sinh Nhật VLTK] [tTongKim1000]"} },
	},
}
tbConfig[2] = --Tống Kim 3000 Điểm
{
	nId = 2,
	szMessageType = "FinishSongJin",
	szName = "Tống Kim Cao Cấp 3000 Điểm",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {-2,"3"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckBT_PL_BATTLEPOINT",	{3000,">="} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1652,1,0,0},},20,"[Event_Mừng Sinh Nhật VLTK] [tTongKim3000]"} },
	},
}
tbConfig[3] =
{
	nId = 3,
	szMessageType = "Chuanguan",
	szName = "Vượt Qua ải 17 Giai Đoạn 1",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"17"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1652,1,0,0},},10,"[Event_Mừng Sinh Nhật VLTK] [tVuotAi17]"} },
	},
}
tbConfig[4] =
{
	nId = 4,
	szMessageType = "Chuanguan",
	szName = "Vượt Qua ải 28 Giai Đoạn 2",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"28"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1652,1,0,0},},20,"[Event_Mừng Sinh Nhật VLTK] [tVuotAi28]"} },
	},
}
tbConfig[5] = --Thủy Tặc Đầu Lĩnh
{
	nId = 5,
	szMessageType = "NpcOnDeath",
	szName = "Giết Chết 1 Thủy Tặc Đầu Lĩnh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckBoatBoss",	{nil} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1652,1,0,0},},10,"[Event_Mừng Sinh Nhật VLTK] [tTieuDietThuyTacDauLinh]"} },
	},
}
tbConfig[6] = --Thủy Tặc Đại Đầu Lĩnh
{
	nId = 6,
	szMessageType = "NpcOnDeath",
	szName = "Tiêu Diệt Thủy Tặc Đại Đầu Lĩnh",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
		{"NpcFunLib:CheckId",	{"1692"} },
		{"NpcFunLib:CheckInMap",	{"337,338,339"} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1652,1,0,0},},20,"[Event_Mừng Sinh Nhật VLTK] [tTieuDietThuyTacDaiDauLinh]"} },
	},
}
tbConfig[7] = --Viêm Đế
{
	nId = 7,
	szMessageType = "YDBZguoguan",
	szName = "Vượt Qua ải Viêm Đế Thứ 10",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {10},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1652,1,0,0},},25,"[Event_Mừng Sinh Nhật VLTK] [tVuotAiViemDe10]"} },
	},
}
tbConfig[8] = --Tin Su
{
	nId = 8,
	szMessageType = "FinishMail",
	szName = "Tin Su",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		--{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1652,1,0,0},},20,"[Event_Mừng Sinh Nhật VLTK] [tTinSu10]"} },
	},
}
tbConfig[9] = --VưLMC
{
	nId = 9,
	szMessageType = "FinishVLMC_VNG",
	szName = "Hoàn Thành VLMC",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1652,1,0,0},},10,"[Event_Mừng Sinh Nhật VLTK] [tVLMC]"} },
	},
}
tbConfig[10] = --Boss Thế Giới
{
	nId = 10,
	szMessageType = "NpcOnDeath",
	szName = "Tiêu Diệt Boss Thế Giới",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckWorldBoss",	{nil} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1652,1,0,0},},50,"[Event_Mừng Sinh Nhật VLTK] [tTieuDietBossTheGioi]"} },
	},
}
tbConfig[11] = --Boss Sát Thủ
{
	nId = 11,
	szMessageType = "NpcOnDeath",
	szName = "Nhiệm Vụ Sát Thủ Cấp 90",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
		{"NpcFunLib:CheckKillerdBoss",	{90} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1652,1,0,0},},5,"[Event_Mừng Sinh Nhật VLTK] [tTieuDietBossSátThủ]"} },
	},
}
tbConfig[12] = --?ằáửẽáẵÚ
{
	nId = 12,
	szMessageType = "NpcOnDeath",
	szName = "´òạệàôÂọÂ`ảạ±u",
	nStartDate = nil, 
        nEndDate = nil, 
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckNormalMonster",	{"90"} },
		{"NpcFunLib:CheckInMap",	{"225,226,227,224,340,75"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"NpcFunLib:DropSingleItem",	{{nExpiredTime=nTime,tbProp={6,1,1652,1,0,0},},1,"5"} },
		{"NpcFunLib:DropSingleItem",	{{nExpiredTime=nTime,tbProp={6,1,1657,1,0,0},},1,"5"} },
		{"NpcFunLib:DropSingleItem",	{{nExpiredTime=nTime,tbProp={6,1,1658,1,0,0},},1,"3"} },
		{"NpcFunLib:DropSingleItem",	{{nExpiredTime=nTime,tbProp={6,1,1659,1,0,0},},1,"1"} },
	},
}
tbConfig[13] = --Đối thoại
{
	nId = 13,
	szMessageType = "ClickNpc",
	szName = "Đối Thoại Npc",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Thợ bánh"},
	tbCondition = 
	{
	},
	tbActition = 
	{
	{"AddDialogOpt",	{"Ta muốn làm bánh chưng thường",14} },
	{"AddDialogOpt",	{"Ta muốn làm bánh chưng hảo hạng",15} },
	{"AddDialogOpt",	{"Ta muốn làm bánh chưng thượng hạng",22} },
	},
}
tbConfig[14] = 
{
	nId = 14,
	szMessageType = "CreateCompose",
	szName = "Ta muốn làm bánh chưng thường",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"bánh chưng thường",1,1,1,0.02},
	tbCondition = 
	{
	{"AddOneMaterial",	{"Lá bánh",{tbProp={6,1,1653,1,0,0},},4} },
	{"AddOneMaterial",	{"Gạo nếp",{tbProp={6,1,1654,1,0,0},},3} },
	{"AddOneMaterial",	{"Đậu xanh",{tbProp={6,1,1655,1,0,0},},2} },
	{"AddOneMaterial",	{"Thịt heo",{tbProp={6,1,1656,1,0,0},},1} },
	{"AddOneMaterial",	{"20000 lượng",{nJxb=20000,},1} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1664,1,0,0},},1,"[Event_Mừng Sinh Nhật VLTK] [Bánh Kem]"} },
	},
}
tbConfig[15] = 
{
	nId = 15,
	szMessageType = "CreateCompose",
	szName = "Ta muốn làm bánh chưng hảo hạng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"bánh chưng hảo hạng",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lá bánh",{tbProp={6,1,1653,1,0,0},},4} },
		{"AddOneMaterial",	{"Gạo nếp",{tbProp={6,1,1654,1,0,0},},3} },
		{"AddOneMaterial",	{"Đậu xanh",{tbProp={6,1,1655,1,0,0},},2} },
		{"AddOneMaterial",	{"Thịt heo",{tbProp={6,1,1656,1,0,0},},1} },
		{"AddOneMaterial",	{"Bí quyết làm bánh chưng hảo hạng",{tbProp={6,1,1661,1,0,0},},1} },
		
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1663,1,0,0},},1,"[Event_Mừng Sinh Nhật VLTK] [Bánh Sinh Nhật]"} },
	},
}
tbConfig[16] = --Sử Dụng
{
	nId = 16,
	szMessageType = "ItemScript",
	szName = "Túi Trà",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,4938,1,0,0},}},
	tbCondition = 
	{		
		{"PlayerFunLib:CheckFreeBagCell",	{10,"Hãy Để Trống 10 Ô Rồi Mở"} },
	},
	tbActition = 
	{
		{"ThisActivity:TuiTra", {nil}},
	},
}
tbConfig[17] = --Sử Dụng
{
	nId = 17,
	szMessageType = "ItemScript",
	szName = "Hộp Sô Cô La",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,2861,1,0,0},}},
	tbCondition = 
	{		
		{"PlayerFunLib:CheckFreeBagCell",	{10,"Hãy Để Trống 10 Ô Rồi Mở"} },
	},
	tbActition = 
	{
		{"ThisActivity:HopSoCoLa", {nil}},
	},
}
tbConfig[18] = --Add NPC
{
	nId = 18,
	szMessageType = "ServerStart",
	szName = "Khi Khởi Động Server Sẽ Tải Npc",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {nil},
	tbCondition = 
	{
	},
	tbActition = 
	{
		{"ThisActivity:AddInitNpc",	{nil} },
	},
}
tbConfig[19] = --?ằáửẽáẵÚ
{
	nId = 19,
	szMessageType = "NpcOnDeath",
	szName = "´òạệàôÂọểaÍã",
	nStartDate = nil, 
        nEndDate = nil, 
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckNormalMonster",	{"10,20,30,40,50,60,70,80"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"NpcFunLib:DropSingleItem",	{{nExpiredTime=nTime,tbProp={6,1,1652,1,0,0},},1,"5"} },
		{"NpcFunLib:DropSingleItem",	{{nExpiredTime=nTime,tbProp={6,1,1657,1,0,0},},1,"5"} },
		{"NpcFunLib:DropSingleItem",	{{nExpiredTime=nTime,tbProp={6,1,1658,1,0,0},},1,"3"} },
		{"NpcFunLib:DropSingleItem",	{{nExpiredTime=nTime,tbProp={6,1,1659,1,0,0},},1,"1"} },
	},
}
tbConfig[20] = --?ằáửẽáẵÚ
{
	nId = 20,
	szMessageType = "NpcOnDeath",
	szName = "´òạệàôÂọÁôÅº±u",
	nStartDate = nil, 
        nEndDate = nil, 
	tbMessageParam = {nil},
	tbCondition = 
	{
		{"NpcFunLib:CheckNormalMonster",	{"90"} },
		{"NpcFunLib:CheckInMap",	{"322,321,144,124,93"} },
		{"PlayerFunLib:CheckTotalLevel",	{50,"",">="} },
	},
	tbActition = 
	{
		{"NpcFunLib:DropSingleItem",	{{nExpiredTime=nTime,tbProp={6,1,1652,1,0,0},},1,"5"} },
		{"NpcFunLib:DropSingleItem",	{{nExpiredTime=nTime,tbProp={6,1,1657,1,0,0},},1,"5"} },
		{"NpcFunLib:DropSingleItem",	{{nExpiredTime=nTime,tbProp={6,1,1658,1,0,0},},1,"3"} },
		{"NpcFunLib:DropSingleItem",	{{nExpiredTime=nTime,tbProp={6,1,1659,1,0,0},},1,"1"} },
	},
}
tbConfig[21] = 
{
	nId = 21,
	szMessageType = "CreateCompose",
	szName = "Mua Túi Trà",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Túi Trà",1,1,1,0.02},
	tbCondition = 
	{
	{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0},},10} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,4938,1,0,0},},1,"[Event_Mừng Sinh Nhật VLTK] [Bánh Kem]"} },
	},
}
tbConfig[22] = 
{
	nId = 22,
	szMessageType = "CreateCompose",
	szName = "Ta muốn làm bánh chưng thượng hạng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"bánh chưng thượng hạng",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Lá bánh",{tbProp={6,1,1653,1,0,0},},4} },
		{"AddOneMaterial",	{"Gạo nếp",{tbProp={6,1,1654,1,0,0},},3} },
		{"AddOneMaterial",	{"Đậu xanh",{tbProp={6,1,1655,1,0,0},},2} },
		{"AddOneMaterial",	{"Thịt heo",{tbProp={6,1,1656,1,0,0},},1} },
		{"AddOneMaterial",	{"Bí quyết làm bánh chưng thượng hạng",{tbProp={6,1,1660,1,0,0},},1} },
		
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1662,1,0,0},},1,"[Event_Mừng Sinh Nhật VLTK] [Bánh Sinh Nhật]"} },
	},
}
tbConfig[23] = --一个细节
{
	nId = 23,
	szMessageType = "ClickNpc",
	szName = "click lingfan",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Hàng rong"},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"default",">="} },
	},
	tbActition = 
	{
		{"AddDialogOpt",	{"Mua Bí quyết làm bánh chưng hảo hạng",24} },
		{"AddDialogOpt",	{"Mua Bí quyết làm bánh chưng thượng hạng",25} },
	},
}
tbConfig[24] = --一个细节
{
	nId = 24,
	szMessageType = "CreateCompose",
	szName = "buy basket",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Bí quyết làm bánh chưng hảo hạng",1,1,1,0.02,0,50},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"default",">="} },
		{"AddOneMaterial",	{"Ngân lượng",{nJxb=1},100000} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1661,1,0,0},},1,"[Event_Mừng Sinh Nhật VLTK] [Bánh Sinh Nhật]"} },
	},
}
tbConfig[25] = --一个细节
{
	nId = 25,
	szMessageType = "CreateCompose",
	szName = "buy basket",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Bí quyết làm bánh chưng hảo hạng",1,1,1,0.02,0,50},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"default",">="} },
		{"AddOneMaterial",	{"Ngân lượng",{nJxb=1},200000} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1660,1,0,0},},1,"[Event_Mừng Sinh Nhật VLTK] [Bánh Sinh Nhật]"} },
	},
}
tbConfig[26] = --Đối thoại
{
	nId = 26,
	szMessageType = "ClickNpc",
	szName = "Đối Thoại Npc",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Cây Mai"},
	tbCondition = 
	{
	},
	tbActition = 
	{
	{"AddDialogOpt",	{"Ta muốn treo liễn Phúc - Lộc - Thọ để đón tết",27} },
	},
}
tbConfig[27] = 
{
	nId = 27,
	szMessageType = "CreateCompose",
	szName = "Ta muốn treo liễn Phúc - Lộc - Thọ để đón tết",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"treo liễn Phúc - Lộc - Thọ",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Phúc",{tbProp={6,1,1657,1,0,0},},1} },
		{"AddOneMaterial",	{"Lộc",{tbProp={6,1,1658,1,0,0},},1} },
		{"AddOneMaterial",	{"Thọ",{tbProp={6,1,1659,1,0,0},},1} },
		{"AddOneMaterial",	{"9999 lượng",{nJxb=9999,},1} },
		{"PlayerFunLib:CheckLevel",	{50,"Cấp bậc quá thấp, cần phải luyện tập thêm để có thể treo liễn!",">="} },
		
	},
	tbActition = 
	{
		{"dostring",	{"if  GetTask(5782) < 100 then AddItem(6,1,random(122,124),1,0,0,0); end SetTask(5782, GetTask(5782)+1);"} },
		{"dostring",	{"Msg2Player(format([[Bạn đã treo được %d liễn]], GetTask(5782)))"} },
	},
}
tbConfig[28] = --Đối thoại
{
	nId = 28,
	szMessageType = "ClickNpc",
	szName = "Đối Thoại Npc",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Cây Đào"},
	tbCondition = 
	{
	},
	tbActition = 
	{
	{"AddDialogOpt",	{"Ta muốn treo liễn Phúc - Lộc - Thọ để đón tết",27} },
	},
}