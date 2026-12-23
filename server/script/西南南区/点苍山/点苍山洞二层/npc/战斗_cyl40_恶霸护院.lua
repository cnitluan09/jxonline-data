-- 点苍山恶霸洞 战斗NPC ？？？02（翠烟门40级任务）
-- byÊºDan_Deng(2003-07-26)

function OnDeath()
	UTask_cy = GetTask(6)
	if (UTask_cy == 40*256+20) and (HaveItem(196) == 0) and (random(0,100) < 40) then				-- 40%的机率成功
		AddEventItem(196)
		Msg2Player("Lấy được chìa khoá sắt ")
		AddNote("Tìm ra chìa khoá sắt ")
	end
end;
