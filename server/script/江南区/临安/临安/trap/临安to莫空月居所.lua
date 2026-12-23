
function main()
	Uworld43 = GetTask(43)
	if (Uworld43 == 90) and (HaveItem(381) == 1) and (HaveItem(382) == 1) then
		SetTask(43,100)
		DelItem(381)
		DelItem(382)
		Talk(7,"U43_go","Cứu mạng! Xin cứu mạng!","Dừng tay!","To gan! Dám can thiệp vào chuyện của bổn công tử à?","Ngươi là một tên bẩn thỉu giả danh thành kẻ phong lưu! Ngươi còn muốn hại thêm bao nhiêu người nữa?","Ha! Ha! Ha! Triều đình thì thối nát. Chiến loạn xảy ra khắp nơi. Ai cũng chỉ muốn sống yên thân. Ngay cả Hoàng Thượng còn không chú ý đến ta. Ngươi lại cứ muốn nhúng tay?","Đừng nhiều lời! Đánh đi!","Hừm! Muốn làm anh hùng ư? Để xem ngươi có bản lĩnh gì!")
	elseif (Uworld43 == 100) then
		Talk(1,"U43_go","Ha!Ha! Bọn thủ hạ của ta còn nương tay nên mới để cho ngươi giữ được mạng đến đây. ")
	elseif (Uworld43 == 90) then			-- 任务中，道具丢了不让进的提示
		Talk(1,"","Bạn đã thử hồi lâu nhưng cánh cửa vẫn không mở! Chỉ nghe được tiếng con gái kêu la!")
		Msg2Player("Không có hai chiếc chìa khóa Vân-Lôi thì ngươi sẽ không thể vào nơi của công tử để chế ngự hắn. ")
	end
end

function U43_go()
	SetFightState(1)
	NewWorld(233, 1597,3207)
end
