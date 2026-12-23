tbZHONGQIULIHE_GIFT = {
			{ "<#> Bột mì ", 0.45, 520 },
			{ "<#> Đường cát", 0.45, 521 },
			{ "<#> Bột sen", 0.0435, 523 },
			{ "<#> Đậu xanh", 0.04349, 524 },
			{ "<#> Trứng", 0.01, 522 },
			{ "<#> Hạnh Nhân", 0.002, 525 },
			{ "<#> Đậu Phộng", 0.001, 526 },
			{ "<#> Cơm Dừa", 0.00001, 527 },
}

function main()
	local base = 0;
	local sum = 0;
	local gift_index = 0;
	for i = 1, getn( tbZHONGQIULIHE_GIFT ) do
		base = base + tbZHONGQIULIHE_GIFT[i][2] * 100000;
	end
	local rannum = random(base);
	for i = 1, getn(tbZHONGQIULIHE_GIFT) do
		sum = tbZHONGQIULIHE_GIFT[i][2] * 100000 + sum
		if ( sum >= rannum ) then
			gift_index = i;
			break
		end;
	end;
	if ( gift_index ~= 0 ) then
		AddEventItem(tbZHONGQIULIHE_GIFT[gift_index][3])
		Msg2Player("<#> Bạn nhận được một cái"..tbZHONGQIULIHE_GIFT[gift_index][1])
		WriteLog(date("%y-%m-%d,%H:%M,").."ACCOUNT:"..GetAccount()..",NAME:"..GetName()..",use zhongqiu_lihe , get "..tbZHONGQIULIHE_GIFT[gift_index][1])
	else
		Say("Sao không có gì hết vậy?", 0)
	end
end