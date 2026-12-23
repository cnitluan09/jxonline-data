--两湖区 南岳镇 路人4赵银娣对话

function main(sel)

	if ( GetTask(1256) == 1 ) then
		 SetTaskTemp(111,GetTaskTemp(111)+1)

		 if ( GetTaskTemp(111) > 3 ) then
		 	Talk(1,"","Nghe nói có một vị sư thái không biết từ miếu nào đến, pháp lực vô biên ngươi đi hỏi thử xem sao.")
		 	SetTask(1256, 2);
		 else
			 Talk(1,"","Huhuhu,huhumẹ ơi, mẹ mất rồi, trong trấn bây giờ càng ngày càng nhiều người chết nhưng không biết nguyên do. Ông trời ơi! Trả mẹ lại cho ta đi, trả mẹ cho ta.")	 	
		 end
		 return
	elseif ( GetTask(1256) == 2 ) then
		Talk(1,"","Nghe nói có một vị sư thái không biết từ miếu nào đến, pháp lực vô biên ngươi đi hỏi thử xem sao.")
		return
	end

i = random(0,1)

if (i == 0) then
Say("Ta muốn đi học kinh thư, nhưng cha ta không cho, nói con gái đi học không thể ra tiến cử công danh, chỉ là lãng phí tiền. ",0)
return
end;

if (i == 1) then
Say("Cha ta cứ đánh ta, nói ta là kẻ tiêu tiền, ngay cả lúc có mẹ ta cũng đánh. Nếu như ta có bản lĩnh như huynh, cha ta sẽ không còn đánh ta nữa",0)
end;

end;

