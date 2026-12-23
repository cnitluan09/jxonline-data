
function PhanThuongHoTro()
	local tbSay = {"Ngươi muốn nhận phần thưởng hỗ trợ ở mốc cấp độ nào?"};
		tinsert(tbSay, "Phần thưởng đạt mốc cấp 20/PhanThuongHoTroCap20")
		tinsert(tbSay, "Phần thưởng đạt mốc cấp 30/PhanThuongHoTroCap30")
		tinsert(tbSay, "Phần thưởng đạt mốc cấp 40/PhanThuongHoTroCap40")
		tinsert(tbSay, "Phần thưởng đạt mốc cấp 50/PhanThuongHoTroCap50")
		tinsert(tbSay, "Phần thưởng đạt mốc cấp 60/PhanThuongHoTroCap60")
		tinsert(tbSay, "Kết thúc đối thoại./no")
	CreateTaskSay(tbSay)
end

function PhanThuongHoTroCap20()
	local nLevel = 20;
	if (GetLevel() < nLevel) then
		Talk(1, "", "Đẳng cấp của bạn chưa đủ để nhận phần thưởng này!")
	return end
	
	if (GetTaskModule(SUPPORT_PLAYER, GetName(), TASKMODULE_NEWBIE) ~= 1) then
		Talk(1,"", "Bạn chưa nhận hỗ trợ tân thủ lần đầu tiên, không thể nhận phần thưởng này!")
	return end

	if (GetTaskModule(SUPPORT_PLAYER, GetName(), nLevel) ~= 0) then
		Talk(1,"", "Bạn đã nhận phần thưởng hỗ trợ này từ trước đó rồi!")
	return end
	
	local tbSupportList = {
		{szName="Liệt Bạch Mã", tbProp={0,10,2,1,0,0}, nBindState=-2},
		{szName="Tiên Thảo Lộ", tbProp={6,1,71,1,0,0}, nCount=3, nBindState=-2},
	};
	tbAwardTemplet:GiveAwardByList(tbSupportList, "Hỗ trợ cấp 20");
	SetTaskModule(SUPPORT_PLAYER, GetName(), nLevel, 1)
end

function PhanThuongHoTroCap30()
	local nLevel = 30;
	if (GetLevel() < nLevel) then
		Talk(1, "", "Đẳng cấp của bạn chưa đủ để nhận phần thưởng này!")
	return end
	
	if (GetTaskModule(SUPPORT_PLAYER, GetName(), TASKMODULE_NEWBIE) ~= 1) then
		Talk(1,"", "Bạn chưa nhận hỗ trợ tân thủ lần đầu tiên, không thể nhận phần thưởng này!")
	return end
	
	if (GetTaskModule(SUPPORT_PLAYER, GetName(), 20) ~= 1) then
		Talk(1,"", "Bạn chưa nhận hỗ trợ tân thủ cấp 20, không thể nhận phần thưởng này!")
	return end
	
	if (GetTaskModule(SUPPORT_PLAYER, GetName(), nLevel) ~= 0) then
		Talk(1,"", "Bạn đã nhận phần thưởng hỗ trợ này từ trước đó rồi!")
	return end
	
	local tbSupportList = {
		{szName="Kim Phong Thanh Dương Khôi", tbProp={0,177}, nQuality=1, nExpiredTime=20*24*60, nBindState=-2},
		{szName="Kim Phong Kỳ Lân Huyết", tbProp={0,178}, nQuality=1, nExpiredTime=20*24*60, nBindState=-2},
		{szName="Kim Phong Trạc Liên Quang", tbProp={0,179}, nQuality=1, nExpiredTime=20*24*60, nBindState=-2},
		{szName="Kim Phong Công Cẩn Tam Thán", tbProp={0,180}, nQuality=1, nExpiredTime=20*24*60, nBindState=-2},
		{szName="Kim Phong Đoạt Hồn Ngọc đái", tbProp={0,181}, nQuality=1, nExpiredTime=20*24*60, nBindState=-2},
		{szName="Kim Phong Hậu Nghệ dẫn cung", tbProp={0,182}, nQuality=1, nExpiredTime=20*24*60, nBindState=-2},
		{szName="Kim Phong Lan Đình Ngọc", tbProp={0,183}, nQuality=1, nExpiredTime=20*24*60, nBindState=-2},
		{szName="Kim Phong Thiên Lý Thảo Thượng Phi", tbProp={0,184}, nQuality=1, nExpiredTime=20*24*60, nBindState=-2},
		{szName="Kim Phong Đồng Tước Xuân Thâm", tbProp={0,185}, nQuality=1, nExpiredTime=20*24*60, nBindState=-2},
		{szName="Bạch Mã", tbProp={0,10,2,3,0,0}, nBindState=-2},
	};
	tbAwardTemplet:GiveAwardByList(tbSupportList, "Hỗ trợ cấp 30");
	SetTaskModule(SUPPORT_PLAYER, GetName(), nLevel, 1)
