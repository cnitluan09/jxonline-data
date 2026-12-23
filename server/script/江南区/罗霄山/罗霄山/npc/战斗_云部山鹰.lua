-- 江南区 罗宵山 战斗_云部山鹰.lua （消灭采花贼任务）
-- By: Dan_Deng(2004-05-28)

function OnDeath()
	Uworld43 = GetTask(43)
	if (Uworld43 >= 60) and (Uworld43 < 69) then			-- 没杀够10个
		SetTask(43,Uworld43 + 1)
		Msg2Player("Bạn giết được một tên Vân Bộ sơn Ưng ")
	elseif (Uworld43 == 69) or (Uworld43 == 70) then		-- 已经杀够10个
		SetTask(43,70)
		Msg2Player("Bạn giết được mười mấy tên Vân Bộ sơn Ưng, nhìn lại xem Ưng chủ có phản ứng gì không. ")
	end
end
