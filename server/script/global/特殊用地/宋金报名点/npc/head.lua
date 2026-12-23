
function talk_yulongtie()
	Say("Đây là thiệp mời mà Ngọc Long Trang Chủ đưa cho các anh hùng hào kiệt  trong thiên hạ, không phải ai cũng có thể có được nó.",
		2,
		"Ta sử dụng Nhạc Vương Hồn Thạch để đổi/get_yulongtie",
		"Để ta suy nghĩ lại/Cancel")
end

-- 用岳王魂之石换取钰龙英雄帖
function get_yulongtie()
	if (CalcEquiproomItemCount(4, 507, 1, -1) < 1) then
		Say("Ngươi không có Nhạc Vương Hồn Thạch, tiếp tục đi luyện thêm rồi hãy đến nhé.")
	else
		Say("Ngươi xác định dùng Nhạc Vương Hồn Thạch để đổi lấy Ngọc Long anh Hùng Thiếp để đi vào Kiếm Gia Mê Cung chứ?",
			2,
			"Muốn/exchange_yulongtie",
			"Để ta suy nghĩ lại/Cancel")	
	end
end

function exchange_yulongtie()
	if (CalcFreeItemCellCount() == 0) then
		Say("Chỗ trống hành trang không đủ.")
	elseif (CalcEquiproomItemCount(4, 507, 1, -1) >= 1 and 
		ConsumeEquiproomItem(1, 4, 507, 1, -1) == 1) then
		AddItem(6, 1, 2622, 1, 0, 0)
		Msg2Player("Ngươi nhận được 1 Ngọc Long Anh Hùng Thiếp.")
	end
end
