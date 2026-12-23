function OnDeath ()
	Uworld128 = GetTask(128)
	Uworld134 = GetTask(134)
   if (Uworld128 == 30) then
		Uworld134 = SetBit(Uworld134,1,1)
		if (Uworld134 == 1023) then
			SetTask(128,40)
			Msg2Player("Bạn thoát ra khỏi đám Sát Thủ Thần bí và có thể đi giải cứu Giới Vô Tà ")
			AddNote("Bạn thoát ra khỏi đám Sát Thủ Thần bí và có thể đi giải cứu Giới Vô Tà ")
		elseif (Uworld134 ~= GetTask(134)) then
			SetTask(134,Uworld134)
			Msg2Player("Bạn giết được 1 tên Thần Bí Sát thủ ")
		else
			-- 重复杀死同一只NPC，不给提示
		end
	end
end