end

function PhanThuongHoTroCap40()
	local nLevel = 40;
	if (GetLevel() < nLevel) then
		Talk(1, "", "Đẳng cấp của bạn chưa đủ để nhận phần thưởng này!")
	return end
	
	if (GetTaskModule(SUPPORT_PLAYER, GetName(), TASKMODULE_NEWBIE) ~= 1) then
		Talk(1,"", "Bạn chưa nhận hỗ trợ tân thủ lần đầu tiên, không thể nhận phần thưởng này!")
	return end
	
	if (GetTaskModule(SUPPORT_PLAYER, GetName(), 20) ~= 1) then
		Talk(1,"", "Bạn chưa nhận hỗ trợ tân thủ cấp 20, không thể nhận phần thưởng này!")
	return end
	
	if (GetTaskModule(SUPPORT_PLAYER, GetName(), 30) ~= 1) then
		Talk(1,"", "Bạn chưa nhận hỗ trợ tân thủ cấp 30, không thể nhận phần thưởng này!")
	return end
	
	if (GetTaskModule(SUPPORT_PLAYER, GetName(), nLevel) ~= 0) then
		Talk(1,"", "Bạn đã nhận phần thưởng hỗ trợ này từ trước đó rồi!")
	return end
	
	local tbSupportList = {
		{szName="Bạch Mã", tbProp={0,10,2,4,0,0}, nBindState=-2},
		{szName="Tiên Thảo Lộ", tbProp={6,1,71,1,0,0}, nCount=3, nBindState=-2},
	};
	tbAwardTemplet:GiveAwardByList(tbSupportList, "Hỗ trợ cấp 40");
	SetTaskModule(SUPPORT_PLAYER, GetName(), nLevel, 1)
end

function PhanThuongHoTroCap50()
	local nLevel = 50;
	if (GetLevel() < nLevel) then
		Talk(1, "", "Đẳng cấp của bạn chưa đủ để nhận phần thưởng này!")
	return end
	
	if (GetTaskModule(SUPPORT_PLAYER, GetName(), TASKMODULE_NEWBIE) ~= 1) then
		Talk(1,"", "Bạn chưa nhận hỗ trợ tân thủ lần đầu tiên, không thể nhận phần thưởng này!")
	return end
	
	if (GetTaskModule(SUPPORT_PLAYER, GetName(), 20) ~= 1) then
		Talk(1,"", "Bạn chưa nhận hỗ trợ tân thủ cấp 20, không thể nhận phần thưởng này!")
	return end
	
	if (GetTaskModule(SUPPORT_PLAYER, GetName(), 30) ~= 1) then
		Talk(1,"", "Bạn chưa nhận hỗ trợ tân thủ cấp 30, không thể nhận phần thưởng này!")
	return end
	
	if (GetTaskModule(SUPPORT_PLAYER, GetName(), 40) ~= 1) then
		Talk(1,"", "Bạn chưa nhận hỗ trợ tân thủ cấp 40, không thể nhận phần thưởng này!")
	return end
	
	if (GetTaskModule(SUPPORT_PLAYER, GetName(), nLevel) ~= 0) then
		Talk(1,"", "Bạn đã nhận phần thưởng hỗ trợ này từ trước đó rồi!")
	return end
	
	local tbSupportList = {
		{szName="Đại Uyển Bạch Mã", tbProp={0,10,2,7,0,0}, nBindState=-2},
		{szName="Tiên Thảo Lộ", tbProp={6,1,71,1,0,0}, nCount=3, nBindState=-2},
	};
	tbAwardTemplet:GiveAwardByList(tbSupportList, "Hỗ trợ cấp 50");
	SetTaskModule(SUPPORT_PLAYER, GetName(), nLevel, 1)
