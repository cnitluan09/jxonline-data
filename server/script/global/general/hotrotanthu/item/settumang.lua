Include("\\script\\dailogsys\\dailogsay.lua")

EQUIP_TUMANG = {
	[0] = {
		["Thiếu Lâm Quyền"] 					= 		{1825, 1834},
		["Thiếu Lâm Bổng"] 					= 		{1835, 1844},
		["Thiếu Lâm Đao"] 						=		 	{1845, 1854},
	},
	[1] = {
		["Thiên Vương Chùy"] 				= 		{1855, 1864},
		["Thiên Vương Thương"] 			= 		{1865, 1874},
		["Thiên Vương Đao"] 					=			{1875, 1884},
	},
	[4] = {
		["Nga My Kiếm"] 						= 		{1885, 1894},
		["Nga My Chưởng"] 					= 		{1895, 1904},
	},
	[5] = {
		["Thúy Yên Đao"] 						= 		{1905, 1914},
		["Thúy Yên Song Đao"] 				= 		{1915, 1924},
	},
	[3] = {
		["Ngũ Độc Chưởng"] 					= 		{1925, 1934},
		["Ngũ Độc Đao"] 							= 		{1935, 1944},
	},
	[2] = {
		["Đường Môn Phi Đao"] 			= 		{1945, 1954},
		["Đường Môn Tụ Tiễn"] 			= 		{1955, 1964},
		["Đường Môn Phi Tiêu"] 			=			{1965, 1974},
	},
	[6] = {
		["Cái Bang Chưởng"] 					= 		{1975, 1984},
		["Cái Bang Côn"] 						= 		{1985, 1994},
	},
	[7] = {
		["Thiên Nhẫn Kích"] 					= 		{1995, 2004},
		["Thiên Nhẫn Đao"] 					= 		{2005, 2014},
	},
	[8] = {
		["Võ Đang Quyền"] 					= 		{2015, 2024},
		["Võ Đang Kiếm"] 						= 		{2025, 2034},
	},
	[9] = {
		["Côn Lôn Đao"] 							= 		{2035, 2044},
		["Côn Lôn Kiếm"] 						= 		{2045, 2054},
	},
	[10] = {
		["Hoa Sơn Khí Tông"] 				= 		{4713, 4722},
		["Hoa Sơn Kiếm Tông"] 				= 		{4723, 473},
	},
};

function main(nItemIndex)
	local  nFaction = GetLastFactionNumber();
	if not (EQUIP_TUMANG[nFaction]) then
		Talk(1, "", "Môn phái của bạn chưa có trong danh sách.")
	return 1 end
	AddEquipGoldConfirm(nItemIndex, EQUIP_TUMANG[nFaction],-2)
return 1; end;

function AddEquipGoldSpecical(nTableEquip)
	if (CalcFreeItemCellCount() < 50) then
		Talk(1, "", "Hành trang không đủ 50 ô trống để nhận.")
	return 1; end;
	
	local n_Faction = GetLastFactionNumber();
	if (n_Faction < 0) then
		Talk(1, "", "Bạn chưa gia nhập môn phái, không thể nhận trang bị này")
	return 1; end;
	
	local szTitle = "<dec><npc>Bạn muốn nhận trang bị của môn phái nào?";
	local tbOption = {};
	local tb_Equip = nTableEquip;
	local tb_Faction = TAB_EQUIP_FACTION;
	for i = 0, getn(tb_Equip) do
		tinsert(tbOption, {format("Trang bị phái %s", tb_Faction[i]), AddEquipGoldConfirm, {tb_Equip[i]}})
	end
		tinsert(tbOption, {"Kết thúc đối thoại."})
	CreateNewSayEx(szTitle, tbOption)
end

function AddEquipGoldConfirm(nItemIndex,tb_EquipFaction, nBindState)
	nBindState = nBindState or 0;
	if (CalcFreeItemCellCount() < 50) then
		Talk(1, "", "Hành trang không đủ 50 ô trống để nhận.")
	return 1; end;
	local tb_Equip = tb_EquipFaction;
	local tb_Faction = TAB_EQUIP_FACTION;
	local tbOption = {};
	local szTitle = "<dec><npc>Mời bạn chọn đường tấn công cơ bản?";
	for x, y in tb_Equip do
		tinsert(tbOption, {format("%s", x), AddEquipGoldSpecicalKind, {nItemIndex,tb_Equip[x], nBindState}})
	end
		tinsert(tbOption, {"Kết thúc đối thoại."})
	CreateNewSayEx(szTitle, tbOption)
end

function AddEquipGoldSpecicalKind(nItemIndex,tb_EquipKind, nBindState)
	for nID = tb_EquipKind[1], tb_EquipKind[2] do
		local nGold = AddGoldItem(0, nID);
		if (nBindState ~= 0) then
			SetItemBindState(nGold, nBindState);
		end
	end
	
	RemoveItemByIndex(nItemIndex);
end
