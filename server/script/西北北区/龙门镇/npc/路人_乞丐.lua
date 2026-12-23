--龙门镇 路人 乞丐 新手任务：捎口信
-- By: Dan_Deng(2003-09-04)

Include("\\script\\global\\itemhead.lua")

function main(sel)
	UTask_world26 = GetTask(26)
	if (UTask_world26 == 0) and (GetLevel() >= 2) then		-- 任务启动
		if (GetSex() == 0) then
			Talk(4,"W26_get","Vị đại hiệp này, xin giúp ta 1 việc. ","Sao?","Bạn có thể giúp ta chuyển lời tới Mi Nhi cô nương trong trấn không? ","Lời gì. ")
		else
			Talk(4,"W26_get","Vị đại hiệp này, xin giúp ta 1 việc. ","Sao?","Bạn có thể giúp ta chuyển lời tới Mi Nhi cô nương trong trấn không? ","Lời gì. ")
		end
	elseif (UTask_world26 == 6) then
		Talk(1,"W26_prise","Rốt cuộc ngươi đã bảo ta nói ra ý nghĩa gì khiến cho Triệu My Nhi đau khổ tuyệt vọng!? Thật là đáng thương!")
	elseif (UTask_world26 >= 10) then
		Talk(1,"","Trăng sớm chẳng thể sáng, nỗi buồn đau tim gan! Ai nói mùa xuân đẹp, chỉ thấy hoa rụng tàn. Ôi! Lưu lạc như thế này thì còn mặt mũi nào gặp mọi người!")
	else				-- 非任务对话
		Talk(1,"","Cái gì? Bố thí cho ta à? Đi đita đâu có xin tiền! Đừng có nghĩ ta là ăn mày.")
	end
end;

function W26_get()
	Say("Hãy nói với cô ấy là Tiêu Dịch ảnh đã chết rồi. Còn nữa, không được nói là ta nói!",2,"Giúp /W26_get_yes","Không giúp /W26_get_no")
end

function W26_get_yes()
	Talk(1,"","Không biết ngươi nói gì nữa! Nhưng ta cũng sẽ đi một chuyến!")
	SetTask(26,3)
	AddNote("Nhiệm vụ kế tiếp: Gíup lão ăn mày đưa tin cho Triệu Mi Nhi ")
	Msg2Player("Nhiệm vụ kế tiếp: Gíup lão ăn mày đưa tin cho Triệu Mi Nhi ")
end

function W26_get_no()
	Talk(2,"","Thật là thỉnh cầu kỳ lạ! Huynh không nói rõ thì ta không giúp đâu.","Vậy. ta tìm người khác giúp vậy!")
end

function W26_prise()
	Talk(1,"",":một lời khó nói hết! Đây có chú thành ý! Xin nhận lấy!")
	SetTask(26,10)
	AddNote("Nói phản ứng của Triệu Mi Nhi cho Cái Bang, hoàn thành nhiệm vụ. ")
	Msg2Player("Nói phản ứng của Triệu Mi Nhi cho Cái Bang, hoàn thành nhiệm vụ. ")
	p1,p2,p3,p4,p5,p6 = RndItemProp(6,15)
	if(GetSex() == 0) then
		AddItem(0, 8, 1, 1, random(0,4), GetLucky(), p1,p2,p3,p4,p5,p6)
		Msg2Player("Được một mảnh Ngưu bì Hộ Uyển. ")
	else
		AddItem(0, 8, 0, 1, random(0,4), GetLucky(), p1,p2,p3,p4,p5,p6)
		Msg2Player("Được một Thanh Đồng Ngọc Trạc. ")
	end
	AddRepute(5)
	Msg2Player("Danh vọng của bạn tăng thêm 5 điểm ")
end
