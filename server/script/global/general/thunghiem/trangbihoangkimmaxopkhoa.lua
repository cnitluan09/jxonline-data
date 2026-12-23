Include("\\script\\misc\\eventsys\\type\\npc.lua");
Include("\\script\\dailogsys\\dailogsay.lua");

HOANGKIMMONPHAIMAXOP = {
	[0] = {
		["Thiếu Lâm (quyền)"] 				= 		{905, 909},
		["Thiếu Lâm (côn)"] 					= 		{910, 914},
		["Thiếu Lâm (đao)"] 					= 		{915, 919},
	},
	
	[1] = {
		["Thiên Vương (chùy)"] 			=	 		{920, 924},
		["Thiên Vương (thương)"]	 		=			{925, 929},
		["Thiên Vương (đao)"] 				= 		{930, 934},
	},
	
	[2] = {
		["Đường Môn (phi đao)"] 			= 		{975, 979},
		["Đường Môn (tụ tiễn"] 				= 		{980, 984},
		["Đường Môn (phi tiêu)"] 			= 		{985, 989},
		["Đường Môn (bẫy)"] 					= 		{990, 994},
	},
	
	[3] = {
		["Ngũ Độc (chưởng)"] 				= 		{960, 964},
		["Ngũ Độc (đao)"] 						= 		{965, 969},
		["Ngũ Độc (bùa)"] 						= 		{970, 974},
	},
	
	[4] = {
		["Nga My (kiếm)"] 						= 		{935, 939},
		["Nga My (chưởng)"]	 				= 		{940, 944},
		["Nga My (hỗ trợ)"] 					= 		{945, 949},
	},
	
	[5] = {
		["Thúy Yên (đao)"] 						= 		{950, 954},
		["Thúy Yên (song đao)"] 			= 		{955, 959},
	},
	
	[6] = {
		["Cái Bang (chưởng)"] 				= 		{995, 999},
		["Cái Bang (bổng)"] 					= 		{1000, 1004},
	},
	
	[7] = {
		["Thiên Nhẫn (kích)"] 				= 		{1005, 1009},
		["Thiên Nhẫn (đao)"] 					= 		{1010, 1014},
		["Thiên Nhẫn (bùa)"] 					= 		{1015, 1019},
	},
	
	[8] = {
		["Võ Đang (quyền)"] 					= 		{1020, 1024},
		["Võ Đang (kiếm)"] 					= 		{1025, 1029},
	},
	
	[9] = {
		["Côn Lôn (đao)"] 						= 		{1030, 1034},
		["Côn Lôn (sét)"] 						= 		{1035, 1039},
		["Côn Lôn (bùa)"] 						= 		{1040, 1044},
	},
};

EQUIP_FACTION = {
	[0] = "Thiếu Lâm",
	[1] = "Thiên Vương",
	[2] = "Đường Môn",
	[3] = "Ngũ Độc",
	[4] = "Nga My",
	[5] = "Thúy Yên",
	[6] = "Cái Bang",
	[7] = "Thiên Nhẫn",
	[8] = "Võ Đang",
	[9] = "Côn Lôn",
};

function TRANGBIHOANGKIMMAXKHOA()
	if (CalcFreeItemCellCount() < 20) then
		Talk(1, "", "Hành trang không đủ 20 ô trống để nhận.")
	return end
	local szTitle = "<dec>Bạn muốn nhận trang bị của môn phái nào?";
	local tbOption = {}
		tinsert(tbOption, {"Trang bị hoàng kim môn phái", AddEquipGoldBaseMaxOp2})
		--tinsert(tbOption, {"Trấn Bang Chi Bảo", TBCBMPMAX})
		tinsert(tbOption, {"Kết thúc đối thoại."})
	CreateNewSayEx(szTitle, tbOption)
end

