--龙门镇 路人 赵眉儿 新手任务：捎口信
-- By: Dan_Deng(2003-09-04)

function main(sel)
	UTask_world26 = GetTask(26)
	if (UTask_world26 == 3) then		-- 任务中
		Talk(8,"W26_step2","Mi Nhi cô nương! Có người nhờ ta báo tin cho cô ","Tin gì vậy?","Tiêu Dịch ảnh đã chết.","Cái gì?","Tiêu Dịch ảnh đã chết rồi.","Không thể nào...Ngươi gạt ta! Ta không tin!"," (Rốt cuộc là thế nào?) "," Là ai nói với ngươi?")
	else				-- 非任务对话
		Talk(1,"","Ta ngày tháng ở đây chờ mong, cuối cùng thì đợi đến khi nào đây?")
	end
end;

function W26_step2()
	Talk(1,"","Ta ta không thể nói được! Cáo từ!")
	SetTask(26,6)
	AddNote("Mang tin này nói với Triệu Mi Nhi, không ngờ phản ứng của nàng ta mạnh mẽ như vậy. Hay là ta quay lại hỏi lão ăn mày. ")
	Msg2Player("Mang tin này nói với Triệu Mi Nhi, không ngờ phản ứng của nàng ta mạnh mẽ như vậy. Hay là ta quay lại hỏi lão ăn mày. ")
end;
