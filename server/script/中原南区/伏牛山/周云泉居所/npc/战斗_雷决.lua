--中原南区\伏牛山\周云泉居所\战斗_雷决.lua
--by xiaoyang (2004\4\20)

function OnDeath()
Uworld129 = GetTask(129)
	if (Uworld129 == 55) then
		SetTask(129,60)
		Talk(1,"",".....Không ngờ ngươi lại lợi hại như vậy! Lôi Quyết ta chẳng qua chỉ là một đệ tử yếu kém của Thiên Nhẫn giáo. Sẽ có người báo thù cho ta! Võ lâm Trung Nguyên sẽ bị diệt vong....")
		Msg2Player("Đánh bại Lôi Quyết, cứu được Chu Vân Tuyền đã bị thương. ")
		i = random(0,99)
		if (i < 33) then
			NewWorld(41, 1951, 2989)
		elseif (i < 67) then
			NewWorld(41, 1685, 3268)
		else
			NewWorld(41, 1788, 3085)
		end
   end
end
