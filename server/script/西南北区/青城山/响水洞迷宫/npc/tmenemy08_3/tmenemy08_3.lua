--description: 唐门50级任务 青城山响水洞怪物
--author: yuanlan	
--date: 2003/3/12
-- Update: Dan_Deng(2003-08-13)

function OnDeath()
	UTask_tm = GetTask(2)
	if ((UTask_tm == 50*256+80) and (HaveItem(48) == 0)) then					--没有暗器谱
		AddEventItem(48) 
--		SetTask(2, 59)
		AddNote("Đánh bại kẻ địch ở động Hưởng Thủy, lấy được 'ám khí phổ' ")
		Msg2Player("Lấy đuợc ám khí phổ ")
	end
end;
