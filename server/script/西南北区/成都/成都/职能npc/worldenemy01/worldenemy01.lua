--description: 成都野外野猪 世界任务
--author: yuanlan	
--date: 2003/4/1

function OnDeath()
	Uworld11 = GetTask(11)
	if (Uworld11 < 255) and (Uworld11 >= 1) and (random(0,99) < 10) then		-- 任务中，10%几率
		if (Uworld11 < 10) then					-- 到达十只后不再计数
			Uworld11 = Uworld11 + 1
			SetTask(11,Uworld11)
			Msg2Player("Ta đã giết chết 1 con heo rừng chuyên quấy nhiễu dân làng, trước mắt tổng cộng đã giết chết "..(Uworld11 - 1).."Con ")
		else
			SetTask(11,100)
			Msg2Player("Ta đã giết chết 10 con heo rừng, có thể trở về phục mệnh được rồi ")
		end
	end
end;
