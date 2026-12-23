Include([[\script\event\springfestival07\head.lua]]);

tab_goods = {
{"Pháo tiểu",	1351	,	80	,},
{"Pháo trung",	1352	,	96	,},
{"Pháo đại",	1353	,	100	,},
};
function main()
	if (sf07_isactive() == 0) then
		Say("Vật phẩm này đã hết hạn", 0);
		return 1;
	end;
	if (sf07_isrightuser() ~= 1) then
		Say("<color=yellow>Chỉ có người chơi cấp trên 50 đã nạp thẻ<color> mới có thể sử dụng bao lì xì.", 0);
		return 1;
	end;
	if (CalcFreeItemCellCount() == 0) then
		Say("Xin hãy sắp xếp lại hành trang trước đã!", 0);
		return 1;
	end;
	local nSeed = random(1, 100);
	for i = 1, getn(tab_goods) do
		if (tab_goods[i][3] >= nSeed) then
			AddItem(6, 1, tab_goods[i][2], 1,0,0,0);
			Msg2Player("Bạn đã mở 1 bao lì xì, nhận được 1 <color=yellow>"..tab_goods[i][1].."<color>.");
			break;
		end;
	end;
end;