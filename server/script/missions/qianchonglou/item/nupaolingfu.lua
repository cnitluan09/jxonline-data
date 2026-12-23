Include("\\script\\missions\\qianchonglou\\challenger.lua")
Include("\\script\\missions\\qianchonglou\\rule.lua")
MAX_LIMIT = 8
function main()
	if tbPlayerHandle:GetDailyLimit() >= MAX_LIMIT then
		Talk(1, "", format("Mỗi ngày nhiều nhất chỉ có thể sử dụng %d cái", MAX_LIMIT))
		return 1
	end
	local _,_,nMapIndex = GetPos()
	
	local nMapId = SubWorldIdx2ID(nMapIndex)
	local pDungeon = DungeonList[nMapId]
	if not pDungeon or pDungeon.szDungeonType ~= "endless tower" then
		Talk(1, "","Đạo cụ này chỉ sử dụng trong Thiên Trùng Lâu.")
		return 1
	end
	tbPlayerHandle:AddBasePoint(100)
	tbPlayerHandle:AddDailyLimit(1)
end