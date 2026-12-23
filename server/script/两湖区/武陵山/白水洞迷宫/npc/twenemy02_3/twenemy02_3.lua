--description: 武陵山 白水洞敌人3　天王20级任务
--author: yuanlan	
--date: 2003/4/25
-- Update: Dan_Deng(2003-08-16)

function OnDeath()
	UTask_tw = GetTask(3)
	if (UTask_tw == 20*256+50) then
		UTask_twtmp20 = SetBit(GetTaskTemp(10),3,1)
		SetTaskTemp(10,UTask_twtmp20)
		if (UTask_twtmp20 == 7) then		-- bin: 100 + 010 + 001
			Msg2Player("Đánh bại thổ phỉ, dân chúng trong thôn phụ cận tặng một lá cờ gấm để tạ ơn. ")
			AddEventItem(92) 
--			SetTask(3, 28)
			AddNote("Tại Bạch Thủy động Vũ Lăng sơn, đánh bại 3 tên cầm đâu băng thổ phỉ mạo nhận Thiên Vương bang, được dân chúng phụ cận tặng một lá cờ gấm. ")
		end
	end
end;
