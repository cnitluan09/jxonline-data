-- 扬州会友客栈 路人NPC 张浚（丐帮40级任务）
-- byÊºDan_Deng(2003-07-28)

function main()
	UTask_gb = GetTask(8)
	if (UTask_gb == 40*256+20) and (HaveItem(236) == 1) then		--40级任务中
		Talk(3,"","Trương đại nhân, ta là đệ tử Cái Bang. Ta có một bức hàm thư quan trọng muốn phải giao ông. Bên trong có chứng cứ của cẩu tặc triều đình cấu kết với giặc Kim.Ngoài ra, Kim quốc âm mưu ám sát ông khi ông trên đường lên kinh. Tuy đệ tử bổn bang đã thay đại nhân hạ thủ những tên sát thủ, nhưng khó mà chắc được chúng có ra tay nữa hay không? Xin đại nhân hãy cố gắng bảo trọng!","ồ! Lại có chuyện như thế! Đa tạ quý bang đã ra tay tương trợ, bức hàm thư này rất quan trọng. Ta nhất định sẽ đích thân gặp hoàng thượng. Không phải chỉ vì sự an nguy của ta, mà phải lấy Quốc nạn làm đầu! Cái mạng ta nào có xá chi!","Trương đại nhân là trụ cột quốc gia! Xin hãy bảo trọng! Tại hạ đi đây!")
		DelItem(236)
		SetTask(8,40*256+30)
		AddNote("Giao bức Thích sát mật hàm cho Trưong Tuấn ")
		Msg2Player("Giao bức Thích sát mật hàm cho Trưong Tuấn ")
	else
		Talk(1,"","Quốc gia lâm nguy, là con dân phải có trách nhiệm với đất nước.Yên tâm! Ta nhất định sẽ không làm ngươi thất vọng!")
	end
end;
