-- 战斗_绝杀.lua  （世界任务：洗清冤屈）
-- By: Dan_Deng(2004-04-15)

function OnDeath()
	Uworld51 = GetTask(51)
	if (Uworld51 == 60) then		-- 任务中，是打的第一个小BOSS
		SetTask(51,61)
		Talk(1,"","Huynh đệ Tuyệt Trảm ta sẽ báo thù cho ngươi!")
	elseif (HaveItem(377) == 0) and ((Uworld51 == 62) or (Uworld51 == 70) or (Uworld51 == 80)) then		-- 任务中，可以得秘笈
		Talk(1,"","Đáng ghét!")
		SetTask(51,70)
		AddEventItem(377)		-- "唐门秘笈"
		Msg2Player("Bạn giết chết Kim quốc thích khách, phát hiện trong người hắn quyển Đường môn mật cấp ")
	end
end
