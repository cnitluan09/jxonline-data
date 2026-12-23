-- 炼金活动 含金盒
Include("\\script\\event\\jiefang_jieri\\201004\\refining_iron\\head.lua")
Include("\\script\\task\\system\\task_string.lua");
Include("\\script\\lib\\awardtemplet.lua")

function main(nItemIndex)
	
	if tbRefiningIron:IsCarryOn() ~= 1 then
		Msg2Player("Hàm Kim Hạp bị hư bởi vì lưu giữ quá lâu");
		return 0;
	end
	
	if CalcFreeItemCellCount() < 1 then
		CreateTaskSay({"Hãy sắp xếp hành trang! Để trống 1 ô!",  "Được rồi./Cancel",});
		return 1;
	end
	
	local tbAwardItem = 
	{
		szName="Thép Tinh Luyện", 
		tbProp={6,1, 2293, 1,0,0},
		nCount = 8,
		nExpiredTime=tbRefiningIron.nCloseDate,
	};
	tbAwardTemplet:GiveAwardByList(tbAwardItem, "Sử dụng hàm kim hạp");
	return 0;
end
