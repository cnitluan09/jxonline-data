--两湖区 南岳镇 路人8闻慧对话

function main(sel)

	if ( GetTask(1256) == 1 ) then
		 SetTaskTemp(111,GetTaskTemp(111)+1)
		 if ( GetTaskTemp(111) > 3 ) then
		 	Talk(1,"","Nghe nói có một vị sư thái không biết từ miếu nào đến, pháp lực vô biên ngươi đi hỏi thử xem sao.")
		 	SetTask(1256, 2);
		 	return
		 else
		 	Talk(1,"","Cái bệnh dịch quái ác này đã phong tỏa đường lên núi Hoành Sơn, làm ta hết được diện kiến Độc Cô Đại Hiệp rồi.")
		 	return
		 end
		 return
	elseif ( GetTask(1256) == 2 ) then
		Talk(1,"","Nghe nói có một vị sư thái không biết từ miếu nào đến, pháp lực vô biên ngươi đi hỏi thử xem sao.")
		return
	end

Say("Người cũng lên núi bái kiến Độc Cô Đại hiệp sao? Nhưng ông ấy là thần tượng của ta. Gặp được ông ta, phiền ông ấy viết cho ta một chữ ",0)

end;

