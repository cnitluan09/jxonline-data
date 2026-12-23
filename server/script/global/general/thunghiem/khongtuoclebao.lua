IncludeLib("ITEM")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\log.lua")
------------------------------------------
FREE_IDX = 10
LEVEL_IDX = 10

function An1()
	Say("Hãy Lựa Chọn Thuộc Tính",12,
		"Chuyển Hóa Sát Thương Thành Nội Lực/ChuyenHoaAn1",
		"Tăng Thân Pháp/TangThanPhapAn1",
		"Tăng Sinh Khí/TangSinhKhiAn1",
		"Tăng Kháng Độc/TangKhangDocAn1",
		"Tăng Kháng Hỏa/TangKhangHoaAn1",
		"Tăng Kháng Lôi/TangKhangLoiAn1",
		"Tăng Phòng Thủ/TangPhongThuAn1",
		"Tăng Kháng Băng/TangKhangBangAn1",
		"Thời Gian Làm Chậm/LamChamAn1",
		"Thời Gian Trúng Độc/TrungDocAn1",
		"Thời Gian Choáng/LamChoangAn1",
		"Trang Kế/TrangKeAn1",
		"Hủy Bỏ/No")
		
end

function TrangKeAn1()
	Say("Hãy Lựa Chọn Thuộc Tính",12,
	"Tăng Sát Thương Vật Lý ngoại công/SatThuongNgoaiAn1",
	"Tăng Sát Thương Vật Lý nội công/SatThuongNoiAn1",
	"Băng Sát Ngoại Công/BangSatNgoaiAn1",
	"Băng Sát Nội Công/BangSatNoiAn1",
	"Độc Sát Ngoại Công/DocSatNgoaiAn1",
	"Độc Sát Nôi Công/DocSatNoiAn1",
	"Hỏa Sát Ngoại Công/HoaSatNgoaiAn1",
	"Hỏa Sát Nội Công/HoaSatNoiAn1",
	"Lôi Sát Ngoại Công/LoiSatNgoaiAn1",
	"Lôi Sát Nội Công/LoiSatNoiAn1",
	"Quay Lại/An1",
	"Hủy Bỏ/No")
end
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function SatThuongNgoaiAn1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,201,LEVEL_IDX,0,0,0},nCount=1,tbParam={121,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function SatThuongNoiAn1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,201,LEVEL_IDX,0,0,0},nCount=1,tbParam={168,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function HoaSatNgoaiAn1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,201,LEVEL_IDX,3,0,0},nCount=1,tbParam={122,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function LoiSatNgoaiAn1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,201,LEVEL_IDX,4,0,0},nCount=1,tbParam={124,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end


function ChuyenHoaAn1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,201,LEVEL_IDX,1,0,0},nCount=1,tbParam={134,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TangThanPhapAn1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,201,LEVEL_IDX,3,0,0},nCount=1,tbParam={98,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TangSinhKhiAn1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,201,LEVEL_IDX,2,0,0},nCount=1,tbParam={99,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TangKhangDocAn1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,201,LEVEL_IDX,0,0,0},nCount=1,tbParam={101,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TangKhangHoaAn1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,201,LEVEL_IDX,2,0,0},nCount=1,tbParam={102,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TangKhangLoiAn1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,201,LEVEL_IDX,1,0,0},nCount=1,tbParam={103,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TangPhongThuAn1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,201,LEVEL_IDX,3,0,0},nCount=1,tbParam={104,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TangKhangBangAn1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,201,LEVEL_IDX,4,0,0},nCount=1,tbParam={105,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function LamChamAn1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,201,LEVEL_IDX,3,0,0},nCount=1,tbParam={106,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TrungDocAn1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,201,LEVEL_IDX,4,0,0},nCount=1,tbParam={108,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function LamChoangAn1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,201,LEVEL_IDX,2,0,0},nCount=1,tbParam={110,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function SatThuongDiemAn1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,201,LEVEL_IDX,0,0,0},nCount=1,tbParam={121,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function BangSatNgoaiAn1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,201,LEVEL_IDX,2,0,0},nCount=1,tbParam={123,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function BangSatNoiAn1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,201,LEVEL_IDX,2,0,0},nCount=1,tbParam={169,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function DocSatNgoaiAn1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,201,LEVEL_IDX,1,0,0},nCount=1,tbParam={125,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function DocSatNoiAn1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,201,LEVEL_IDX,1,0,0},nCount=1,tbParam={172,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function HoaSatNoiAn1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,201,LEVEL_IDX,3,0,0},nCount=1,tbParam={170,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function LoiSatNoiAn1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,201,LEVEL_IDX,4,0,0},nCount=1,tbParam={171,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end
----------------------------------------------------------------------------------------------------------------------------