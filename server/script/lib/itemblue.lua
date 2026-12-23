-- Author by AloneScript (Linh Em)
-- Date: 09/09/2018 - 21:24
-- Script: Nhận trang bị xanh
-- Function: GetItemBlue()

Include("\\script\\dailogsys\\dailogsay.lua")

ITEM_BLUE = {
	["Dây chuyền"] = {
		{szName="Toàn Thạch Hạng Liên", tbProp={0,4,0}, nWidth=2, nHeight=1},
		{szName="Lục Phỉ Thúy Hộ Thân Phù", tbProp={0,4,1}, nWidth=2, nHeight=1},
	},
	
	["Giáp y"] = {
		{szName="Thất Bảo Cà Sa", tbProp={0,2,0}, nWidth=2, nHeight=3},
		{szName="Chân Vũ Thánh Y", tbProp={0,2,1}, nWidth=2, nHeight=3},
		{szName="Thiên Nhẫn Mật Trang", tbProp={0,2,2}, nWidth=2, nHeight=3},
		{szName="Giáng Sa Bào", tbProp={0,2,3}, nWidth=2, nHeight=3},
		{szName="Đường Nghê Giáp", tbProp={0,2,4}, nWidth=2, nHeight=3},
		{szName="Vạn Lưu Quy Tông Y", tbProp={0,2,5}, nWidth=2, nHeight=3},
		{szName="Tuyền Long Bào", tbProp={0,2,6}, nWidth=2, nHeight=3},
		{szName="Long Tiêu Đạo Y", tbProp={0,2,8}, nWidth=2, nHeight=3},
		{szName="Cửu Vĩ Bạch Hồ Trang", tbProp={0,2,9}, nWidth=2, nHeight=3},
		{szName="Tích Lịch Kim Phụng Giáp", tbProp={0,2,11}, nWidth=2, nHeight=3},
		{szName="Vạn Chúng Tề Tâm Y", tbProp={0,2,12}, nWidth=2, nHeight=3},
		{szName="Lưu Tiên Quần", tbProp={0,2,13}, nWidth=2, nHeight=3},
	},
	
	["Thắt lưng"] = {
		{szName="Thiên Tàm Yêu Đái", tbProp={0,6,0}, nWidth=2, nHeight=1},
		{szName="Bạch Kim Yêu Đái", tbProp={0,6,1}, nWidth=2, nHeight=1},
	},
	
	["Giày"] = {
		{szName="Cửu Tiết Xương Vĩ Ngoa", tbProp={0,5,0}, nWidth=2, nHeight=2},
		{szName="Thiên Tàm Ngoa", tbProp={0,5,1}, nWidth=2, nHeight=2},
		{szName="Kim Lũ hài", tbProp={0,5,2}, nWidth=2, nHeight=2},
		{szName="Phi Phụng Ngoa", tbProp={0,5,3}, nWidth=2, nHeight=2},
	},
	
	["Bao tay"] = {
		{szName="Long Phụng Huyết Ngọc Trạc", tbProp={0,8,0}, nWidth=1, nHeight=2},
		{szName="Thiên Tàm Hộ Uyển", tbProp={0,8,1}, nWidth=1, nHeight=2},
	},
	
	["Nón"] = {
		{szName="Tỳ Lô Mão", tbProp={0,7,0}, nWidth=2, nHeight=2},
		{szName="Ngũ Lão Quán", tbProp={0,7,1}, nWidth=2, nHeight=2},
		{szName="Tu La Phát Kết", tbProp={0,7,2}, nWidth=2, nHeight=2},
		{szName="Thông Thiên Phát Quán", tbProp={0,7,3}, nWidth=2, nHeight=2},
		{szName="Yểm Nhật Khôi", tbProp={0,7,4}, nWidth=2, nHeight=2},
		{szName="Trích Tinh Hoàn", tbProp={0,7,5}, nWidth=2, nHeight=2},
		{szName="Ô Tàm Mão", tbProp={0,7,6}, nWidth=2, nHeight=2},
		{szName="Quan Âm Phát Quán", tbProp={0,7,7}, nWidth=2, nHeight=2},
		{szName="Âm Dương Vô Cực Quán", tbProp={0,7,8}, nWidth=2, nHeight=2},
		{szName="Huyền Tê Diện Tráo", tbProp={0,7,9}, nWidth=2, nHeight=2},
		{szName="Long Huyết Đầu Hoàn", tbProp={0,7,10}, nWidth=2, nHeight=2},
		{szName="Long Lân Khôi", tbProp={0,7,11}, nWidth=2, nHeight=2},
		{szName="Thanh Tinh Thoa", tbProp={0,7,12}, nWidth=2, nHeight=2},
		{szName="Kim Phụng Triển Sí", tbProp={0,7,13}, nWidth=2, nHeight=2},
	},
	
	["Ngọc bội"] = {
		{szName="Long Tiên Hương Nang", tbProp={0,9,0}, nWidth=1, nHeight=2},
		{szName="Dương Chi Bạch Ngọ", tbProp={0,9,1}, nWidth=1, nHeight=2},
	},
	
	["Nhẫn"] = {
		{szName="Toàn Thạch Giới Chỉ", tbProp={0,3,0}, nWidth=1, nHeight=1},
	},
	
	["Vũ khí cận chiến"] = {
		{szName="Huyền Thiết Kiếm", tbProp={0,0,0}, nWidth=1, nHeight=3},
		{szName="Đại Phong Đao", tbProp={0,0,1}, nWidth=1, nHeight=3},
		{szName="Kim Cô Bổng", tbProp={0,0,2}, nWidth=1, nHeight=3},
		{szName="Phá Thiên Kích", tbProp={0,0,3}, nWidth=1, nHeight=4},
		{szName="Phá Thiên chùy", tbProp={0,0,4}, nWidth=2, nHeight=2},
		{szName="Thôn Nhật Trãm", tbProp={0,0,5}, nWidth=2, nHeight=3},
	},
	
	["Vũ khí tầm xa"] = {
		{szName="Bá Vương Tiêu", tbProp={0,1,0}, nWidth=1, nHeight=1},
		{szName="Toái Nguyệt Đao", tbProp={0,1,1}, nWidth=1, nHeight=1},
		{szName="Khổng Tước Linh", tbProp={0,1,2}, nWidth=2, nHeight=2},
	},
}

