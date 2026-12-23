-- Các hàm nhận điểm


IncludeLib("SETTING")
Include("\\script\\lib\\alonelib.lua");
Include("\\script\\global\\fuyuan.lua")
Include("\\script\\misc\\eventsys\\type\\npc.lua");

TAB_THUCUOI = {
	{szName="Ô Vân Đạp Tuyết", tbProp={0,10,5,6,0,0}, nWidth=2, nHeight=3},
	{szName="Xích Thố", tbProp={0,10,5,7,0,0}, nWidth=2, nHeight=3},
	{szName="Tuyệt ảnh", tbProp={0,10,5,8,0,0}, nWidth=2, nHeight=3},
	{szName="Đích Lô", tbProp={0,10,5,9,0,0}, nWidth=2, nHeight=3},
	{szName="Chiếu Dạ Ngọc Sư Tử", tbProp={0,10,5,10,0,0}, nWidth=2, nHeight=3},
	{szName="Phi Vân", tbProp={0,10,8,10,0,0}, nWidth=2, nHeight=3},
	{szName="Bôn Tiêu", tbProp={0,10,6,10,0,0}, nWidth=2, nHeight=3},
	{szName="Phiên Vũ", tbProp={0,10,7,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Xích Long Câu", tbProp={0,10,9,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Siêu Quang", tbProp={0,10,13,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Kim Tinh Hổ Vương", tbProp={0,10,14,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Hỏa Tinh Kim Hổ Vương", tbProp={0,10,15,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Kim Tinh Bạch Hổ Vương", tbProp={0,10,16,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Long Tinh Hắc Hổ Vương", tbProp={0,10,17,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Hãn Huyết Long Câu", tbProp={0,10,18,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Phong Vân Bạch Mã", tbProp={0,10,19,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Phong Vân Chiến Mã", tbProp={0,10,20,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Phong Vân Thần Mã", tbProp={0,10,21,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Sư tử", tbProp={0,10,22,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Lạc đà", tbProp={0,10,23,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Dương Đà", tbProp={0,10,24,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Hươu đốm", tbProp={0,10,25,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Dương Sa", tbProp={0,10,26,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Ngự Phong", tbProp={0,10,27,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Truy điện", tbProp={0,10,28,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Lưu Tinh", tbProp={0,10,29,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Xích Long Câu", tbProp={0,10,30,10,0,0}, nWidth=2, nHeight=3},
};

TAB_THUCUOI2 = {
	{szName="Ô Vân Đạp Tuyết", tbProp={0,10,5,6,0,0}, nWidth=2, nHeight=3},
	{szName="Xích Thố", tbProp={0,10,5,7,0,0}, nWidth=2, nHeight=3},
	{szName="Tuyệt ảnh", tbProp={0,10,5,8,0,0}, nWidth=2, nHeight=3},
	{szName="Đích Lô", tbProp={0,10,5,9,0,0}, nWidth=2, nHeight=3},
	{szName="Chiếu Dạ Ngọc Sư Tử", tbProp={0,10,5,10,0,0}, nWidth=2, nHeight=3},
	{szName="Phi Vân", tbProp={0,10,8,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Bôn Tiêu", tbProp={0,10,6,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Phiên Vũ", tbProp={0,10,7,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Xích Long Câu", tbProp={0,10,9,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Siêu Quang", tbProp={0,10,13,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Kim Tinh Hổ Vương", tbProp={0,10,14,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Hỏa Tinh Kim Hổ Vương", tbProp={0,10,15,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Kim Tinh Bạch Hổ Vương", tbProp={0,10,16,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Long Tinh Hắc Hổ Vương", tbProp={0,10,17,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Hãn Huyết Long Câu", tbProp={0,10,18,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Phong Vân Bạch Mã", tbProp={0,10,19,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Phong Vân Chiến Mã", tbProp={0,10,20,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Phong Vân Thần Mã", tbProp={0,10,21,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Sư tử", tbProp={0,10,22,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Lạc đà", tbProp={0,10,23,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Dương Đà", tbProp={0,10,24,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Hươu đốm", tbProp={0,10,25,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Dương Sa", tbProp={0,10,26,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Ngự Phong", tbProp={0,10,27,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Truy điện", tbProp={0,10,28,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Lưu Tinh", tbProp={0,10,29,10,0,0}, nWidth=2, nHeight=3},
	--{szName="Xích Long Câu", tbProp={0,10,30,10,0,0}, nWidth=2, nHeight=3},
};

function ThuCuoi()
	local tbThuCuoi = TAB_THUCUOI;
	AddItemByTable("Mời bạn chọn loại thú cưỡi:", tbThuCuoi)
end

function ThuCuoi2()
	local tbThuCuoi = TAB_THUCUOI2;
	AddItemByTable("Mời bạn chọn loại thú cưỡi:", tbThuCuoi)
end

-- pEventType:Reg("Tính năng thử nghiệm", "Thú cưỡi", ThuCuoi);
-- pEventType:Reg("Lệnh bài Tân Thủ", "Thú cưỡi", ThuCuoi);