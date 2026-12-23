--description: 剑阁蜀道锁云洞敌人
--author: yuanlan	
--date: 2003/5/19
-- Update: Dan_Deng(2003-08-14)

function OnDeath()
	UTask_tr = GetTask(4);
	if (UTask_tr == 40*256+20) and (HaveItem(159) == 0) then					--取消对任务物品有无的判断，以便重做任务
		AddEventItem(159)
		Msg2Player("Bắt dễ dàng tên họ Liêu, trên người hắn tìm được một bức mật thư viết gửi triều đình nhà Tống. ")
--		SetTask(4, 45)
		AddNote("Bắt được tên họ Liêu tại Kiếm Các Độc đạo, Toả Vân động, lấy được một bức mật thư gửi cho Tống quốc. ")
	end
end;
