
Include("\\script\\lib\\alonelib.lua");
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\misc\\eventsys\\type\\npc.lua");
Include("\\script\\dailogsys\\dailogsay.lua");

TAB_VATPHAMHOTRO = {
	{szName="Thần Hành Phù", tbProp={6,1,1266,1,0,0}, nWidth=1, nHeight=1},
	{szName="Cẩm nang thay đổi trời đất", tbProp={6,1,1781,1,0,0}, tbParam={60}, nWidth=1, nHeight=1},
	{szName="Sát thủ giản (cấp 90)", tbProp={6,1,400,90,0,0}, nWidth=1, nHeight=2 },
	{szName="Lệnh bài Phong Lăng Độ", tbProp={4,489,1,0,0,0} , nWidth=1, nHeight=1},
	--{szName="Viêm Đế Lệnh", tbProp={6,1,1617,1,0,0}, nWidth=1, nHeight=1 },
	--{szName="Ngọc Long Lệnh Bài", tbProp={6,1,2623,1,0,0}, nWidth=1, nHeight=1 },
	--{szName="Nhất Kỷ Càng Khôn Phù", tbProp={6,1,2126,1,0,0} , nWidth=1, nHeight=1},
	--{szName="<Bắc Đẩu Trường Sinh Thuật - Cơ Sở Thiên>", tbProp={6,1,1390,1,0,0}, nWidth=1, nHeight=1 },
	{szName="Tẩy Tủy Kinh", tbProp={6,1,22,1,0,0}, nCount=15 , nWidth=3, nHeight=5},
	{szName="Võ Lâm Mật Tịch", tbProp={6,1,26,1,0,0}, nCount=15, nWidth=3, nHeight=5},
	{szName="Túi hành trang", tbProp={6,1,1427,1,0,0}, nWidth=1, nHeight=1},
}

function VatPhamHoTro()
	local tbVPHT = TAB_VATPHAMHOTRO;
	AddItemByTable("Mời bạn chọn vật phẩm hỗ trợ:", tbVPHT)
end

-- pEventType:Reg("Tính năng thử nghiệm", "Vật phẩm hỗ trợ", VatPhamHoTro, {});
-- pEventType:Reg("Lệnh bài Tân Thủ", "Vật phẩm hỗ trợ", VatPhamHoTro, {});