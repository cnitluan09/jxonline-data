-- 江南区 罗宵山 战斗_雷部狂狼.lua （消灭采花贼任务）
-- By: Dan_Deng(2004-05-28)

function OnDeath()
	Uworld43 = GetTask(43)
	if (Uworld43 >= 20) and (Uworld43 < 29) then			-- 没杀够10个
		SetTask(43,Uworld43 + 1)
		Msg2Player("Bạn giết được một tên Lôi bộ Cuồng Lang ")
	elseif (Uworld43 == 29) or (Uworld43 == 30) then		-- 已经杀够10个
		SetTask(43,30)
		Msg2Player("Bạn giết được mười mấy tên Lôi bộ Cuồng Lang, quay lại xem Lang chủ có phản ứng gì không. ")
	end
end
