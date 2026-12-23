IncludeLib("ITEM")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\log.lua")
------------------------------------------
FREE_IDX = 10
LEVEL_IDX = 10

function An2()
		Say("Hãy Lựa Chọn Thuộc Tính",12,
		"Chuyển Hóa Sát Thương Thành Nội Lực/ChuyenHoaAn2",
		"Tăng Thân Pháp/TangThanPhapAn2",
		"Tăng Sinh Khí/TangSinhKhiAn2",
		"Tăng Kháng Độc/TangKhangDocAn2",
		"Tăng Kháng Hỏa/TangKhangHoaAn2",
		"Tăng Kháng Lôi/TangKhangLoiAn2",
		"Tăng Phòng Thủ/TangPhongThuAn2",
		"Tăng Kháng Băng/TangKhangBangAn2",
		"Thời Gian Làm Chậm/LamChamAn2",
		"Thời Gian Trúng Độc/TrungDocAn2",
		"Thời Gian Choáng/LamChoangAn2",
		"Trang Kế/TrangKeAn2",
		"Hủy Bỏ/No")
		
end

function TrangKeAn2()
	Say("Hãy Lựa Chọn Thuộc Tính",12,
	"Tăng Sát Thương Vật Lý ngoại công/SatThuongNgoaiAn2",
	"Tăng Sát Thương Vật Lý nội công/SatThuongNoiAn2",
	"Băng Sát Ngoại Công/BangSatNgoaiAn2",
	"Băng Sát Nội Công/BangSatNoiAn2",
	"Độc Sát Ngoại Công/DocSatNgoaiAn2",
	"Độc Sát Nôi Công/DocSatNoiAn2",
	"Hỏa Sát Ngoại Công/HoaSatNgoaiAn2",
	"Hỏa Sát Nội Công/HoaSatNoiAn2",
	"Lôi Sát Ngoại Công/LoiSatNgoaiAn2",
	"Lôi Sát Nội Công/LoiSatNoiAn2",
	"Quay Lại/An2",
	"Hủy Bỏ/No")
end
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function SatThuongNgoaiAn2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,203,LEVEL_IDX,0,0,0},nCount=1,tbParam={121,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function SatThuongNoiAn2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,203,LEVEL_IDX,0,0,0},nCount=1,tbParam={168,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function HoaSatNgoaiAn2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,203,LEVEL_IDX,3,0,0},nCount=1,tbParam={122,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function LoiSatNgoaiAn2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,203,LEVEL_IDX,4,0,0},nCount=1,tbParam={124,0,0,0,0,0}},"Khổng Tước Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end


function ChuyenHoaAn2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,203,LEVEL_IDX,1,0,0},nCount=1,tbParam={134,0,0,0,0,0}},"Phù Dung Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TangThanPhapAn2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,203,LEVEL_IDX,3,0,0},nCount=1,tbParam={98,0,0,0,0,0}},"Phù Dung Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TangSinhKhiAn2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,203,LEVEL_IDX,2,0,0},nCount=1,tbParam={99,0,0,0,0,0}},"Phù Dung Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TangKhangDocAn2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,203,LEVEL_IDX,0,0,0},nCount=1,tbParam={101,0,0,0,0,0}},"Phù Dung Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TangKhangHoaAn2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,203,LEVEL_IDX,2,0,0},nCount=1,tbParam={102,0,0,0,0,0}},"Phù Dung Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TangKhangLoiAn2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,203,LEVEL_IDX,1,0,0},nCount=1,tbParam={103,0,0,0,0,0}},"Phù Dung Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TangPhongThuAn2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,203,LEVEL_IDX,3,0,0},nCount=1,tbParam={104,0,0,0,0,0}},"Phù Dung Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TangKhangBangAn2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,203,LEVEL_IDX,4,0,0},nCount=1,tbParam={105,0,0,0,0,0}},"Phù Dung Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function LamChamAn2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,203,LEVEL_IDX,3,0,0},nCount=1,tbParam={106,0,0,0,0,0}},"Phù Dung Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TrungDocAn2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,203,LEVEL_IDX,4,0,0},nCount=1,tbParam={108,0,0,0,0,0}},"Phù Dung Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function LamChoangAn2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,203,LEVEL_IDX,2,0,0},nCount=1,tbParam={110,0,0,0,0,0}},"Phù Dung Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function SatThuongDiemAn2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,203,LEVEL_IDX,0,0,0},nCount=1,tbParam={121,0,0,0,0,0}},"Phù Dung Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function BangSatNgoaiAn2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,203,LEVEL_IDX,2,0,0},nCount=1,tbParam={123,0,0,0,0,0}},"Phù Dung Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function BangSatNoiAn2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,203,LEVEL_IDX,2,2,0},nCount=1,tbParam={169,0,0,0,0,0}},"Phù Dung Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function DocSatNgoaiAn2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,203,LEVEL_IDX,1,0,0},nCount=1,tbParam={125,0,0,0,0,0}},"Phù Dung Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function DocSatNoiAn2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,203,LEVEL_IDX,1,0,0},nCount=1,tbParam={172,0,0,0,0,0}},"Phù Dung Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function HoaSatNoiAn2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,203,LEVEL_IDX,3,0,0},nCount=1,tbParam={170,0,0,0,0,0}},"Phù Dung Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function LoiSatNoiAn2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,203,LEVEL_IDX,4,0,0},nCount=1,tbParam={171,0,0,0,0,0}},"Phù Dung Thạch")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end
----------------------------------------------------------------------------------------------------------------------------