SAYENDNOW = {"Kết thúc đối thoại.", no};

function GetItemBlue()
	local szTitle = "Bạn muốn lấy trang bị loại nào?"
	local tbOpt = {};
	for x, y in ITEM_BLUE do
		tinsert(tbOpt, {x, GoTypeGetItemBlue, {x}})
	end
	tinsert(tbOpt, SAYENDNOW)
	CreateNewSayEx(szTitle, tbOpt)
end

function GoTypeGetItemBlue(szKind)
	local szTitle = "Bạn muốn lấy trang bị kiểu nào?";
	local tbOpt = {};
	for i = 1, getn(ITEM_BLUE[szKind]) do
		tinsert(tbOpt, {ITEM_BLUE[szKind][i].szName, GoSeriesGetItemBlue, {szKind, i}})
	end
	tinsert(tbOpt, SAYENDNOW)
	CreateNewSayEx(szTitle, tbOpt)
end

function GoSeriesGetItemBlue(szKind, nType)
	local szTitle = "Bạn muốn lấy trang bị hệ nào?";
	local tbOpt = {};
		tinsert(tbOpt, {"Kim", GoInputCountGetItemBlue, {szKind, nType, 0}})
		tinsert(tbOpt, {"Mộc", GoInputCountGetItemBlue, {szKind, nType, 1}})
		tinsert(tbOpt, {"Thủy", GoInputCountGetItemBlue, {szKind, nType, 2}})
		tinsert(tbOpt, {"Hỏa", GoInputCountGetItemBlue, {szKind, nType, 3}})
		tinsert(tbOpt, {"Thổ", GoInputCountGetItemBlue, {szKind, nType, 4}})
	tinsert(tbOpt, SAYENDNOW)
	CreateNewSayEx(szTitle, tbOpt)
end

function GoInputCountGetItemBlue(szKind, nType, nSeries)
	g_AskClientNumberEx(0, 10, "Nhập số lượng:", {GoGetItemBlue, {szKind, nType, nSeries}})
end

function GoGetItemBlue(szKind, nType, nSeries, nCount)
	local nWidth = ITEM_BLUE[szKind][nType].nWidth
	local nHeight = ITEM_BLUE[szKind][nType].nHeight
	local nCountRoom = CountFreeRoomByWH(nWidth,nHeight)
	if (nCountRoom < nCount) then
		Talk(1, "", format("Hành trang của bạn không đủ %d (%dx%d) chỗ trống.", nCountRoom, nWidth,nHeight))
	return end
	local tbItemBlue = ITEM_BLUE[szKind][nType].tbProp;
	for i = 1, nCount do
		--AddItem(tbItemBlue[1], tbItemBlue[2], tbItemBlue[3], 10, nSeries, 250, 10)
		AddItemEx(0,random(),0,tbItemBlue[1],tbItemBlue[2],tbItemBlue[3],10,nSeries,127,10,10,10,10,10,10,0)
		
	end
end