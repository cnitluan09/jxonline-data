-- 

Include("\\script\\misc\\eventsys\\type\\npc.lua");
Include("\\script\\dailogsys\\dailogsay.lua");
Include("\\script\\global\\general\\thunghiem\\huyenthietlebao.lua");
Include("\\script\\global\\general\\thunghiem\\khongtuoclebao.lua");
Include("\\script\\global\\general\\thunghiem\\matnganlebao.lua");
Include("\\script\\global\\general\\thunghiem\\phudunglebao.lua");
Include("\\script\\global\\general\\thunghiem\\chusalebao.lua");
Include("\\script\\global\\general\\thunghiem\\chungnhulebao.lua");
TAB_OPTION = {
	["Vũ khí"] = {
		["Kiếm"] 			= {0,0,0},
		["Đao"] 				= {0,0,1},
		["Bổng"] 			= {0,0,2},
		["Thương"] 		= {0,0,3},
		["Chùy"] 			= {0,0,4},
		["Song Đao"] 	= {0,0,5},
		["Phi Tiêu"] 		= {0,1,0},
		["Phi Đao"] 		= {0,1,1},
		["Tụ Tiễn"] 		= {0,1,2},
	},
	
	["Y Phục"] = {
		["Thất Bảo Cà Sa"] 						= {0,2,0},
		["Chân Vũ Thánh Y"] 					= {0,2,1},
		["Thiên Nhẫn Mật Trang"] 		= {0,2,2},
		["Giáng Sa Bào"] 							= {0,2,3},
		["Đường Nghê Giáp"] 					= {0,2,4},
		["Vạn Lưu Quy Tông Y"] 			= {0,2,5},
		["Tuyền Long Bào"] 					= {0,2,6},
		["Long Tiêu Đạo Y"] 					= {0,2,8},
		["Cửu Vĩ Bạch Hồ Trang"] 		= {0,2,9},
		["Trầm Hương Sam"] 					= {0,2,10},
		["Tích Lịch Kim Phụng Giáp"] 	= {0,2,11},
		["Vạn Chúng Tề Tâm Y"] 			= {0,2,12},
		["Lưu Tiên Quần"] 						= {0,2,13},
	},
	
	["Nón"] = {
		["Tỳ Lô Mão"] 								=	{0,7,0},
		["Ngũ Lão Quán"] 						=	{0,7,1},
		["Tu La Phát Kết"] 						=	{0,7,2},
		["Thông Thiên Phát Quán"] 		=	{0,7,3},
		["Yểm Nhật Khôi"] 						=	{0,7,4},
		["Trích Tinh Hoàn"] 					=	{0,7,5},
		["Ô Tàm Mão"]								=	{0,7,6},
		["Quan Âm Phát Quán"]				=	{0,7,7},
		["Âm Dương Vô Cực Quán"]		=	{0,7,8},
		["Huyền Tê Diện Tráo"]				=	{0,7,9},
		["Long Huyết Đầu Hoàn"]			=	{0,7,10},
		["Long Lân Khôi"]						=	{0,7,11},
		["Thanh Tinh Thoa"] 					=	{0,7,12},
		["Kim Phụng Triển Sí"] 				=	{0,7,13},
	},
	
	["Hộ Uyển"] = {
		["Long Phụng Huyết Ngọc Trạc"]		=	{0,8,0},
		["Thiên Tàm Hộ Uyển"]						=	{0,8,1},
	},
	
	["Thắt lưng"] = {
		["Thiên Tàm Yêu Đái"]				=	{0,6,0},
		["Bạch Kim Yêu Đái"]					=	{0,6,1},
	},
	
	["Giày"] = {
		["Cửu Tiết Xương Vĩ Ngoa"]		=	{0,5,0},
		["Thiên Tàm Ngoa"]					=	{0,5,1},
		["Kim Lũ Hài"]								=	{0,5,2},
		["Phi Phụng Ngoa"]						=	{0,5,3},
	},
};

function TrangBiTim()
	local tbSay = {"<dec>Bạn muốn nhận hỗ trợ nào?"};
		tinsert(tbSay, "Phôi đồ tím 6 dòng/AddEquipPurpleNoParam")
		tinsert(tbSay, "Huyền Tinh Khoáng Thạch/HuyenTinh")
		tinsert(tbSay, "Khoáng thạch đã có thuộc tính/KhoangThach2")
		tinsert(tbSay, "Khoáng thạch chưa có thuộc tính/KhoangThach")
		tinsert(tbSay, "Thủy tinh/ThuyTinh")
		tinsert(tbSay, "Phúc Duyên/PhucDuyen")
		tinsert(tbSay, "Kết thúc đối thoại./no")
	CreateTaskSay(tbSay)
end

