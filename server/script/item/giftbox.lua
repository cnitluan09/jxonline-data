--礼品盒
--2007-04-04
--by 小浪多多

TB_GIFT = {
	--物品名 概率				物品ID
	100000, -- 总概率
	{0.2,		{"Thiết La Hán",	6,1,23,0,0,0}},
	{0.2,		{"Phúc Duyên Lộ (Đại) ",	6,1,124,0,0,0}},
--	{0.0002,	{"An Bang Điền Hoàng Thạch Ngọc Bội",	0,166}},
--	{0.0002,	{"An Bang Băng Tinh Thạch Hạng Liên",	0,164}},
--	{0.0002,	{"An Bang Cúc Hoa Thạch Chỉ hoàn",	0,165}},
--	{0.0002,	{"An Bang Kê Huyết Thạch Giới Chỉ ",	0,167}},
--	{0.0002,	{"Định Quốc Thanh Sa Trường Sam",	0,159}},
--	{0.0002,	{"Định Quốc Ô Sa Phát Quán",	0,160}},
--	{0.0002,	{"Định Quốc Xích Quyên Nhuyễn Ngoa",	0,161}},
--	{0.0003,	{"Định Quốc Tử Đằng Hộ uyển",	0,162}},
--	{0.0003,	{"Định Quốc Ngân Tàm Yêu đái",	0,163}},
	-- {0.2,		{"Đại bổ thần đan",	6,1,1398,0,0,0	}},
	-- {0.2,		{"Thập toàn đại bổ thần đan",	6,1,1399,0,0,0}},
	{0.2,		{"Tiên Thảo Lộ ",6,1,71,0,0,0}},
}
function main(sel)
	if CalcFreeItemCellCount() < 12 then
		Say("Hành trang đại hiệp nhiều quá, có khả năng sẽ nhận được trang bị chiếm nhiều ô. Hãy cất bớt vật phẩm để đảm bảo có 12 ô trống rồi hãy mở.",0);
		return 1;
	end
	local prob = TB_GIFT[1];
	local sum = 0;
	local num = random(1,prob);
	--print(num.."\t"..getn(TB_GIFT).."\t")
	for i = 2,getn(TB_GIFT) do
		local odds = TB_GIFT[i][1];
		local item = TB_GIFT[i][2];
		sum = sum + odds * prob;
		if num < sum then
			--print(item[1]);
			award_item(item);
			break;
		end
	end
end

function award_item(item)
	if getn(item) == 3 then
		AddGoldItem(item[2], item[3]);
	elseif getn(item) == 7 then
		AddItem(item[2], item[3], item[4], item[5], item[6], item[7]);
	end
	WriteLog(format("[chuanguanGiftBox]\t date:%s \t Account:%s \t Name:%s \t GetItem:%s \t",GetLocalDate("%Y-%m-%d %H:%M:%S"),GetAccount(),GetName(),item[1]));
end