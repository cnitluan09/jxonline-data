--description: 秦陵农夫　天忍30级任务
--author: yuanlan	
--date: 2003/5/19
-- Update: Dan_Deng(2003-08-14)

function main()
	UTask_tr = GetTask(4);
	if ((UTask_tr == 30*256+20) and (HaveItem(62) == 0)) then			-- 任务状态对话
		Talk(3, "select", "Hôm qua ta làm vườn, nhặt được một viên ngọc màu, phát ra ánh sáng trông rất lì lạ. Nhưng chẳng thể ăn chẳng thể mặc,vậy dùng vào việc gì? Tháng trước Vương Thất cùng thôn cũng đào được một túi bạc, nhà đó số đỏ thế không biết? Họ thì đào được túi bạc còn ta thì đào được một cục đá, thật xui xẻo!", " (Chẳng lẽ là là Vân Mộng Tử?!) Đại thúc! Ta muốn mua viên đá này! Thúc bán không?", "Ta không nghe lầm chứ, thật sự ngươi muốn mua à? (Gặp may rồi, đúng là một thằng ngốc!) . Được được! Chỉ cần ngươi đưa ta 100 lượng thì viên đá này là của ngươi")
	elseif (UTask_tr >=30*256+20) then								--执行完30级任务
		Talk(1,"","Ngươi còn muốn mua nữa không? Lần sau ta đào được sẽ bán rẻ hơn cho!")
	else						-- 缺省对话
		Talk(1,"","Cả đời làm ruộng, biết đến khi nào mới đào được châu báu để phát tài đây!")
	end
end;

function select()
	if (GetCash() >= 100) then
		Pay(100)
		AddEventItem(62)
		Msg2Player("Được Bảo Thạch Vân Mộng Tử ")
		AddNote("Trong khu rừng ngoài Tần Lăng địa, gặp một người nông dân, mua được Bảo Thạch Vân Mộng Tử. ")
	else
		Talk(1,"","Khi nào đủ tiền, lại đến tìm ta nhé!")
	end
end;
