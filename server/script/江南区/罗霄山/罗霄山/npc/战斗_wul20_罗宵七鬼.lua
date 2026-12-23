-- 罗宵山迷宫 战斗NPC 色鬼01（五毒20级任务）
-- byÊºDan_Deng(2003-08-05)

function OnDeath()
	UTask_wu = GetTask(10)
	i = GetItemCount("Đầu người  ")
	if (UTask_wu == 20*256+10) and (i < 7) and (random(0,99) < 80) then		-- 在任务中，按机率打出。
		AddEventItem(85)
		if (i >= 6) then
			Msg2Player("Bạn giết được La Tiêu thất quỷ, lấy đủ 7 cái đầu ")
			AddNote("Bạn giết được La Tiêu thất quỷ, lấy đủ 7 cái đầu, giao cho Bạch Doanh Doanh ")
		else
			Msg2Player("Nhận được một cái đầu người ")
		end
	end
end;
