
Include("\\script\\misc\\eventsys\\type\\npc.lua");

TAB_NGUHANHAN = {
	{szName="Hoàng Kim ấn (Cường hóa) - Cấp 1", tbProp={0,3205}, nQuality=1},
	{szName="Hoàng Kim ấn (Cường hóa) - Cấp 2", tbProp={0,3206}, nQuality=1},
	{szName="Hoàng Kim ấn (Cường hóa) - Cấp 3", tbProp={0,3207}, nQuality=1},
	{szName="Hoàng Kim ấn (Cường hóa) - Cấp 4", tbProp={0,3208}, nQuality=1},
	{szName="Hoàng Kim ấn (Cường hóa) - Cấp 5", tbProp={0,3209}, nQuality=1},
	{szName="Hoàng Kim ấn (Cường hóa) - Cấp 6", tbProp={0,3210}, nQuality=1},
	{szName="Hoàng Kim ấn (Cường hóa) - Cấp 7", tbProp={0,3211}, nQuality=1},
	{szName="Hoàng Kim ấn (Cường hóa) - Cấp 8", tbProp={0,3212}, nQuality=1},
	{szName="Hoàng Kim ấn (Cường hóa) - Cấp 9", tbProp={0,3213}, nQuality=1},
	{szName="Hoàng Kim ấn (Cường hóa) - Cấp 10", tbProp={0,3214}, nQuality=1},
	{szName="Hoàng Kim ấn (Nhược hóa) - Cấp 1", tbProp={0,3215}, nQuality=1},
	{szName="Hoàng Kim ấn (Nhược hóa) - Cấp 2", tbProp={0,3216}, nQuality=1},
	{szName="Hoàng Kim ấn (Nhược hóa) - Cấp 3", tbProp={0,3217}, nQuality=1},
	{szName="Hoàng Kim ấn (Nhược hóa) - Cấp 4", tbProp={0,3218}, nQuality=1},
	{szName="Hoàng Kim ấn (Nhược hóa) - Cấp 5", tbProp={0,3219}, nQuality=1},
	{szName="Hoàng Kim ấn (Nhược hóa) - Cấp 6", tbProp={0,3220}, nQuality=1},
	{szName="Hoàng Kim ấn (Nhược hóa) - Cấp 7", tbProp={0,3221}, nQuality=1},
	{szName="Hoàng Kim ấn (Nhược hóa) - Cấp 8", tbProp={0,3222}, nQuality=1},
	{szName="Hoàng Kim ấn (Nhược hóa) - Cấp 9", tbProp={0,3223}, nQuality=1},
	{szName="Hoàng Kim ấn (Nhược hóa) - Cấp 10", tbProp={0,3224}, nQuality=1},
};

function NguHanhAn()
	AddItemByTable("Bạn muốn lấy ấn loại nào?", TAB_NGUHANHAN)
end


-- pEventType:Reg("Tính năng thử nghiệm", "Ngũ hành ấn", NguHanhAn);