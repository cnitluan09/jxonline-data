-- 剑阁蜀道盗经人迷宫 战斗NPC ？？ 30级任务
-- byÊºDan_Deng(2003-08-01)

function OnDeath()
	UTask_sl = GetTask(7)
	if (UTask_sl == 30*256+20) and (HaveItem(27) == 0) and (random(0,99) < 40) then
		AddEventItem(27)
		Msg2Player("Mang về Thuyền nhược ba la mật đa tâm kinh ")
		AddNote("Mang về Thuyền nhược ba la mật đa tâm kinh ")
	end
end;
