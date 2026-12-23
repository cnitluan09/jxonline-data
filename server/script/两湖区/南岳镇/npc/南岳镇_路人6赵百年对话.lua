--两湖区 南岳镇 路人6赵百年对话

function main(sel)

	if ( GetTask(1256) == 1 ) then
		 SetTaskTemp(111,GetTaskTemp(111)+1)
		 
		 if ( GetTaskTemp(111) > 3 ) then
		 	Talk(1,"","Nghe nói có một vị sư thái không biết từ miếu nào đến, pháp lực vô biên ngươi đi hỏi thử xem sao.")
		 	SetTask(1256, 2);
		 	return
		 else
		 	Talk(1,"","tatasố ta sao khổ thế, cái dịch bệnh ấy đã cướp mất người vợ của ta rồi. Từ nay về sau ai nối dõi tông đường cho họ Triệu đây.")
		 	return
		 end
		 return
	elseif ( GetTask(1256) == 2 ) then
		Talk(1,"","Nghe nói có một vị sư thái không biết từ miếu nào đến, pháp lực vô biên ngươi đi hỏi thử xem sao.")
		return
	end

Say("Ta thật xui xẻo, đến bây giờ cũng chưa có con trai, chẳng lẽ Triệu Gia ta thật đứt đoạn hương hoả rồi sao?",0)

end;

