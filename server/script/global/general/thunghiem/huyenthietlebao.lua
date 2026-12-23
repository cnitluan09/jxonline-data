IncludeLib("ITEM")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\lib\\log.lua")
------------------------------------------
FREE_IDX = 10
LEVEL_IDX = 10

function Hien1()
		Say("Hãy Lựa Chọn Thuộc Tính",13,
		"Tốc Độ Đánh Ngoại Công/TocDoDanhHien1",
		"Tăng Sinh Lực/TangSinhLucHien1",
		"Tăng Nội Lực/TangNoiLucHien1",
		"Tăng Sát Thương %/TangSatThuongHien1",
		"Hút Sinh Lực/HutSinhLucHien1",
		"Hút Nội Lực/HutNoiLucHien1",
		"Công Kích Chính Xác/ChinhXacHien1",
		"Phục Hồi Sinh Lực/PhucHoiSinhLucHien1",
		"Thời Gian Phục Hồi/PhucHoiHien1",
		"Tốc Độ Di Chuyển/DiChuyenHien1",
		"Tăng Kháng Tất Cả/KhangTatCaHien1",
		"Phản Đòn Cận Chiến/PhanDonCanChienHien1",
		"Hủy Bỏ/No")
		
end
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function TocDoDanhHien1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,200,LEVEL_IDX,0,0,0},nCount=1,tbParam={115,0,0,0,0,0}},"Huyền Thiết Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TangSinhLucHien1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,200,LEVEL_IDX,0,0,0},nCount=1,tbParam={85,0,0,0,0,0}},"Huyền Thiết Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ FREE_"..FREE_IDX.." Ô Trống")
	end
end

function TangNoiLucHien1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,200,LEVEL_IDX,0,0,0},nCount=1,tbParam={89,0,0,0,0,0}},"Huyền Thiết Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function TangSatThuongHien1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,200,LEVEL_IDX,0,0,0},nCount=1,tbParam={126,0,0,0,0,0}},"Huyền Thiết Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function HutSinhLucHien1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,200,LEVEL_IDX,0,0,0},nCount=1,tbParam={136,0,0,0,0,0}},"Huyền Thiết Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function HutNoiLucHien1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,200,LEVEL_IDX,0,0,0},nCount=1,tbParam={137,0,0,0,0,0}},"Huyền Thiết Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function ChinhXacHien1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,200,LEVEL_IDX,0,0,0},nCount=1,tbParam={166,0,0,0,0,0}},"Huyền Thiết Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function PhucHoiSinhLucHien1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,200,LEVEL_IDX,0,0,0},nCount=1,tbParam={88,0,0,0,0,0}},"Huyền Thiết Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function PhucHoiHien1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,200,LEVEL_IDX,0,0,0},nCount=1,tbParam={113,0,0,0,0,0}},"Huyền Thiết Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function DiChuyenHien1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,200,LEVEL_IDX,0,0,0},nCount=1,tbParam={111,0,0,0,0,0}},"Huyền Thiết Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function KhangTatCaHien1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,200,LEVEL_IDX,0,0,0},nCount=1,tbParam={114,0,0,0,0,0}},"Huyền Thiết Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end

function PhanDonCanChienHien1()
	if CalcFreeItemCellCount() >= FREE_IDX then
		tbAwardTemplet:GiveAwardByList({tbProp={6,1,200,LEVEL_IDX,0,0,0},nCount=1,tbParam={117,0,0,0,0,0}},"Huyền Thiết Khoáng")
	else
		Talk(1,"","Hành Trang Không Đủ "..FREE_IDX.." Ô Trống")
	end
end
----------------------------------------------------------------------------------------------------------------------------