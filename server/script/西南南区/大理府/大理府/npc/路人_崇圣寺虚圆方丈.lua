-- 大理城　路人　崇圣寺虚圆方丈（翠烟门50级任务）
-- byÊºDan_Deng(2003-07-27)

function main()
	UTask_cy = GetTask(6)
	if (UTask_cy == 50*256+10) then		--50级任务
		SetTask(6,50*256+32)
		Talk(4,"","Phương trượng đại sư! ta là đệ tử Thúy Yên, Chưởng môn bảo ta đến giúp quý tự tìm lại bảo vật.","A Di Đà Phật! Vậy làm phiền Thí chủ! Bọn cưoớp đã trốn vào Thiên Tầm Tháp.","Tháp này là thánh địa của Đại Lý, cho nên để phòng người khác xâm nhập vào nên trong tháp có rất nhiều đồng nhân. Khi Thí chủ vào bắt tên trộm cần phải cẩn thận!","Đại sư yên tâm! ")
	elseif (UTask_cy == 50*256+32) and (HaveItem(5) == 1) then		-- 完成
		SetTask(6,50*256+50)
		DelItem(5)
		Talk(3,"","Phương Trượng Đại Sư! Đây là Vũ Đồng Quan Âm mà quý tự đã bị mất, bây giờ xin được hoàn trả lại.","A Di Đà Phật! Bảo vật trấn tự đã tìm lại được, đúng là Bồ Tát phù hộ! Cảm ơn Thí chủ! Xin chuyển lời cảm ơn đến Chưởng môn quý phái.","Đại sư không nên khách sáo!")
		Msg2Player("Giao Vũ Đồng Quan Âm cho Hư viên phương trượng ")
		AddNote("Giao Vũ Đồng Quan Âm cho Hư viên phương trượng ")
	elseif (UTask_cy >= 50*256+32) and (UTask_cy < 50*256+50) then		-- 任务过程中
		Talk(1,"","Tất cả trông nhờ vào nữ thí chủ ta sẽ ở đây độc kinh cầu nguyện cho thí chủ.")
	elseif (UTask_cy >= 50*256+50) then						-- 任务完成以后
		Talk(1,"","Xin đa tạ Thí chủ! Ân đức của Thí chủ Bổn tự không biết lấy gì để cảm kích.")
	else
		Talk(3,"","Vũ Đồng Quan Âm là một trong những Sùng Thánh Ngũ Bảo của bổn tự, đây là niềm tự hào của Sùng Thánh Tự ","Người xuất gia sao mà có lòng kiêu ngạo hiếu thắng chứ? ","Lời giáo huấn của thí chủ thật khiến bần tăng phải suy xét lại. A Di Đà Phật, A Di Đà Phật, A Di Đà Phật. ")
	end
end;
