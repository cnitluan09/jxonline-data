Include("\\script\\lib\\awardtemplet.lua")

function main()
	local nNpcIndex = GetLastDiagNpc()
	local szNpcName = GetNpcName(nNpcIndex)
	if (GetNpcParam(nNpcIndex, 4) == 0 ) then
		GiveItem(nNpcIndex)
	end;
end

function GiveItem(nNpcIndex)
	
	local tbItemList = 
	{
		{szName="Một cây đao gỉ",tbProp={6, 1, 2592, 1, 0, 0}, nExpiredTime = 30},
		{szName="Một Cây Thương Cũ",tbProp={6, 1, 2593, 1, 0, 0}, nExpiredTime = 30},
		{szName="Một Cây Kiếm Cổ.",tbProp={6, 1, 2594, 1, 0, 0}, nExpiredTime = 30},
	}
	
	local nId = random(1, getn(tbItemList))
	tbAwardTemplet:GiveAwardByList(tbItemList[nId] , "Nhận được từ trong rương đạo cụ");
	HideNpc(nNpcIndex, 180)
end