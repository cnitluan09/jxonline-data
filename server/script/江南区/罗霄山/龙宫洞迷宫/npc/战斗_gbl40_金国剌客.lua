-- 罗霄山 战斗NPC 埋伏金兵 丐帮40级任务
-- byÊºDan_Deng(2003-07-28)

function OnDeath()
	UTask_gb = GetTask(8);
	if (UTask_gb == 40*256+10) and (HaveItem(236) == 0) and (random(0,100) < 33) then		--33%几率
		AddEventItem(236)
		AddNote("Đánh bại đám phục binh người Kim, phát hiện ra bức mật hàm liên minh ")
		Msg2Player("Đánh bại đám phục binh người Kim, phát hiện ra bức mật hàm liên minh ")
	end
end;
