--幸运礼包
--by 小浪多多
--2007.04.13

TB_LIBAO = 
{
	1000000,--总概率
	{0.00125,	{"Cửu Vĩ Bạch Hồ trang",					0,2,9,10,2,}}, --九尾白狐裘[水属性]
	{0.00125,	{"Cửu Vĩ Bạch Hồ trang",					0,2,9,10,3,}}, --九尾白狐裘[火属性]
	{0.00125,	{"Tuyền Long bào",							0,2,6,10,2,}}, --璇龙袍[水属性]
	{0.00125,	{"Tuyền Long bào",							0,2,6,10,3,}}, --璇龙袍[火属性]
	{0.00125,	{"Thiên Tàm Yêu Đái",						0,6,0,10,2,}}, --天蚕腰带[水属性]
	{0.00125,	{"Thiên Tàm Yêu Đái",						0,6,0,10,3,}}, --天蚕腰带[火属性]
	{0.00125,	{"Bạch Kim Yêu Đái",						0,6,1,10,2,}}, --白金腰带[水属性]
	{0.00125,	{"Bạch Kim Yêu Đái",						0,6,1,10,3,}}, --白金腰带[火属性]
	{0.15,		{"Tiên Thảo Lộ ",							6,1,71,1,}},	 --仙草露
	{0.1796,	{"Quế Hoa Tửu",							6,1,125,1,}},	 --桂花酒
	{0.0001,	{"An Bang Băng Tinh Thạch Hạng Liên",		0,164,}},			 --°²°ợ ăC ±ựắĐấ¯ẽợÁ´
	{0.0001,	{"An Bang Cúc Hoa Thạch Giới Chỉ",		0,165,}}, 		 --°²°ợ ăC ắếằăấ¯ẵọệá
	{0.0001,	{"An Bang Kê Huyết Thạch Giới Chỉ ",		0,167,}},			 --°²°ợ ăC ẳƯẹêấ¯ẵọệá
	{0.0001,	{"An Bang Điền Hoàng Thạch Ngọc Bội",		0,166,}}, 		 --°²°ợ ăC èùằặấ¯ểủÅồ
	{0.0004,	{"Định Quốc Ô Sa Phát Quán",			0,160,}}, 		 --ảăạỳ ăC ẻÙẫ°ãÂạÚ
	{0.0004,	{"Định Quốc Thanh Sa Trường Sam",			0,159,}}, 		 --ảăạỳ ăC ầàẫ´³ÔẫÀ
	{0.0004,	{"Định Quốc Tử Đằng Hộ uyển",			0,162,}},			 --ảăạỳ ăC ìẽèÙằÔÍú
	{0.0004,	{"Định Quốc Ngân Tàm Yêu đái",			0,163,}},			 --ảăạỳ ăC ềứ²ẽẹỹ´ứ
	{0.0004,	{"Định Quốc Xích Quyên Nhuyễn Ngoa",			0,161,}},			 --ảăạỳ ăC ³àắợẩớẹƠ
	{0.0002,	{"Chiếu Dạ Ngọc Sư Tử ",					0,10,5,10,}},	 --照夜玉狮子80级马
	{0.0002,	{"Xích Thố ",								0,10,5,2,}},	 --赤兔80级马
	{0.0002,	{"Võ Lâm Mật Tịch",						6,1,26,1,}},	 --武林密籍
	{0.0002,	{"Tẩy Tủy Kinh",							6,1,22,1,}},	 --洗髓经
	{0.65,		{"Bông hoa chiến công",							6,1,1414,1,}}	 --战功花
}

function main(sel)
	local nDate = tonumber(GetLocalDate("%y%m%d"));
	if (nDate > 070513) then
		return 0
	end;
	if (GetLevel() < 50) then
		Msg2Player("Người chơi cấp 50 trở lên đã nạp thẻ mới có thể sử dụng.");
		return 1;
	end;
	if ( CalcFreeItemCellCount() < 12 ) then
		Say("Xin sắp xếp lại hành trang để đảm bảo có 12 ô trống.",0);
	return 1;
	end
	local SumPe =  TB_LIBAO[1];
	local Rand = random(1,SumPe);
	local Sum = 0;
	for i=2,getn(TB_LIBAO) do
		local pnum = TB_LIBAO[i][1];
		local item = TB_LIBAO[i][2];
		Sum = Sum + pnum * SumPe;
		if Rand < Sum then
			award_item(item);
			break;
		end
	end
end

function award_item(item)
	local nidx ;
	if getn(item) == 3 then
		nidx = AddGoldItem(item[2], item[3]);
	elseif getn(item) == 5 then
		nidx = AddItem(item[2], item[3], item[4], item[5],0,0);
	elseif getn(item) == 6 then
		nidx = AddQualityItem(2,item[2], item[3], item[4], item[5],item[6],255,-1,-1,-1,-1,-1,-1)
	end
	Msg2Player("Bạn nhận được một"..item[1]);
	WriteLog(format("[xingyunlibao]\t date:%s \t Account:%s \t Name:%s \t GetItem:%s \t",GetLocalDate("%Y-%m-%d %H:%M:%S"),GetAccount(),GetName(),item[1]));

end