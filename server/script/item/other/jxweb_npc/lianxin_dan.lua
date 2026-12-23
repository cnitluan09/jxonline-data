Include("\\script\\misc\\vngpromotion\\ipbonus\\ipbonus_2_head.lua");

function main(nItemIndex)
	if GetItemParam(nItemIndex, 1) == 0 or GetItemParam(nItemIndex, 1) <= tonumber(GetLocalDate("%Y%m%d")) then
		Talk(1,"", "Vật phẩm này đã hết hạn")
		return 0
	end
	
	if IsCharged() ~= 1 then 
		Talk(1,"", "Nhân vật đã nạp thẻ mới có thể sử dụng vật phẩm này.")
		return 1
	end
	
	if GetLevel() < 50 then
		Talk(1,"", "Đẳng cấp không đủ 50, hãy rèn luyện thêm")
		return 1
	end
	
	IpResetTask();
	
	if GetTask(TASKID_USE_TIMES) >= 6 then
		Talk(1,"", "Mỗi ngày chỉ có thể sử dụng vật phẩm  tối đa 6 lần")
		return 1
	end
		
	if CalcFreeItemCellCount() < 2 then
		Talk(1,"", format("Chỗ trống hành trang không đủ %d chỗ, hãy sắp xếp lại.", 2))
		return 1
	end
	
	if GetTask(TASKID_CUR_EXP) >= MAX_EXP then
		Talk(1,"","Bạn đã đạt đến giới hạn 1500000000 điểm kinh nghiệm, không thể tiếp tục sử dụng.")
		return 1
	end
		
	local nAddExp = ITEM_EXP
	if GetTask(TASKID_CUR_EXP) + ITEM_EXP > MAX_EXP then
		nAddExp = MAX_EXP - GetTask(TASKID_CUR_EXP) 
	end
	
	SetTask(TASKID_CUR_EXP, GetTask(TASKID_CUR_EXP) + nAddExp)
	SetTask(TASKID_USE_TIMES, GetTask(TASKID_USE_TIMES) + 1)
	AddOwnExp(nAddExp)
	Msg2Player("Bạn nhận được "..nAddExp.." điểm kinh nghiệm.")
end