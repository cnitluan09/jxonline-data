Include("\\script\\misc\\vngpromotion\\ipbonus\\ipbonus_2_head.lua");

function main(nItemIndex)
--	if GetItemParam(nItemIndex, 1) == 0 or GetItemParam(nItemIndex, 1) <= tonumber(GetLocalDate("%Y%m%d")) then
--		Talk(1,"", "Vật phẩm này đã hết hạn")
--		return 0
--	end
	
	if GetLevel() < 50 then
		Talk(1,"", "Đẳng cấp không đủ 50, hãy rèn luyện thêm")
		return 1
	end
	
	local nMonth = tonumber(date("%m"))
	if GetByte(GetTask(TASKID_YELLOW_USE_DATE),1) == nMonth then
		Talk(1,"", "Mỗi tháng chỉ có thể sử dụng vật phẩm  tối đa 1 lần")
		return 1
	end
		
	if CalcFreeItemCellCount() < 2 then
		Talk(1,"", format("Chỗ trống hành trang không đủ %d chỗ, hãy sắp xếp lại.", 2))
		return 1
	end
	
	local nAddExp = YELLOW_ITEM_EXP
	SetTask(TASKID_YELLOW_USE_DATE, SetByte(GetTask(TASKID_USE_TIMES),1,nMonth))
	AddOwnExp(nAddExp)
	Msg2Player("Bạn nhận được "..nAddExp.." điểm kinh nghiệm.")
	WriteLog(format("[IPBonus]\t%s\t%s\t%s","sử dụng Hoàng Bảo Hạp",GetAccount(),GetName()))		
	return 0;
end