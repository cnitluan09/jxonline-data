IncludeLib("ITEM")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\log.lua")
------------------------------------------
FREE_IDX = 10
LEVEL_IDX = 10

function Hien2()
		Say("Hãy Lựa Chọn Thuộc Tính",13,
		"Tốc Độ Đánh Ngoại Công/TocDoDanhHien2",
		"Tăng Sinh Lực/TangSinhLucHien2",
		"Tăng Nội Lực/TangNoiLucHien2",
		"Tăng Sát Thương %/TangSatThuongHien2",
		"Hút Sinh Lực/HutSinhLucHien2",
		"Hút Nội Lực/HutNoiLucHien2",
		"Công Kích Chính Xác/ChinhXacHien2",
		"Phục Hồi Sinh Lực/PhucHoiSinhLucHien2",
		"Thời Gian Phục Hồi/PhucHoiHien2",
		"Tốc Độ Di Chuyển/DiChuyenHien2",
		"Tăng Kháng Tất Cả/KhangTatCaHien2",
		"Phản Đòn Cận Chiến/PhanDonCanChienHien2",
		"Hủy Bỏ/No")
		
end
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function TocDoDanhHien2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,202,LEVEL_IDX,0,0,0},nCount=1,tbParam={115,0,0,0,0,0}},"Mật Ngân Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TangSinhLucHien2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,202,LEVEL_IDX,0,0,0},nCount=1,tbParam={85,0,0,0,0,0}},"Mật Ngân Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ FREE_"..FREE_IDX.." Ô Trống")
	end
end

function TangNoiLucHien2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,202,LEVEL_IDX,0,0,0},nCount=1,tbParam={89,0,0,0,0,0}},"Mật Ngân Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TangSatThuongHien2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,202,LEVEL_IDX,0,0,0},nCount=1,tbParam={126,0,0,0,0,0}},"Mật Ngân Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function HutSinhLucHien2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,202,LEVEL_IDX,0,0,0},nCount=1,tbParam={136,0,0,0,0,0}},"Mật Ngân Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function HutNoiLucHien2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,202,LEVEL_IDX,0,0,0},nCount=1,tbParam={137,0,0,0,0,0}},"Mật Ngân Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function ChinhXacHien2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,202,LEVEL_IDX,0,0,0},nCount=1,tbParam={166,0,0,0,0,0}},"Mật Ngân Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function PhucHoiSinhLucHien2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,202,LEVEL_IDX,0,0,0},nCount=1,tbParam={88,0,0,0,0,0}},"Mật Ngân Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function PhucHoiHien2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,202,LEVEL_IDX,0,0,0},nCount=1,tbParam={113,0,0,0,0,0}},"Mật Ngân Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function DiChuyenHien2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,202,LEVEL_IDX,0,0,0},nCount=1,tbParam={111,0,0,0,0,0}},"Mật Ngân Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function KhangTatCaHien2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,202,LEVEL_IDX,0,0,0},nCount=1,tbParam={114,0,0,0,0,0}},"Mật Ngân Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function PhanDonCanChienHien2()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,202,LEVEL_IDX,0,0,0},nCount=1,tbParam={117,0,0,0,0,0}},"Mật Ngân Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end
----------------------------------------------------------------------------------------------------------------------------