--description: 唐门50级任务 青城山响水洞唐禾
--author: yuanlan	
--date: 2003/3/12
-- Update: Dan_Deng(2003-08-13)

function OnDeath()
	UTask_tm = GetTask(2)
	if (UTask_tm == 50*256+60) then
		Talk(1,"","Hừ! Dù ta đã thân bại danh liệt, có đánh bại ta thì ngươi cũng đừng hòng lấy được 'ám khí phổ'! Ta đã giấu nó trong sơn động rồi, cả đời ngươi cũng đừng mong tìm được!")
		SetTask(2, 50*256+80)
		Msg2Player("Đánh bại Đường Hòa tại động Hưởng Thủy Thanh Thành sơn, biết được 'ám khí phổ' được cất giấu trong sơn động ")
		AddNote("Đánh bại Đường Hòa tại động Hưởng Thủy Thanh Thành sơn, biết được 'ám khí phổ' được cất giấu trong sơn động ")
	end
end;
