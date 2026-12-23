---------------Youtube PGaming---------------
Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\activitysys\\functionlib.lua")
Include("\\script\\lib\\log.lua")
IncludeLib("SETTING")
Include("\\script\\task\\system\\task_string.lua");
IncludeLib("ITEM")
IncludeLib("RELAYLADDER");
Include("\\script\\lib\\progressbar.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
local nYear  = tonumber(date("%y"));
local nTime = "20"..nYear.."0901"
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
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,196,1,0,0},},10,"[Event_Mừng Sinh Nhật VLTK] [tTongKim1000]"} },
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
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,196,1,0,0},},20,"[Event_Mừng Sinh Nhật VLTK] [tTongKim3000]"} },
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
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,196,1,0,0},},10,"[Event_Mừng Sinh Nhật VLTK] [tVuotAi17]"} },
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
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,196,1,0,0},},20,"[Event_Mừng Sinh Nhật VLTK] [tVuotAi28]"} },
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
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,196,1,0,0},},10,"[Event_Mừng Sinh Nhật VLTK] [tTieuDietThuyTacDauLinh]"} },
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
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,196,1,0,0},},20,"[Event_Mừng Sinh Nhật VLTK] [tTieuDietThuyTacDaiDauLinh]"} },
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
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,196,1,0,0},},25,"[Event_Mừng Sinh Nhật VLTK] [tVuotAiViemDe10]"} },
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
		--{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,196,1,0,0},},20,"[Event_Mừng Sinh Nhật VLTK] [tTinSu10]"} },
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
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,196,1,0,0},},10,"[Event_Mừng Sinh Nhật VLTK] [tVLMC]"} },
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
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,196,1,0,0},},50,"[Event_Mừng Sinh Nhật VLTK] [tTieuDietBossTheGioi]"} },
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
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,196,1,0,0},},5,"[Event_Mừng Sinh Nhật VLTK] [tTieuDietBossSátThủ]"} },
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
		{"NpcFunLib:DropSingleItem",	{{nExpiredTime=nTime,tbProp={6,1,196,1,0,0},},1,"2"} },
	},
}
tbConfig[13] = --Đối thoại
{
	nId = 13,
	szMessageType = "ClickNpc",
	szName = "Đối Thoại Npc",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Mục Lão"},
	tbCondition = 
	{
	},
	tbActition = 
	{
	{"AddDialogOpt",	{"Đổi 10 mật đồ thần bí lấy rương bạc",14} },
	{"AddDialogOpt",	{"Đổi 10 mật đồ thần bí và kim thạch lấy rương vàng",15} },
	},
}
tbConfig[14] = 
{
	nId = 14,
	szMessageType = "CreateCompose",
	szName = "Đổi 10 mật đồ thần bí lấy rương bạc",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"rương bạc",1,1,1,0.02},
	tbCondition = 
	{
	{"AddOneMaterial",	{"Mật đồ thần bí",{tbProp={6,1,196,1,0,0},},10} },
	--{"AddOneMaterial",	{"100000 lượng",{nJxb=300000,},1} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1378,1,0,0},},1,"[Event_Mừng Sinh Nhật VLTK] [Bánh Kem]"} },
	},
}
tbConfig[15] = 
{
	nId = 15,
	szMessageType = "CreateCompose",
	szName = "Đổi 10 mật đồ thần bí và kim thạch lấy rương vàng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"rương vàng",1,1,1,0.02},
	tbCondition = 
	{
	{"AddOneMaterial",	{"Mật đồ thần bí",{tbProp={6,1,196,1,0,0},},10} },
	{"AddOneMaterial",	{"Kim Thạch",{tbProp={6,1,1376,1,0,0},},1} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1377,1,0,0},},1,"[Event_Mừng Sinh Nhật VLTK] [Bánh Sinh Nhật]"} },
	},
}
tbConfig[16] = --Sử Dụng
{
	nId = 16,
	szMessageType = "ItemScript",
	szName = "Rương Báu",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {{tbProp={6,1,4946,1,0,0},}},
	tbCondition = 
	{		
		{"PlayerFunLib:CheckFreeBagCell",	{10,"Hãy Để Trống 10 Ô Rồi Mở"} },
	},
	tbActition = 
	{
		{"ThisActivity:RuongBau", {nil}},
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
		{"NpcFunLib:DropSingleItem",	{{nExpiredTime=nTime,tbProp={6,1,196,1,0,0},},1,"2"} },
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
		{"NpcFunLib:DropSingleItem",	{{nExpiredTime=nTime,tbProp={6,1,196,1,0,0},},1,"2"} },
	},
}
tbConfig[21] = 
{
	nId = 21,
	szMessageType = "CreateCompose",
	szName = "Mua Rương Báu",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Rương Báu",1,1,1,0.02},
	tbCondition = 
	{
	{"AddOneMaterial",	{"Tiền Đồng",{tbProp={4,417,1,1,0,0},},10} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,4946,1,0,0},},1,"[Event_Mừng Sinh Nhật VLTK] [Bánh Kem]"} },
	},
}
tbConfig[22] = --Đối thoại
{
	nId = 22,
	szMessageType = "ClickNpc",
	szName = "Đối Thoại Npc",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Xa Lão Thái"},
	tbCondition = 
	{
	},
	tbActition = 
	{
	--{"AddDialogOpt",	{"Ta muốn tặng bó hoa hồng",25} },
	--{"AddDialogOpt",	{"Ta muốn tặng bó hoa cúc",26} },
	},
}
tbConfig[23] = --Đối thoại
{
	nId = 23,
	szMessageType = "ClickNpc",
	szName = "Đối Thoại Npc",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Thúy Thúy"},
	tbCondition = 
	{
	},
	tbActition = 
	{
	--{"AddDialogOpt",	{"Ta muốn tặng bó hoa hồng",25} },
	--{"AddDialogOpt",	{"Ta muốn tặng bó hoa cúc",26} },
	},
}
tbConfig[24] = --Đối thoại
{
	nId = 24,
	szMessageType = "ClickNpc",
	szName = "Đối Thoại Npc",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Mỹ Nhân"},
	tbCondition = 
	{
	},
	tbActition = 
	{
	--{"AddDialogOpt",	{"Ta muốn tặng bó hoa hồng",25} },
	--{"AddDialogOpt",	{"Ta muốn tặng bó hoa cúc",26} },
	},
}
tbConfig[25] = 
{
	nId = 25,
	szMessageType = "CreateCompose",
	szName = "Ta muốn tặng bó hoa hồng",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"bó hoa hồng",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Bó Hoa Hồng",{tbProp={6,1,1681,1,0,0},},1} },
		{"PlayerFunLib:CheckLevel",	{50,"Cấp bậc quá thấp, cần phải luyện tập thêm để có thể tặng hoa!",">="} },
		
	},
	tbActition = 
	{
		{"dostring",	{"local nRandomKeyValue = random(1, 100);if (nRandomKeyValue < 2) then AddItem(4,238,1,1,0,0,0);end;if (nRandomKeyValue <= 10 and nRandomKeyValue>2) then AddItem(4,353,1,1,0,0,0);end;if(nRandomKeyValue <= 12 and nRandomKeyValue>10) then AddItem(4,240,1,1,0,0,0);end;if(nRandomKeyValue <= 14 and nRandomKeyValue>12) then ItemIndex = AddItem(6,1,1181,1,0,0,0);ITEM_SetExpiredTime(ItemIndex, nTime);SyncItem(ItemIndex);end;if(nRandomKeyValue <= 16 and nRandomKeyValue>14) then AddItem(4,239,1,1,0,0,0);end;if(nRandomKeyValue <= 18 and nRandomKeyValue>16) then ItemIndex = AddItem(6,1,71,1,0,0,0);ITEM_SetExpiredTime(ItemIndex, nTime);SyncItem(ItemIndex);end;if(nRandomKeyValue <= 30 and nRandomKeyValue>18) then AddItem(6,1,147,3,0,0,0);end;if(nRandomKeyValue <= 65 and nRandomKeyValue>30) then AddItem(6,1,122,1,0,0,0);end;if(nRandomKeyValue <= 70 and nRandomKeyValue>65) then AddItem(6,1,124,1,0,0,0);end;if(nRandomKeyValue <= 80 and nRandomKeyValue>70) then AddItem(6,1,123,1,0,0,0);end;if(nRandomKeyValue <= 100 and nRandomKeyValue>80) then AddItem(0,0,0,0,0,0,0);end;if  GetTask(5853) < 5000 then AddOwnExp(1000); end SetTask(5853, GetTask(5853)+1);"} },
		{"dostring",	{"Msg2Player(format([[Bạn đã tặng được %d hoa hồng]], GetTask(5853)))"} },
	},
}
tbConfig[26] = 
{
	nId = 26,
	szMessageType = "CreateCompose",
	szName = "Ta muốn tặng bó hoa cúc",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"bó hoa cúc",1,1,1,0.02},
	tbCondition = 
	{
		{"AddOneMaterial",	{"Bó Hoa Cúc",{tbProp={6,1,1682,1,0,0},},1} },
		{"PlayerFunLib:CheckLevel",	{50,"Cấp bậc quá thấp, cần phải luyện tập thêm để có thể tặng hoa!",">="} },
		
	},
	tbActition = 
	{
		{"dostring",	{"if  GetTask(5852) < 2000 then AddOwnExp(500);AddItem(6,1,random(122,124),1,0,0,0); end SetTask(5852, GetTask(5852)+1);"} },
		{"dostring",	{"Msg2Player(format([[Bạn đã tặng được %d hoa cúc]], GetTask(5852)))"} },
	},
}
tbConfig[27] = --一个细节
{
	nId = 27,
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
		{"AddDialogOpt",	{"Mua Kim Thạch",28} },
	},
}
tbConfig[28] = --一个细节
{
	nId = 28,
	szMessageType = "CreateCompose",
	szName = "buy basket",
	nStartDate = nil,
	nEndDate  = nil,
	tbMessageParam = {"Mua Kim Thạch",1,1,1,0.02,0,50},
	tbCondition = 
	{
		{"PlayerFunLib:CheckTotalLevel",	{50,"default",">="} },
		{"AddOneMaterial",	{"Ngân lượng",{nJxb=1},300000} },
	},
	tbActition = 
	{
		{"PlayerFunLib:GetItem",	{{nExpiredTime=nTime,tbProp={6,1,1376,1,0,0},},1,"[Event_Mừng Sinh Nhật VLTK] [Bánh Sinh Nhật]"} },
	},
}