end

function PhanThuongHoTroCap60()
	local nLevel = 60;
	if (GetLevel() < nLevel) then
		Talk(1, "", "Đẳng cấp của bạn chưa đủ để nhận phần thưởng này!")
	return end
	
	if (GetTaskModule(SUPPORT_PLAYER, GetName(), TASKMODULE_NEWBIE) ~= 1) then
		Talk(1,"", "Bạn chưa nhận hỗ trợ tân thủ lần đầu tiên, không thể nhận phần thưởng này!")
	return end
	
	if (GetTaskModule(SUPPORT_PLAYER, GetName(), 20) ~= 1) then
		Talk(1,"", "Bạn chưa nhận hỗ trợ tân thủ cấp 20, không thể nhận phần thưởng này!")
	return end
	
	if (GetTaskModule(SUPPORT_PLAYER, GetName(), 30) ~= 1) then
		Talk(1,"", "Bạn chưa nhận hỗ trợ tân thủ cấp 30, không thể nhận phần thưởng này!")
	return end
	
	if (GetTaskModule(SUPPORT_PLAYER, GetName(), 40) ~= 1) then
		Talk(1,"", "Bạn chưa nhận hỗ trợ tân thủ cấp 40, không thể nhận phần thưởng này!")
	return end
	
	if (GetTaskModule(SUPPORT_PLAYER, GetName(), 50) ~= 1) then
		Talk(1,"", "Bạn chưa nhận hỗ trợ tân thủ cấp 50, không thể nhận phần thưởng này!")
	return end
	
	if (GetTaskModule(SUPPORT_PLAYER, GetName(), nLevel) ~= 0) then
		Talk(1,"", "Bạn đã nhận phần thưởng hỗ trợ này từ trước đó rồi!")
	return end
	
	local tbSupportList = {
		{szName="Túc Sương", tbProp={0,10,2,9,0,0}, nBindState=-2},
		{szName="Tiên Thảo Lộ (đặc biệt)", tbProp={6,1,1181,1,0,0}, nCount=3, nBindState=-2},
	};
	tbAwardTemplet:GiveAwardByList(tbSupportList, "Hỗ trợ cấp 60");
	SetTaskModule(SUPPORT_PLAYER, GetName(), nLevel, 1)
