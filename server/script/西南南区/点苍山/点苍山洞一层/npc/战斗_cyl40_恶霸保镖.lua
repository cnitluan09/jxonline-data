-- 点苍山恶霸洞 战斗NPC ？？？01（翠烟门40级任务）
-- byÊºDan_Deng(2003-07-26)

function OnDeath()
	UTask_cy = GetTask(6)
	if (UTask_cy == 40*256+20) and (HaveItem(197) == 0) and (random(0,100) < 50) then			-- 50%的机率成功
		AddEventItem(197)
		Msg2Player("Lấy được chìa khoá Đồng ")
		AddNote("Tìm được chìa khoá Đồng ")
	end
end;