function TrangBiTim2()
	local tbSay = {"<dec>Bạn muốn nhận hỗ trợ nào?"};
		tinsert(tbSay, "Phôi đồ tím 6 dòng/AddEquipPurpleNoParam")
		tinsert(tbSay, "Huyền Tinh Khoáng Thạch/HuyenTinh")
		tinsert(tbSay, "Khoáng thạch đã có thuộc tính/KhoangThach2")
		tinsert(tbSay, "Khoáng thạch chưa có thuộc tính/KhoangThach")
		--tinsert(tbSay, "Thủy tinh/ThuyTinh")
		--tinsert(tbSay, "Phúc Duyên/PhucDuyen")
		tinsert(tbSay, "Kết thúc đối thoại./no")
	CreateTaskSay(tbSay)
end

function KhoangThach2()
	local tbSay = {"<dec>Bạn muốn nhận hỗ trợ nào?"};
		tinsert(tbSay, "Hiện 1/Hien1")
		tinsert(tbSay, "ẩn 1/An1")
		tinsert(tbSay, "Hiện 2/Hien2")
		tinsert(tbSay, "ẩn 2/An2")
		tinsert(tbSay, "Hiện 3/Hien3")
		tinsert(tbSay, "ẩn 3/An3")
		tinsert(tbSay, "Kết thúc đối thoại./no")
	CreateTaskSay(tbSay)
end

function PhucDuyen()
	if (CalcFreeItemCellCount() < 3) then
		Talk(1, "", "Hành trang của bạn không đủ 3 ô trống.")
	return end
	
	for nID = 122, 124 do
		AddItem(6,1, nID, 0,0,0)
	end
end

function ThuyTinh()
	if (CalcFreeItemCellCount() < 3) then
		Talk(1, "", "Hành trang của bạn không đủ 3 ô trống.")
	return end
	
	for nID = 238, 240 do
		AddItem(4, nID, 1, 0,0,0)
	end
end

function KhoangThach()
	if (CalcFreeItemCellCount() < 20) then
		Talk(1, "", "Hành trang của bạn không đủ 20 ô trống.")
	return end
	
	for i = 1, 10 do
		AddItem(6,1,149,1,0,0,0)
		AddItem(6,1,150,1,0,0,0)
		AddItem(6,1,150,1,1,0,0)
		AddItem(6,1,150,1,2,0,0)
		AddItem(6,1,150,1,3,0,0)
		AddItem(6,1,150,1,4,0,0)

		AddItem(6,1,151,1,0,0,0)
		AddItem(6,1,152,1,0,0,0)
		AddItem(6,1,152,1,1,0,0)
		AddItem(6,1,152,1,2,0,0)
		AddItem(6,1,152,1,3,0,0)
		AddItem(6,1,152,1,4,0,0)

		AddItem(6,1,153,1,0,0,0)
		AddItem(6,1,154,1,0,0,0)
		AddItem(6,1,154,1,1,0,0)
		AddItem(6,1,154,1,2,0,0)
		AddItem(6,1,154,1,3,0,0)
		AddItem(6,1,154,1,4,0,0)
	end
end

function HuyenTinh()
	if (CalcFreeItemCellCount() < 20) then
		Talk(1, "", "Hành trang của bạn không đủ 20 ô trống.")
	return end
	for i = 1, 10 do
		for k = 1, 10 do
			AddItem(6,1,147,k,0,0,0);
		end
	end
end

function AddEquipPurpleNoParam()
	if (CalcFreeItemCellCount() < 20) then
		Talk(1, "", "Hành trang của bạn không đủ 20 ô trống.")
	return end
	local tbEquip = TAB_OPTION;
	local szTitle = "Ngươi muốn nhận loại nào?"
	local tbOption = {};
	for x, y in tbEquip do
		tinsert(tbOption, {format("%s", x), EquipPurpleConfirm,{tbEquip[x]}})
	end
		tinsert(tbOption, {"Kết thúc đối thoại."})
	CreateNewSayEx(szTitle, tbOption)
end

function EquipPurpleConfirm(tbEquip)
	local szTitle = "Ngươi muốn nhận loại nào?"
	local tbOption = {};
	for x, y in tbEquip do
		tinsert(tbOption, {format("%s", x), EquipPurpleOK,{tbEquip[x]}})
	end
		tinsert(tbOption, {"Kết thúc đối thoại."})
	CreateNewSayEx(szTitle, tbOption)
end

function EquipPurpleOK(tbEquip)
	for i = 0, 4 do
		AddQualityItem(2,tbEquip[1], tbEquip[2], tbEquip[3], 10, i, 0, -1,-1,-1,-1,-1,-1)
	end
end

-- pEventType:Reg("Tính năng thử nghiệm", "Trang bị đồ tím", TrangBiTim);
-- pEventType:Reg("Lệnh bài Tân Thủ", "Trang bị đồ tím", TrangBiTim);