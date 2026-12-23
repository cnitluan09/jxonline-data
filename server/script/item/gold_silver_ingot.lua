-- vang nen by namcungnhatthien

Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\task\\system\\task_string.lua");
IncludeLib("ITEM")

function main(nItemIndex)
local G,D,P,nLevel = GetItemProp(nItemIndex);
	if P == 3037 then
		Earn(1000000000)
		Msg2Player("Nhận được <color=yellow>1000<color> vạn lượng")
		return 0;
	end	
	
	if P == 3036 then
		Earn(100000000)
		Msg2Player("Nhận được <color=yellow>100<color> vạn lượng")
		return 0;
	end
end