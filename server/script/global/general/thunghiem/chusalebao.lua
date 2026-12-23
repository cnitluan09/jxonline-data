IncludeLib("ITEM")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\log.lua")
------------------------------------------
FREE_IDX = 10
LEVEL_IDX = 10

function Hien3()
		Say("Hãy Lựa Chọn Thuộc Tính",13,
		"Tốc Độ Đánh Ngoại Công/TocDoDanhHien3",
		"Tăng Sinh Lực/TangSinhLucHien3",
		"Tăng Nội Lực/TangNoiLucHien3",
		"Tăng Sát Thương %/TangSatThuongHien3",
		"Hút Sinh Lực/HutSinhLucHien3",
		"Hút Nội Lực/HutNoiLucHien3",
		"Công Kích Chính Xác/ChinhXacHien3",
		"Phục Hồi Sinh Lực/PhucHoiSinhLucHien3",
		"Thời Gian Phục Hồi/PhucHoiHien3",
		"Tốc Độ Di Chuyển/DiChuyenHien3",
		"Tăng Kháng Tất Cả/KhangTatCaHien3",
		"Phản Đòn Cận Chiến/PhanDonCanChienHien3",
		"Hủy Bỏ/No")
		
end
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function TocDoDanhHien3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		 tbAwardTemplet:GiveAwardByList({tbProp={6,1,204,LEVEL_IDX,0,0,0},nCount=1,tbParam={115,0,0,0,0,0}},"Chu Sa Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TangSinhLucHien3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		 tbAwardTemplet:GiveAwardByList({tbProp={6,1,204,LEVEL_IDX,0,0,0},nCount=1,tbParam={85,0,0,0,0,0}},"Chu Sa Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ FREE_"..FREE_IDX.." Ô Trống")
	end
end

function TangNoiLucHien3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		 tbAwardTemplet:GiveAwardByList({tbProp={6,1,204,LEVEL_IDX,0,0,0},nCount=1,tbParam={89,0,0,0,0,0}},"Chu Sa Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TangSatThuongHien3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		 tbAwardTemplet:GiveAwardByList({tbProp={6,1,204,LEVEL_IDX,0,0,0},nCount=1,tbParam={126,0,0,0,0,0}},"Chu Sa Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function HutSinhLucHien3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		 tbAwardTemplet:GiveAwardByList({tbProp={6,1,204,LEVEL_IDX,0,0,0},nCount=1,tbParam={136,0,0,0,0,0}},"Chu Sa Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function HutNoiLucHien3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		 tbAwardTemplet:GiveAwardByList({tbProp={6,1,204,LEVEL_IDX,0,0,0},nCount=1,tbParam={137,0,0,0,0,0}},"Chu Sa Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function ChinhXacHien3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		 tbAwardTemplet:GiveAwardByList({tbProp={6,1,204,LEVEL_IDX,0,0,0},nCount=1,tbParam={166,0,0,0,0,0}},"Chu Sa Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function PhucHoiSinhLucHien3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		 tbAwardTemplet:GiveAwardByList({tbProp={6,1,204,LEVEL_IDX,0,0,0},nCount=1,tbParam={88,0,0,0,0,0}},"Chu Sa Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function PhucHoiHien3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		 tbAwardTemplet:GiveAwardByList({tbProp={6,1,204,LEVEL_IDX,0,0,0},nCount=1,tbParam={113,0,0,0,0,0}},"Chu Sa Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function DiChuyenHien3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		 tbAwardTemplet:GiveAwardByList({tbProp={6,1,204,LEVEL_IDX,0,0,0},nCount=1,tbParam={111,0,0,0,0,0}},"Chu Sa Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function KhangTatCaHien3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		 tbAwardTemplet:GiveAwardByList({tbProp={6,1,204,LEVEL_IDX,0,0,0},nCount=1,tbParam={114,0,0,0,0,0}},"Chu Sa Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function PhanDonCanChienHien3()
	if CalcFreeItemCellCount() >= FREE_IDX then
		 tbAwardTemplet:GiveAwardByList({tbProp={6,1,204,LEVEL_IDX,0,0,0},nCount=1,tbParam={117,0,0,0,0,0}},"Chu Sa Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end
----------------------------------------------------------------------------------------------------------------------------