--description: 襄阳城衙门秘道敌人
--author: yuanlan	
--date: 2003/5/17
-- Update: Dan_Deng(2003-08-17)

function OnDeath()
	UTask_wd = GetTask(5)
	UTask_wd60sub = GetByte(GetTask(17),3)
	if (UTask_wd == 60*256+20) and (UTask_wd60sub == 2) then
		Talk(2, "", "Cẩu quan! Nhớ lấy, từ nay đừng bao giờ hà hiếp dân lành. Nếu không, anh hùng trong thiên hạ đều không tha cho ngươi!", "Tướng thủ Tương Dương: Không dám! Ta sợ lắm!")
		Msg2Player("Giáo huấn thành công Tương Dưong Thủ tướng. ")
		SetTask(17, SetByte(GetTask(17),3,5))
		AddNote("Tiến vào đường hầm ở nha môn, đánh bại Tương Dưong Thủ tướng, tiêu diệt chế độ cai trị bạo tàn ở Tương Dương ")
	end
end;