end

 
function PhanThuongHoTroCap150()
	local nLevel = 150;
	if (GetLevel() < nLevel) then
		Talk(1, "", "Đẳng cấp của bạn chưa đủ để nhận phần thưởng này!")
	return end
	
	if (GetTaskModule(SUPPORT_PLAYER, GetName(), nLevel) ~= 0) then
		Talk(1,"", "Bạn đã nhận phần thưởng hỗ trợ này từ trước đó rồi!")
	return end
	
	local tbSupportList = {
		{szName="Trường sinh", tbProp={0,3491}, nQuality=1, nBindState=-2},
		{szName="Bôn Tiêu", tbProp={0,10,2,1,0,0}, nBindState=-2},
		{szName="Túi phi phong", tbProp={6,1,4865,3,0,0}, nBindState=-2},
		{szName="Túi ngũ hành ấn", tbProp={6,1,4866,8,0,0}, nBindState=-2},
		{szName="Tiên Thảo Lộ", tbProp={6,1,71,1,0,0}, nBindState=-2},
		{szName="Lam Thủy Tinh", tbProp={4,238,1,0,0,0}, nBindState=-2},
		{szName="Tử Thủy Tinh", tbProp={4,239,1,0,0,0}, nBindState=-2},
		{szName="Lục Thủy Tinh", tbProp={4,240,1,0,0,0}, nBindState=-2},
		{szName="Tình Hồng Bảo Thạch", tbProp={4,353,1,0,0,0}, nCount=6, nBindState=-2},
		{szName="Thần Hành Phù", tbProp={6,1,1266,1,0,0}, nCount=6, nBindState=-2},
		{szName="Thổ địa phù (sử dụng vô hạn)", tbProp={6,1,438,1,0,0}, nCount=6, nBindState=-2},
		{szName="Túi trang bị Tử Mãng", tbProp={6,1,4857,1,0,0}, nBindState=-2},
	};
	tbAwardTemplet:GiveAwardByList(tbSupportList, "Hỗ trợ cấp 150");
	SetTaskModule(SUPPORT_PLAYER, GetName(), nLevel, 1)
end

function PhanThuongHoTroCap180()
	local nLevel = 150;
	if (GetLevel() < nLevel) then
		Talk(1, "", "Đẳng cấp của bạn chưa đủ để nhận phần thưởng này!")
	return end
	
	if (GetTaskModule(SUPPORT_PLAYER, GetName(), nLevel) ~= 0) then
		Talk(1,"", "Bạn đã nhận phần thưởng hỗ trợ này từ trước đó rồi!")
	return end
	
	local tbSupportList = {
		{szName="Kim Ô Lệnh", tbProp={6,1,2349,1,0,0}, nCount=5, nBindState=-2},
		{szName="Túi phi phong", tbProp={6,1,4865,5,0,0}, nBindState=-2},
	};
	tbAwardTemplet:GiveAwardByList(tbSupportList, "Hỗ trợ cấp 150");
	SetTaskModule(SUPPORT_PLAYER, GetName(), nLevel, 1)
end

function PhanThuongHoTro150_TS1()
	local nTransLife = ST_GetTransLifeCount();
	if (nTransLife < 1) then
		Talk(1, "", "Chỉ có nhân vật trùng sinh 1 mới nhận được hỗ trợ này")
	return end
	
	local nLevel = 150;
	if (GetLevel() < nLevel) then
		Talk(1, "", "Đẳng cấp của bạn chưa đủ để nhận phần thưởng này!")
	return end
	
	if (GetTaskModule(SUPPORT_PLAYER, GetName(), 200+nLevel) ~= 0) then
		Talk(1,"", "Bạn đã nhận phần thưởng hỗ trợ này từ trước đó rồi!")
	return end
	
	local tbSupportList = {
		{szName="Lạc Đà (10 ngày)", tbProp={0,10,23,10,0,0}, nBindState=-2, nExpiredTime=10*24*60},
	};
	tbAwardTemplet:GiveAwardByList(tbSupportList, "Hỗ trợ cấp 150 - Trùng sinh 1");
	SetTaskModule(SUPPORT_PLAYER, GetName(), 200+nLevel, 1)
end

function PhanThuongHoTro170_TS1()
	local nTransLife = ST_GetTransLifeCount();
	if (nTransLife < 11) then
		Talk(1, "", "Chỉ có nhân vật trùng sinh 1 mới nhận được hỗ trợ này")
	return end
	
	local nLevel = 170;
	if (GetLevel() < nLevel) then
		Talk(1, "", "Đẳng cấp của bạn chưa đủ để nhận phần thưởng này!")
	return end
	
	if (GetTaskModule(SUPPORT_PLAYER, GetName(), 200+nLevel) ~= 0) then
		Talk(1,"", "Bạn đã nhận phần thưởng hỗ trợ này từ trước đó rồi!")
	return end
	
	local tbSupportList = {
		{szName="Bạch Hổ Lệnh", tbProp={6,1,2357,10,0,0}, nBindState=-2},
	};
	tbAwardTemplet:GiveAwardByList(tbSupportList, "Hỗ trợ cấp 170 - Trùng sinh 1");
	SetTaskModule(SUPPORT_PLAYER, GetName(), 200+nLevel, 1)
