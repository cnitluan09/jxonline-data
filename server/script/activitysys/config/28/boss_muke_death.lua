Include("\\script\\lib\\droptemplet.lua")

function OnDeath(nNpcIndex)
	
	local tbAward = {
		{szName = "Cẩm nang thay đổi trời đất", tbProp = {6, 1, 1781 , 1, 0 ,0}, nRate = 100, tbParam = {60}},
	}
	tbDropTemplet:GiveAwardByList(nNpcIndex, PlayerIndex, tbAward, "Tiết trồng cây 2011, Mộc Khách rơi ra", 1)
end
