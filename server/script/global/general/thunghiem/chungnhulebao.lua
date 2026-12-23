IncludeLib("ITEM")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\log.lua")
------------------------------------------
FREE_IDX = 10
LEVEL_IDX = 10


function An3()
		Say("Hãy Lựa Chọn Thuộc Tính",12,
		"Chuyển Hóa Sát Thương Thành Nội Lực/ChuyenHoaAn3",
		"Tăng Thân Pháp/TangThanPhapAn3",
		"Tăng Sinh Khí/TangSinhKhiAn3",
		"Tăng Kháng Độc/TangKhangDocAn3",
		"Tăng Kháng Hỏa/TangKhangHoaAn3",
		"Tăng Kháng Lôi/TangKhangLoiAn3",
		"Tăng Phòng Thủ/TangPhongThuAn3",
		"Tăng Kháng Băng/TangKhangBangAn3",
		"Thời Gian Làm Chậm/LamChamAn3",
		"Thời Gian Trúng Độc/TrungDocAn3",
		"Thời Gian Choáng/LamChoangAn3",
		"Trang Kế/TrangKeAn3",
		"Hủy Bỏ/No")
		
end

function TrangKeAn3()
	Say("Hãy Lựa Chọn Thuộc TínhAn3",12,
	"Tăng Sát Thương Vật Lý ngoại công/SatThuongNgoaiAn3",
	"Tăng Sát Thương Vật Lý nội công/SatThuongNoiAn3",
	"Băng Sát Ngoại Công/BangSatNgoaiAn3",
	"Băng Sát Nội Công/BangSatNoiAn3",
	"Độc Sát Ngoại Công/DocSatNgoaiAn3",
	"Độc Sát Nôi Công/DocSatNoiAn3",
	"Hỏa Sát Ngoại Công/HoaSatNgoaiAn3",
	"Hỏa Sát Nội Công/HoaSatNoiAn3",
	"Lôi Sát Ngoại Công/LoiSatNgoaiAn3",
	"Lôi Sát Nội Công/LoiSatNoiAn3",
	"Quay Lại/An3",
	"Hủy Bỏ/No")
end
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function SatThuongNgoaiAn3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,205,LEVEL_IDX,0,0,0},nCount=1,tbParam={121,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function SatThuongNoiAn3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,205,LEVEL_IDX,0,0,0},nCount=1,tbParam={168,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function HoaSatNgoaiAn3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,205,LEVEL_IDX,3,0,0},nCount=1,tbParam={122,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function LoiSatNgoaiAn3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,205,LEVEL_IDX,4,0,0},nCount=1,tbParam={124,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end




function ChuyenHoaAn3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,205,LEVEL_IDX,1,0,0},nCount=1,tbParam={134,0,0,0,0,0}},"Chung Nhũ Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TangThanPhapAn3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,205,LEVEL_IDX,3,0,0},nCount=1,tbParam={98,0,0,0,0,0}},"Chung Nhũ Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TangSinhKhiAn3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,205,LEVEL_IDX,2,0,0},nCount=1,tbParam={99,0,0,0,0,0}},"Chung Nhũ Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TangKhangDocAn3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,205,LEVEL_IDX,0,0,0},nCount=1,tbParam={101,0,0,0,0,0}},"Chung Nhũ Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TangKhangHoaAn3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,205,LEVEL_IDX,2,0,0},nCount=1,tbParam={102,0,0,0,0,0}},"Chung Nhũ Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TangKhangLoiAn3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,205,LEVEL_IDX,1,0,0},nCount=1,tbParam={103,0,0,0,0,0}},"Chung Nhũ Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TangPhongThuAn3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,205,LEVEL_IDX,3,0,0},nCount=1,tbParam={104,0,0,0,0,0}},"Chung Nhũ Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TangKhangBangAn3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,205,LEVEL_IDX,4,0,0},nCount=1,tbParam={105,0,0,0,0,0}},"Chung Nhũ Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function LamChamAn3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,205,LEVEL_IDX,3,0,0},nCount=1,tbParam={106,0,0,0,0,0}},"Chung Nhũ Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TrungDocAn3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,205,LEVEL_IDX,4,0,0},nCount=1,tbParam={108,0,0,0,0,0}},"Chung Nhũ Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function LamChoangAn3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,205,LEVEL_IDX,2,0,0},nCount=1,tbParam={110,0,0,0,0,0}},"Chung Nhũ Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function SatThuongDiemAn3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,205,LEVEL_IDX,0,0,0},nCount=1,tbParam={121,0,0,0,0,0}},"Chung Nhũ Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function BangSatNgoaiAn3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,205,LEVEL_IDX,2,0,0},nCount=1,tbParam={123,0,0,0,0,0}},"Chung Nhũ Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function BangSatNoiAn3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,205,LEVEL_IDX,2,0,0},nCount=1,tbParam={169,0,0,0,0,0}},"Chung Nhũ Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function DocSatNgoaiAn3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,205,LEVEL_IDX,1,0,0},nCount=1,tbParam={125,0,0,0,0,0}},"Chung Nhũ Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function DocSatNoiAn3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,205,LEVEL_IDX,1,0,0},nCount=1,tbParam={172,0,0,0,0,0}},"Chung Nhũ Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function HoaSatNoiAn3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,205,LEVEL_IDX,3,0,0},nCount=1,tbParam={170,0,0,0,0,0}},"Chung Nhũ Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function LoiSatNoiAn3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,205,LEVEL_IDX,4,0,0},nCount=1,tbParam={171,0,0,0,0,0}},"Chung Nhũ Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end
----------------------------------------------------------------------------------------------------------------------------