end

function PhanThuongHoTro190_TS1()
	local nTransLife = ST_GetTransLifeCount();
	if (nTransLife < 1) then
		Talk(1, "", "Chỉ có nhân vật trùng sinh 1 mới nhận được hỗ trợ này")
	return end
	
	local nLevel = 190;
	if (GetLevel() < nLevel) then
		Talk(1, "", "Đẳng cấp của bạn chưa đủ để nhận phần thưởng này!")
	return end
	
	if (GetTaskModule(SUPPORT_PLAYER, GetName(), 200+nLevel) ~= 0) then
		Talk(1,"", "Bạn đã nhận phần thưởng hỗ trợ này từ trước đó rồi!")
	return end
	
	local tbSupportList = {
		{szName="Túi phi phong (cấp 6)", tbProp={6,1,4865,6,0,0}, nBindState=-2, nExpiredTime=10*24*60},
	};
	tbAwardTemplet:GiveAwardByList(tbSupportList, "Hỗ trợ cấp 190 - Trùng sinh 1");
	SetTaskModule(SUPPORT_PLAYER, GetName(), 200+nLevel, 1)
end

function PhanThuongHoTro150_TS2()
	local nTransLife = ST_GetTransLifeCount();
	if (nTransLife < 2) then
		Talk(1, "", "Chỉ có nhân vật trùng sinh 2 mới nhận được hỗ trợ này")
	return end
	
	local nLevel = 150;
	if (GetLevel() < nLevel) then
		Talk(1, "", "Đẳng cấp của bạn chưa đủ để nhận phần thưởng này!")
	return end
	
	if (GetTaskModule(SUPPORT_PLAYER, GetName(), 400+nLevel) ~= 0) then
		Talk(1,"", "Bạn đã nhận phần thưởng hỗ trợ này từ trước đó rồi!")
	return end
	
	local tbSupportList = {
		{szName="Sư Tử (10 ngày)", tbProp={0,10,22,10,0,0}, nBindState=-2, nExpiredTime=10*24*60},
	};
	tbAwardTemplet:GiveAwardByList(tbSupportList, "Hỗ trợ cấp 150 - Trùng sinh 2");
	SetTaskModule(SUPPORT_PLAYER, GetName(), 400+nLevel, 1)
end


function PhanThuongHoTro150_TS2()
	local nTransLife = ST_GetTransLifeCount();
	if (nTransLife < 2) then
		Talk(1, "", "Chỉ có nhân vật trùng sinh 2 mới nhận được hỗ trợ này")
	return end
	
	local nLevel = 190;
	if (GetLevel() < nLevel) then
		Talk(1, "", "Đẳng cấp của bạn chưa đủ để nhận phần thưởng này!")
	return end
	
	if (GetTaskModule(SUPPORT_PLAYER, GetName(), 400+nLevel) ~= 0) then
		Talk(1,"", "Bạn đã nhận phần thưởng hỗ trợ này từ trước đó rồi!")
	return end
	
	local tbSupportList = {
		{szName="Mặt nạ Vương Giả", tbProp={0,11,561,1,0,0}, nBindState=-2, nExpiredTime=10*24*60},
	};
	tbAwardTemplet:GiveAwardByList(tbSupportList, "Hỗ trợ cấp 190 - Trùng sinh 2");
	SetTaskModule(SUPPORT_PLAYER, GetName(), 400+nLevel, 1)
end