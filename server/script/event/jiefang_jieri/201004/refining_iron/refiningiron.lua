-- 炼金活动 精炼铁
Include("\\script\\event\\jiefang_jieri\\201004\\refining_iron\\head.lua")
Include("\\script\\task\\system\\task_string.lua");
Include("\\script\\lib\\awardtemplet.lua")

function main(nItemIndex)
	
	if tbRefiningIron:IsCarryOn() ~= 1 then
		Msg2Player("Hàm Kim Hạp bị hư bởi vì lưu giữ quá lâu");
		return 0;
	end
	
	local G,D,P,nLevel = GetItemProp(nItemIndex);
	
	if nLevel <= 1 or nLevel > 10 then
		return 1;
	end	
	
	if CalcFreeItemCellCount() < 2 then
		CreateTaskSay({"Xin hãy sắp xếp lại hành trang!",  "Được rồi./Cancel",});
		return 1;
	end
	
	-- 判断任务变量
	if tbRefiningIron.tbTaskGroup:GetTask(tbRefiningIron.tbTaskLimit[nLevel][1]) >= tbRefiningIron.tbTaskLimit[nLevel][2] then
		CreateTaskSay({"Đã vượt quá số lần sử dụng cho phép!",  "Được rồi./Cancel",});
		return 1;
	end
	tbRefiningIron.tbTaskGroup:AddTask(tbRefiningIron.tbTaskLimit[nLevel][1], 1);

	-- 发奖品
	tbAwardTemplet:GiveAwardByList(tbRefiningIron.tbAward[nLevel], "Hoạt động mừng giải phóng việt nam, sử dụng thép tinh luyện");
	return 0;
end
