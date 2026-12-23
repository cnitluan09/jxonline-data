-- 龙门镇 战斗 野猪 新手任务：野猪肉
-- ByÊºDan_Deng(2003-09-17)

function OnDeath()
	UTask_world27 = GetTask(27)
	if (UTask_world27 == 5) and (random(0,99) < 80) then
		AddEventItem(228)
		if (GetItemCount(228) >= 3) then
			Msg2Player("Khi nào ngươi lấy đựợc 3 miếng thịt heo rừng thì mới có thể đi tiếp ")
			AddNote("Khi nào ngươi lấy đựợc 3 miếng thịt heo rừng thì mới có thể đi tiếp ")
		else
			Msg2Player("Giết được một con heo rừng thì bạn lấy được một miếng thịt ")
		end
	end
end;
