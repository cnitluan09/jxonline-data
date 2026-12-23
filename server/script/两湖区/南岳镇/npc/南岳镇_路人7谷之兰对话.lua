--两湖区 南岳镇 路人谷之兰对话

function main(sel)

	if ( GetTask(1256) == 1 ) then
		 SetTaskTemp(111,GetTaskTemp(111)+1)

		 if ( GetTaskTemp(111) > 3 ) then
		 	Talk(1,"","Nghe nói có một vị sư thái không biết từ miếu nào đến, pháp lực vô biên ngươi đi hỏi thử xem sao.")
		 	SetTask(1256, 2);
		 	return
		 else
		 	Talk(1,"","Hết rồi, hết thật rồi, đáng lý ra ta có thể gả cho một vị anh hùng hào kiệt vừa mới vào trấn này ở. Không ngờ anh ta bị căn bệnh dịch cướp mất mạng, đáng tiếc quá đi. Hừ......ta không rõ đầu đuôi thế nào nữa ngươi thử đi hỏi người khác xem sao.")
		 	return
		 end
		 return
	elseif ( GetTask(1256) == 2 ) then
		Talk(1,"","Nghe nói có một vị sư thái không biết từ miếu nào đến, pháp lực vô biên ngươi đi hỏi thử xem sao.")
		return
	end

i = random(0,1)

if (i == 0) then
Say("Độc Cô phu nhân thật có phúc, tướng công là một đại anh hùng,thật khiến ta ngưỡng mộ ",0)
return
end;

if (i == 1) then
Say("Quan trọng nhất của một đời con gái chính là không nên gả nhầm người. Sau này ta cũng phải lấy một Đại hiệp có tình cảm dịu dàng",0)
end;

end;

