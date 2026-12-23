
tab_goods = {
	{"Lam Thủy Tinh",	0.005, 4,	238},
	{"Tử Thủy Tinh",	0.005, 4,	239},
	{"Lục Thủy Tinh",	0.005, 4,	240},
	{"Tiên Thảo Lộ ",	0.65, 6,	1,	71},
	{"Phi Phong",	0.01, 6,	1,	15},
	{"Võ Lâm Mật Tịch",	0.001, 6,	1,	26},
	{"Tẩy Tủy Kinh",	0.001, 6,	1,	22},
	{"Thiết La Hán",	0.01, 6,	1,	23},
	{"Thiên sơn  Bảo Lộ ",	0.15, 6,	1,	72},
	{"Bao Dược hoàn ",	0.1626, 6,	1,	910},
	{"An Bang Băng Tinh Thạch Hạng Liên",	0.0001, 164},
	{"An Bang Cúc Hoa Thạch Chỉ hoàn",	0.0001, 165},
	{"An Bang Điền Hoàng Thạch Ngọc Bội",	0.0001, 166},
	{"An Bang Kê Huyết Thạch Giới Chỉ ",	0.0001, 167}
}

function main(nItem)
	local nSeed = random(1, 10000);
	
	local nIdx = 1;
	local nTotal = 0;
	for i = 1, getn(tab_goods) do
		nTotal = nTotal + tab_goods[i][2] * 10000;
		if (nSeed <= nTotal) then
			nIdx = i;
			break
		end;
	end;
	if (nIdx < 4) then
		AddEventItem(tab_goods[nIdx][4]);
	elseif (nIdx < 11) then
		AddItem(6, 1, tab_goods[nIdx][5], 1, 0, 0, 0);
	else
		AddGoldItem(0, tab_goods[nIdx][3]);
	end;
	if (nIdx < 4 or (nIdx >= 6 and nIdx <= 8) or nIdx >= 11) then
		WriteLog(date("%Y-%m-%d-%H:%M")..", Người chơi ["..GetName().."] Mở bao lì xì, nhận được "..tab_goods[nIdx][1]..".");
		AddGlobalNews("Người chơi ["..GetName().."] Mở bao lì xì, nhận được "..tab_goods[nIdx][1]..".");
	end;
	Msg2Player("Bạn nhận được <color=yellow>"..tab_goods[nIdx][1].."<color>");
end;
