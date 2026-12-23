Include("\\script\\lib\\awardtemplet.lua")

tbItemAward = {
	{szName = "Tử Mãng Lệnh", tbProp = {6, 1, 2350, 1, 0, 0}, nRate = 0.01},	
	{szName = "Huyền Viên Lệnh", tbProp = {6, 1, 2351, 1, 0, 0}, nRate = 0.05},	
	{szName = "Thương Lang Lệnh", tbProp = {6, 1, 2352, 1, 0, 0}, nRate = 1},	
	{szName = "Vân Lộc Lệnh", tbProp = {6, 1, 2353, 1, 0, 0}, nRate = 3},	
	{szName = "Hỗn Nguyên Linh Lộ", tbProp = {6, 1, 2312, 1, 0, 0}, nRate = 10},	
	{szName = "Đại Lực hoàn", tbProp = {6, 0, 3, 1, 0, 0}, nRate = 5},	
	{szName = "Phi Tốc hoàn", tbProp = {6, 0, 6, 1, 0, 0}, nRate = 5},	
	{szName = "Quả Hoàng Kim", tbProp = {6, 1, 907, 1, 0, 0}, nRate = 10, nExpiredTime = 10080},	
	{szName = "Thiên Niên Huy Hoàng quả", tbProp = {6, 1, 2270, 1, 0, 0}, nRate = 20},	
	{szName = "Vạn Niên Huy Hoàng quả", tbProp = {6, 1, 2271, 1, 0, 0}, nRate = 7.94},	
	{szName = "Bách Niên Huy Hoàng quả", tbProp = {6, 1, 2269, 1, 0, 0}, nRate = 30},	
	{szName = "Thần bí khoáng thạch", tbProp = {6, 1, 398, 1, 0, 0}, nRate = 1},	
	{szName = "Huyền Chân Đơn", tbProp = {6, 1, 1678, 1, 0, 0}, nRate = 5, tbParam={15e8}},	
	{szName = "Tử Kim Chân Đơn", tbProp = {6, 1, 2263, 1, 0, 0}, nRate = 2, tbParam={20e8}},	
}

tbExpAward = {szName = "Điểm kinh nghiệm", nExp_tl = 50000000}

TASK_USECOUNT = 2789
TASK_MONTH = 2790


function main(nItemIndex)
	local nMonth =tonumber(GetLocalDate("%m"))

	local n_item_date = tonumber(FormatTime2String("%Y%m%d%H%M",ITEM_GetExpiredTime(nItemIndex)));
	local n_cur_date = tonumber(GetLocalDate("%Y%m%d%H%M"));
	if n_cur_date > n_item_date then
		Msg2Player("Vật phẩm quá hạn sử dụng, tự động mất đi.")
		return 0;
	end
	
	if CalcFreeItemCellCount() < 1 then
		Talk(1, "", "Hành trang Đại hiệp không đủ 1 ô trống!.");
		return 1
	end
	
	if (GetTask(TASK_MONTH) ~= nMonth) then
		SetTask(TASK_MONTH, nMonth)
		SetTask(TASK_USECOUNT, 0)
	end
	
	if (GetTask(TASK_USECOUNT) < 9) then
		SetTask(TASK_USECOUNT, GetTask(TASK_USECOUNT)+1)
		tbAwardTemplet:GiveAwardByList(tbExpAward , "Nhận thưởng Hồng Bao Câu Lạc Bộ");
		tbAwardTemplet:GiveAwardByList(tbItemAward , "Nhận thưởng Hồng Bao Câu Lạc Bộ");
		return 0
	else
		Msg2Player("Vật phẩm chỉ có thể sử dụng tối đa 9 lần trong một tháng!")
		return 1
	end
	
end