Include("\\script\\missions\\datusha\\datusha.lua")
Include("\\script\\lib\\awardtemplet.lua")
function main()
	local tbEgg = {szName="Trứng nhiều màu may mắn", tbProp={6, 1, 1714, 1, 0, 0}, nCount = 10, nExpiredTime = 30}
	local pDungeon = DungeonList[MAP_ID]
	if not pDungeon then
		return
	end
	local pData = pDungeon.tbPlayer[GetName()]
	if not pData then
		return
	end
	if CalcFreeItemCellCount() < 1 then
		return Talk(1, "", "Xin hãy sắp xếp lại hành trang")
	end
	if not pData.bIsGetEgg then
		tbAwardTemplet:Give(tbEgg, 1, {"Loạn Chiến Cửu Châu Cốc","Nhận Trứng May Mắn"})
		pData.bIsGetEgg = 1
	else
		Talk(1, "", "Ngươi đã nhận phần thưởng rồi")
	end	
end

function OnCancel()
	
end