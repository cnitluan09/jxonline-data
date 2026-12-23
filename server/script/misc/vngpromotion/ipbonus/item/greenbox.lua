Include("\\script\\misc\\vngpromotion\\ipbonus\\ipbonus_2_head.lua");
Include("\\script\\lib\\awardtemplet.lua")



function main(nItemIndex)
--	if GetItemParam(nItemIndex, 1) == 0 or GetItemParam(nItemIndex, 1) <= tonumber(GetLocalDate("%Y%m%d")) then
--		Talk(1,"", "Vật phẩm này đã hết hạn")
--		return 0
--	end
	
	if GetLevel() < 50 then
		Talk(1,"", "Đẳng cấp không đủ 50, hãy rèn luyện thêm")
		return 1
	end
	
	IpResetTask();
	
	if GetTask(TASKID_GREEN_USE_TIMES) >= 6 then
		Talk(1,"", "Mỗi ngày chỉ có thể sử dụng vật phẩm  tối đa 6 lần")
		return 1
	end
		
	if CalcFreeItemCellCount() < 2 then
		Talk(1,"", format("Chỗ trống hành trang không đủ %d chỗ, hãy sắp xếp lại.", 2))
		return 1
	end
	
--	local nTotalExp = GetTask(TASKID_CUR_GREEN_EXP)*GREEN_ITEM_EXP
--	if nTotalExp >= MAX_GREEN_EXP then
--		Talk(1,"","Bạn đã đạt đến giới hạn 3000000000 điểm kinh nghiệm, không thể tiếp tục sử dụng.")
--		return 1
--	end
		
	local nAddExp = GREEN_ITEM_EXP
	if GetTask(TASKID_CUR_GREEN_EXP) + GREEN_ITEM_EXP > MAX_GREEN_EXP then
		nAddExp = MAX_GREEN_EXP - GetTask(TASKID_CUR_GREEN_EXP) 
	end
	
	SetTask(TASKID_CUR_GREEN_EXP, GetTask(TASKID_CUR_GREEN_EXP) + 1)
	SetTask(TASKID_GREEN_USE_TIMES, GetTask(TASKID_GREEN_USE_TIMES) + 1)
	--AddOwnExp(nAddExp)
	--Msg2Player("Bạn nhận được "..nAddExp.." điểm kinh nghiệm.")
	tbExpAward = {szName = "Điểm kinh nghiệm", nExp_tl = nAddExp}
	tbAwardTemplet:GiveAwardByList(tbExpAward, "Use Lam Bao Hap");
	
	--WriteLog(format("[IPBonus]\t%s\t%s\t%s","sử dụng Lam Bảo Hạp",GetAccount(),GetName()))		
	return 0;
end