
Include("\\script\\misc\\eventsys\\type\\npc.lua");
Include("\\script\\dailogsys\\dailogsay.lua");

TRANGBIKHAC = {
	["Hắc Thần"] 				= 	{3890, 3894},
}

TRANGBIHOANGKIM = {
	["Vô Danh"] 				= 	{141, 142},
	["Động Sát"] 			= 	{143, 146},
	["Định Quốc"] 			= 	{159, 163},
	["An Bang"] 				= 	{164, 167},
	["Thiên Hoàng"] 		= 	{168, 176},
	["Kim Phong"] 			= 	{177, 185},
	["Hiệp Cốt"] 				= 	{186, 189},
	["Như Tình"] 			= 	{190, 193},
	["Kim Quang"] 		= 	{194, 203},
	["Hồng ảnh"] 			= 	{204, 207},
};

HOANGKIMMONPHAI = {
	[0] = {
		["Thiếu Lâm (quyền)"] 				= 		{1, 5},
		["Thiếu Lâm (côn)"] 					= 		{6, 10},
		["Thiếu Lâm (đao)"] 					= 		{11, 15},
	},
	
	[1] = {
		["Thiên Vương (chùy)"] 			=	 		{16, 20},
		["Thiên Vương (thương)"]	 		=			{21, 25},
		["Thiên Vương (đao)"] 				= 		{26, 30},
	},
	
	[2] = {
		["Đường Môn (phi đao)"] 			= 		{71, 75},
		["Đường Môn (tụ tiễn"] 				= 		{76, 80},
		["Đường Môn (phi tiêu)"] 			= 		{81, 85},
		["Đường Môn (bẫy)"] 					= 		{86, 90},
	},
	
	[3] = {
		["Ngũ Độc (chưởng)"] 				= 		{56, 60},
		["Ngũ Độc (đao)"] 						= 		{61, 65},
		["Ngũ Độc (bùa)"] 						= 		{66, 70},
	},
	
	[4] = {
		["Nga My (kiếm)"] 						= 		{31, 35},
		["Nga My (chưởng)"]	 				= 		{36, 40},
		["Nga My (hỗ trợ)"] 					= 		{41, 45},
	},
	
	[5] = {
		["Thúy Yên (đao)"] 						= 		{46, 50},
		["Thúy Yên (song đao)"] 			= 		{51, 55},
	},
	
	[6] = {
		["Cái Bang (chưởng)"] 				= 		{91, 95},
		["Cái Bang (bổng)"] 					= 		{96, 100},
	},
	
	[7] = {
		["Thiên Nhẫn (kích)"] 				= 		{101, 105},
		["Thiên Nhẫn (đao)"] 					= 		{106, 110},
		["Thiên Nhẫn (bùa)"] 					= 		{111, 115},
	},
	
	[8] = {
		["Võ Đang (quyền)"] 					= 		{116, 120},
		["Võ Đang (kiếm)"] 					= 		{121, 125},
	},
	
	[9] = {
		["Côn Lôn (đao)"] 						= 		{126, 130},
		["Côn Lôn (sét)"] 						= 		{131, 135},
		["Côn Lôn (bùa)"] 						= 		{136, 140},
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

function TrangBiHoangKim()
	if (CalcFreeItemCellCount() < 20) then
		Talk(1, "", "Hành trang không đủ 20 ô trống để nhận.")
	return end
	
	local tb_Equip = TRANGBIHOANGKIM;
	local szTitle = "<dec>Bạn muốn nhận trang bị của môn phái nào?";
	local tbOption = {}
	for x, y in tb_Equip do
		tinsert(tbOption, {format("Trang bị %s", x), AddEquipGoldOtherConfirm,{tb_Equip[x]}})
	end
		tinsert(tbOption, {"Trang bị hoàng kim môn phái", AddEquipGoldBase})
		tinsert(tbOption, {"Trấn Bang Chi Bảo", TBCBMP})
		tinsert(tbOption, {"Kết thúc đối thoại."})
	CreateNewSayEx(szTitle, tbOption)
end

----------------------Nhận Trấn Bang Chi Bảo-------------------------------------------------------------
function TBCBMP()
local szTitle = "Xin chào <color=red>"..GetName().."<color>"
local tbOpt =
	{
		{"Thiếu Lâm",CBTL},
		{"Thiên Vương",CBTV},
		{"Nga My",CBNM},
		{"Thúy Yên",CBTY},
		{"Ngũ Độc",CBND},
		{"Đường Môn",CBDM},
		{"Cái Bang",CBCB},
		{"Thiên Nhẫn",CBTN},
		{"Võ Đang",CBVD},
		{"Côn Lôn",CBCL},
		{"Trở Lại",TrangBi},
		{"Thoát"},
	}
	CreateNewSayEx(szTitle, tbOpt)
end

function CBTL()

AddGoldItem(0,769)
AddGoldItem(0,771)
AddGoldItem(0,776)
end

function CBTV()
AddGoldItem(0,793)
end

function CBNM()
AddGoldItem(0,796)
AddGoldItem(0,801)
AddGoldItem(0,808)
end

function CBTY()
AddGoldItem(0,811)
AddGoldItem(0,816)
end

function CBND()
AddGoldItem(0,829)
AddGoldItem(0,834)
end

function CBDM()
AddGoldItem(0,843)
AddGoldItem(0,854)
end

function CBCB()
AddGoldItem(0,855)
end

function CBTN()
AddGoldItem(0,868)
AddGoldItem(0,874)
AddGoldItem(0,876)
end

function CBVD()
AddGoldItem(0,881)
AddGoldItem(0,888)
end

function CBCL()
AddGoldItem(0,891)
AddGoldItem(0,898)
AddGoldItem(0,901)
end

--------------------------------------------------------------------------------------------------------

function AddEquipGoldOtherConfirm(tbKind)
	for nID = tbKind[1], tbKind[2] do
		AddGoldItem(0, nID)
	end
end

function AddEquipGoldBase()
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
	local tb_Equip = HOANGKIMMONPHAI;
	local tb_Faction = EQUIP_FACTION;
	for i = 0, (getn(tb_Equip)-0) do
		tinsert(tbOption, {format("Trang bị phái %s", tb_Faction[i]), AddEquipGoldConfirm, {tb_Equip[i]}})
	end
		tinsert(tbOption, {"Kết thúc đối thoại."})
	CreateNewSayEx(szTitle, tbOption)
end

function AddEquipGoldConfirm(tb_EquipFaction)
	local tb_Equip = tb_EquipFaction;
	local tb_Faction = EQUIP_FACTION;
	local tbOption = {};
	local szTitle = "<dec>Mời bạn chọn đường tấn công cơ bản?";
	for x, y in tb_Equip do
		tinsert(tbOption, {format("%s", x), AddEquipGoldSpecicalKind, {tb_Equip[x]}})
	end
		tinsert(tbOption, {"Kết thúc đối thoại."})
	CreateNewSayEx(szTitle, tbOption)
end

function AddEquipGoldSpecicalKind(tb_EquipKind)
	for nID = tb_EquipKind[1], tb_EquipKind[2] do
		AddGoldItem(0, nID)
	end
end

-- pEventType:Reg("Tính năng thử nghiệm", "Trang bị hoàng kim", TrangBiHoangKim);
-- pEventType:Reg("Lệnh bài Tân Thủ", "Trang bị hoàng kim", TrangBiHoangKim);