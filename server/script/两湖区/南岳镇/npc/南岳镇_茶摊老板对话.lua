--两湖区 南岳镇 茶摊老板对话

function main(sel)
	if ( GetTask(1256) == 1 ) then
		 SetTaskTemp(111,GetTaskTemp(111)+1)
		 if ( GetTaskTemp(111) > 3 ) then
		 	Talk(1,"","Nghe nói có một vị sư thái không biết từ miếu nào đến, pháp lực vô biên ngươi đi hỏi thử xem sao.")
		 	SetTask(1256, 2);
		 else
		 	Talk(1,"","Ngươi đến dò la tin tức cái chết của Thị Lang àh? Hài, gần đây dưới chân núi Hoành Sơn có nhiều người chết lắm. Vị bộ khoái Hứa Nhị Gia hay đến quán ta ăn uống cũng chết một cách kì lạ, quan phủ đến giờ chưa tìm ra thủ phạm nữa, làm người ta sợ quá, không biết có manh mối mới chưa? ta cũng không rõ nữa, ngươi đi hỏi thử người khác xem sao.")
		 end
		 return
	elseif ( GetTask(1256) == 2 ) then
		Talk(1,"","Nghe nói có một vị sư thái không biết từ miếu nào đến, pháp lực vô biên ngươi đi hỏi thử xem sao.")
		return
	end;
		 
	i = random(0,2)
	if (i == 0) then
		Talk(1,"","Khách quan! Đã đến Hoành sơn nhất định phải thử trà Vân Vụ ở chỗ chúng ta đấy. ")
	elseif (i == 1) then
		Talk(1,""," 'Danh sơn danh thủy xuất danh trà', trà Vân Vụ là đặc sản của Hoành sơn chúng ta từ lâu đã thành danh, sớm đã được liệt vào danh sách cống phẩm đời Đường. ")
	else
		Talk(1,"","Mùi vị trà Vân Vụ rất nồng, hương khí ngào ngạt, tinh khiết mà không nhạt, nồng mà không chát, pha lên 1 ấm trà, không chỉ có thể được giải khát mà còn có thể giải độc")
	end
end
