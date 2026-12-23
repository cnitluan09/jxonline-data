-- 扬州 路人NPC 醉半仙（丐帮10级任务）
-- byÊºDan_Deng(2003-07-28)

function main()
	UTask_gb = GetTask(8)
	if (UTask_gb == 10*256+20) then		--10级任务中
		SetTask(8,10*256+30)
		Talk(5,"L10_question_1","Hảo tửu đây! Nuốt rồi vẫn còn tiếc đây!...","Huynh là Túy Bán Tiên? Đây chẳng phải là Huệ Tuyền tửu sao?","Không sai! Ta chính là Túy Bán Tiên, đây là mỹ tửu Huệ Tuyền tửu!","Tại hạ là đệ tử Cái Bang, ngưỡng một tôn huynh đã lâu! Không biết có thể nhường cho tại hạ Huệ Tuyền Tửu được không?","Nếu ngươi trả lời đúng các câu đố của ta, thì bình rượu này xin tặng cho ngươi!")
	elseif (UTask_gb == 10*256+30) then		--重新尝试
		Talk(1,"L10_question_1","Còn chưa phục? Vậy ta sẽ thử tiếp!")
	elseif ((UTask_gb == 10*256+40) and (HaveItem(76) == 0)) then		--如果玩家把酒弄丢了
		Talk(3,"","Cái gì! Ngươi làm mất bình rượu rồi à!","Ôi! Mỹ tửu của ta!","Tốt lắm! Xem ra ngươi cũng có chút kiến thức về rượu! Tặng ngươi đây!")
		AddEventItem(76)
		Msg2Player("Có rượu Huệ tuyền ")
	else
		Talk(1,"","Cạn với ta 1 ly nào! zdô!")
	end
end;

function L10_question_1()
	Say("Câu thứ nhất: chữ 'Huệ Tuyền' trong huệ Tuyền tửu là chỉ cái gì?",4,"Tên người /L10_wrong","Tên địa danh /L10_wrong","Nước suối /L10_question_2","Tên hồ /L10_wrong")
end;

function L10_question_2()
	Say("Câu thứ 2: 'Cử đầu kích minh nguyệt, đối ảnh thành kỷ nhân' là cái gì?",4,"Nhiều người /L10_wrong","3 người /L10_question_3","2 người /L10_wrong","1 người /L10_wrong")
end;

function L10_question_3()
	Say("Câu thứ 3: dưới đây chữ nào là chỉ tên rượu:",4,"Ngọc Dịch /L10_wrong","Quỳnh nhưỡng /L10_wrong","Lục nghĩ /L10_wrong","Phỉ thúy /L10_correct")
end;

function L10_wrong()
	Talk(1,"","sai rồi! Xem ra ngươi không có duyên với bình rượu này rồi!")
end;

function L10_correct()
	Talk(1,"","Tốt lắm! Xem ra ngươi cũng có chút kiến thức về rượu! Tặng ngươi đây!")
	AddEventItem(76)
	SetTask(8,10*256+40)
	AddNote("Có rượu Huệ tuyền ")
	Msg2Player("Có rượu Huệ tuyền ")
end;
