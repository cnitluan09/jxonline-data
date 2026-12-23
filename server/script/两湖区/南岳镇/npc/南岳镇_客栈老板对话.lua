--两湖区 南岳镇 客栈老板对话

function main(sel)

	if ( GetTask(1256) == 1 ) then
		 SetTaskTemp(111,GetTaskTemp(111)+1)

		 if ( GetTaskTemp(111) > 3 ) then
		 	Talk(1,"","Nghe nói có một vị sư thái không biết từ miếu nào đến, pháp lực vô biên ngươi đi hỏi thử xem sao.")
		 	SetTask(1256, 2);
		 else
		 	Talk(1,"","Khách quan xin mời vào, đừng sợ, đừng sợ, tuy trong sãnh đường có mấy cái quan tài nhưng chúng ta vẫn mở cửa đón khác đừng để ý đến mấy vụ dịch bệnh ấy. Cái gì? ta không sợ mới lạ đó, lỡ lăn ra chết một đóng thì sao đây. Hihihi, tiểu điếm đây an toàn mà, đương nhiên trong thời buổi loạn lạc này tiền thuê phòng có hơi cao một chút đấy.")		 
		 end
		 return
	elseif ( GetTask(1256) == 2 ) then
		Talk(1,"","Nghe nói có một vị sư thái không biết từ miếu nào đến, pháp lực vô biên ngươi đi hỏi thử xem sao.")
		return
	end
	
Say("Người cũng lên núi bái kiến Độc Cô Đại hiệp sao? Nhưng ông ấy là thần tượng của ta. Gặp được ông ta, phiền ông ấy viết cho ta một chữ ",0);

end;

