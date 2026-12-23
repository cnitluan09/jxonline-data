--两湖区 南岳镇 路人5王守义对话

function main(sel)

	if ( GetTask(1256) == 1 ) then
		 SetTaskTemp(111,GetTaskTemp(111)+1)

		 if ( GetTaskTemp(111) > 3 ) then
		 	Talk(1,"","Nghe nói có một vị sư thái không biết từ miếu nào đến, pháp lực vô biên ngươi đi hỏi thử xem sao.")
		 	SetTask(1256, 2)
		 else
		 	Talk(1,"","Ngươi lại hỏi thăm cái chết của Thị Lang àh? ta có biết đâu? Nghe nói Độc Cô Đại Hiệp cấm con gái ông ta Độc Cô Văn xuống núi nữa đấy, đủ thấy cái dịch bệnh này ghê gớm biết chừng nào, hix......")
		 	return		
		 end
		 return
	elseif ( GetTask(1256) == 2 ) then
		Talk(1,"","Nghe nói có một vị sư thái không biết từ miếu nào đến, pháp lực vô biên ngươi đi hỏi thử xem sao.");
		return
	end

i = random(0,2)

if (i == 0) then
Say("Nghe nói phu nhân của Độc Cô Đại Hiệp không chỉ rõ võ nghệ cao cường, mà còn là một mỹ nhân nữa ",0)
return
end;

if (i == 1) then
Say("Nghe nói Độc Cô Đại Hiệp và Độc Cô phu nhân vốn là kẻ thù, không ngờ lại yêu nhau vứt bỏ hiềm nghi,kết thành gia quyến. Trên giang hồ còn lưu lại một giai thoại đấy. ",0)
return
end;

if (i == 2) then
Say("Con gái Độc Cô Đại Hiệp Độc Cô Văn thường đến thị trấn chơi, là người nghịch ngợm lanh lợi",0)
end;

end;

