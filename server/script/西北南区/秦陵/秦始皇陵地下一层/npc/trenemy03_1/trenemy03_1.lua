--description: 秦陵地下一层敌人
--author: yuanlan	
--date: 2003/5/19
-- Update: Dan_Deng(2003-08-14)

function OnDeath()
	UTask_tr = GetTask(4);
	if (UTask_tr == 30*256+20) and (HaveItem(59) == 0) then
		AddEventItem(59)
		Msg2Player("Được Bảo Thạch Cáp Huyết Hồng. ")
		AddNote("Tại Tần Lăng địa, đánh bại tên trộm Bảo Ngọc, được Bảo Thạch Cáp Huyết Hồng. ")
	end
end;	
