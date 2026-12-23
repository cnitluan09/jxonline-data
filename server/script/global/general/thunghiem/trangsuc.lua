
Include("\\script\\misc\\eventsys\\type\\npc.lua");

TAB_TRANGSUC = {
	{szName="Trường sinh", tbProp={0,3491}, nQuality=1},
	{szName="Bột Hải", tbProp={0,3492}, nQuality=1},
	{szName="Vũ Uy", tbProp={0,3493}, nQuality=1},
	{szName="Nhược Thủy", tbProp={0,3494}, nQuality=1},
	{szName="Trấn Nhạc", tbProp={0,3495}, nQuality=1},
	{szName="Yên Ba", tbProp={0,3496}, nQuality=1},
	{szName="Thần Tuệ", tbProp={0,3497}, nQuality=1},
	{szName="Truy Anh", tbProp={0,3498}, nQuality=1},
	{szName="Long Đảm", tbProp={0,3499}, nQuality=1},
	{szName="Lưu Huỳnh", tbProp={0,3500}, nQuality=1},
	{szName="Cuồng Lan", tbProp={0,3501}, nQuality=1},
	{szName="Thúy Ngọc Băng Huyền", tbProp={0,3502}, nQuality=1},
	{szName="Hồng Anh", tbProp={0,3503}, nQuality=1},
	{szName="Ngưng Tuyết Hàn Sương", tbProp={0,3504}, nQuality=1},
	{szName="Diệu Giải Trần Duyên", tbProp={0,3505}, nQuality=1},
	{szName="Lực Phá Quân Tinh", tbProp={0,3506}, nQuality=1},
};

function TrangSuc()
	AddItemByTable("Bạn muốn lấy trang sức loại nào?", TAB_TRANGSUC)
end


-- pEventType:Reg("Tính năng thử nghiệm", "Trang sức", TrangSuc);