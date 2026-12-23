--description: 华山敌人
--author: yuanlan	
--date: 2003/5/17
-- Update: Dan_Deng(2003-08-14)

function OnDeath()
	UTask_world30 = GetByte(GetTask(30),1)
	if ((UTask_world30 == 5) and (HaveItem(50) == 0) and (random(0,99) < 50)) then
		Talk(1,"","Bạn lấy được một cây Vũ Vương Kiếm! Nhưng mới vừa vung lên thì nó đã gãy làm 3 đoạn! Té ra là kiếm giả!")
		Msg2Player("Phát hiện cây Vũ Vương kiếm giả ")
	end
end;