----------------------Nhận Trấn Bang Chi Bảo-------------------------------------------------------------
function TBCBMPMAX()
local szTitle = "Xin chào <color=red>"..GetName().."<color>"
local tbOpt =
	{
		{"Thiếu Lâm",CBTLMAX},
		{"Thiên Vương",CBTVMAX},
		{"Nga My",CBNMMAX},
		{"Thúy Yên",CBTYMAX},
		{"Ngũ Độc",CBNDMAX},
		{"Đường Môn",CBDMMAX},
		{"Cái Bang",CBCBMAX},
		{"Thiên Nhẫn",CBTNMAX},
		{"Võ Đang",CBVDMAX},
		{"Côn Lôn",CBCLMAX},
		{"Trở Lại",TrangBi},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end

function CBTLMAX()
for i = 1045,1047 do
AddGoldItem(0,i)
end
end

function CBTVMAX()
AddGoldItem(0,1048)
end

function CBNMMAX()
for i = 1049,1051 do
AddGoldItem(0,i)
end
end

function CBTYMAX()
AddGoldItem(0,1052)
AddGoldItem(0,1053)
end

function CBNDMAX()
AddGoldItem(0,1054)
AddGoldItem(0,1055)
end

function CBDMMAX()
AddGoldItem(0,1056)
AddGoldItem(0,1057)
end

function CBCBMAX()
AddGoldItem(0,1058)
end

function CBTNMAX()
for i = 1059,1061 do
AddGoldItem(0,i)
end
end

function CBVDMAX()
AddGoldItem(0,1062)
AddGoldItem(0,1063)
end

function CBCLMAX()
for i = 1064,1066 do
AddGoldItem(0,i)
end
end

--------------------------------------------------------------------------------------------------------

function AddEquipGoldOtherConfirm(tbKind)
	for nID = tbKind[1], tbKind[2] do
		AddGoldItem(0, nID)
	end
end

function AddEquipGoldBaseMaxOp2()
	if (CalcFreeItemCellCount() < 20) then
		Talk(1, "", "Hành trang không đủ 20 ô trống để nhận.")
	return end
	
	local n_Faction = GetLastFactionNumber();
	if (n_Faction < 0) then
		Talk(1, "", "Bạn chưa gia nhập môn phái, không thể nhận trang bị này")
	return end
	
	if (n_Faction > 9) then
		Talk(1, "", "Hiện tại chưa có trang bị hoàng kim môn phái nào nào cho <color=red>Hoa Sơn phái<color> cả!")
	return end
	
	local szTitle = "<dec>Bạn muốn nhận trang bị của môn phái nào?";
	local tbOption = {};
	local tb_Equip = HOANGKIMMONPHAIMAXOP;
	local tb_Faction = EQUIP_FACTION;
	for i = 0, (getn(tb_Equip)-0) do
		tinsert(tbOption, {format("Trang bị phái %s", tb_Faction[i]), AddEquipGoldConfirm3, {tb_Equip[i]}})
	end
		tinsert(tbOption, {"Kết thúc đối thoại."})
	CreateNewSayEx(szTitle, tbOption)
end

function AddEquipGoldConfirm3(tb_EquipFaction)
	local tb_Equip = tb_EquipFaction;
	local tb_Faction = EQUIP_FACTION;
	local tbOption = {};
	local szTitle = "<dec>Mời bạn chọn đường tấn công cơ bản?";
	for x, y in tb_Equip do
		tinsert(tbOption, {format("%s", x), AddEquipGoldSpecicalKind3, {tb_Equip[x]}})
	end
		tinsert(tbOption, {"Kết thúc đối thoại."})
	CreateNewSayEx(szTitle, tbOption)
end

function AddEquipGoldSpecicalKind3(tb_EquipKind)
	for nID = tb_EquipKind[1], tb_EquipKind[2] do
		local nIndex = AddGoldItem(0, nID)
		SetItemBindState(nIndex, -2)
		SetTask(5734,1)
	end
end

-- pEventType:Reg("Tính năng thử nghiệm", "Trang bị hoàng kim", TRANGBIHOANGKIM2);
-- pEventType:Reg("Lệnh bài Tân Thủ", "Trang bị hoàng kim", TRANGBIHOANGKIM2);