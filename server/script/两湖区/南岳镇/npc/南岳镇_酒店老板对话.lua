--两湖区 南岳镇 酒店老板对话

function main(sel)

	if ( GetTask(1256) == 1 ) then
		 SetTaskTemp(111,GetTaskTemp(111)+1)
		 if ( GetTaskTemp(111) > 3 ) then
		 	Talk(1,"","Nghe nói có một vị sư thái không biết từ miếu nào đến, pháp lực vô biên ngươi đi hỏi thử xem sao.")
		 	SetTask(1256, 2);
		 else
		 	Talk(1,"","Vị khách quan này xin dừng bước, quán nhỏ chúng ta không dám mở cửa nữa. Gần đây thị trấn này nhiều người chết một cách kì lạ, chỗ chúng ta đây cũng chết mấy người khách qua đường. Hiện tại quan phủ đang điều tra, tiểu nhân đây rất sợ chốn quan trường nên không thể mở cửa tiếp ngài được xin ngài bỏ qua cho.")		 	
		 end
		 return
	elseif ( GetTask(1256) == 2 ) then
		Talk(1,"","Nghe nói có một vị sư thái không biết từ miếu nào đến, pháp lực vô biên ngươi đi hỏi thử xem sao.")
		return
	end

Say("Sau khi Độc Cô Đại Hiệp của Hoành Sơn làm Võ Lâm Minh Chủ, nam Nhạc Trấn nhỏ của chúng ta cũng náo nhiệt hẳn lên; các hiệp khách kiếm hiệp đến đây rất nhiều, làm ăn buôn bán của quán rượu nhỏ này cũng đắt hơn trước",0);

end;

