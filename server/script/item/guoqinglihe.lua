--国庆礼盒
--by 小浪多多
--2007.08.08

TB_LIBAO = 
{
	1000000,--总概率
	{0.968,	{"Huy chương Quốc Khánh",	6,1,1496,1,}},--国庆徽章
	{0.003,	{"Mảnh Tàng Bảo Đồ 1",	4,490,1,1,}}, --地图碎片1
	{0.001,	{"Mảnh Tàng Bảo Đồ 2",	4,491,1,1,}}, --地图碎片2
	{0.003,	{"Mảnh Tàng Bảo Đồ 3",	4,492,1,1,}}, --地图碎片3
	{0.003,	{"Mảnh Tàng Bảo Đồ 4",	4,493,1,1,}}, --地图碎片4
	{0.003,	{"Mảnh Tàng Bảo Đồ 5",	4,494,1,1,}}, --地图碎片5
	{0.003,	{"Mảnh Tàng Bảo Đồ 6",	4,495,1,1,}}, --地图碎片6
	{0.003,	{"Mảnh Tàng Bảo Đồ 7",	4,496,1,1,}}, --地图碎片7
	{0.003,	{"Mảnh Tàng Bảo Đồ 8",	4,497,1,1,}},	--地图碎片8
	{0.001,	{"Mảnh Tàng Bảo Đồ 9",	4,498,1,1,}},	--地图碎片9
	{0.003,	{"Mảnh Tàng Bảo Đồ 10",4,499,1,1,}},	--地图碎片10
	{0.003,	{"Mảnh Tàng Bảo Đồ 11",4,500,1,1,}},	--地图碎片11
	{0.003,	{"Mảnh Tàng Bảo Đồ 12",4,501,1,1,}},	--地图碎片12
}
GUOQINGLIHE_DATE_END = 070924	--礼盒最后使用时间
function main(sel)
	local nData = tonumber(GetLocalDate("%y%m%d"))
	if nData >= GUOQINGLIHE_DATE_END then
		Talk(1,"","Thật đáng tiếc, vật phẩm này đã quá hạn sử dụng.")
		return 0 
	end
	if ( CalcFreeItemCellCount() < 5 ) then
		Talk(1,"","Không đủ chỗ trống, hãy sắp xếp lại hành trang.")
		return 1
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
	Msg2Player(format("Bạn nhận được 1 <color=yellow>%s<color>",item[1]));
	WriteLog(format("[GuoQingLiHe]\t date:%s \t Account:%s \t Name:%s \t GetItem:%s \t",GetLocalDate("%Y-%m-%d %H:%M:%S"),GetAccount(),GetName(),item[1]));

end