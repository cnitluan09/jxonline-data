--description: 唐门30级任务 青城山白云洞绑匪
--author: yuanlan	
--date: 2003/3/11
-- Update: Dan_Deng(2003-08-13)

function OnDeath()
	UTask_tm = GetTask(2);
	if (UTask_tm == 30*256+20) then 
		Talk(1,"","Hừ! Muốn đánh bại ta à! Đừng tưởng rằng dễ dàng đoạt được 'Hỏa Khí Phổ'. Thành thật nói với ngươi, 'Hỏa Khí Phổ' đang để trong rương báu. Chìa khóa rương ta để trong động, ngươi có giỏi hãy vào động mà tìm!")
		SetTask(2, 30*256+30)
		AddNote("Đánh bại Đại Đầu Mục Cuồng Sa, biết được Hoả Khí Phổ được cất trong một bảo rương. Cần phải tìm được chìa khóa! ")
		Msg2Player("Đánh bại Đại Đầu Mục Cuồng Sa, biết được Hoả Khí Phổ được cất trong một bảo rương. Cần phải tìm được chìa khóa! ")
	end
end;	
