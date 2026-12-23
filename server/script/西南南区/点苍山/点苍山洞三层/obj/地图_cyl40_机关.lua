-- 点苍山恶霸洞 路人NPC 机关（翠烟门40级任务）
-- byÊºDan_Deng(2003-07-26)

function main()
	UTask_cy = GetTask(6)
	if (UTask_cy == 40*256+20) then
		if (HaveItem(197) == 1) and (HaveItem(196) == 1) and (HaveItem(198) == 1) then		--带着40级任务并且钥匙齐全
			DelItem(197)
			DelItem(196)
			DelItem(198)
			SetTask(6,40*256+30)
			AddNote("Đánh bại trợ thủ của tên ác bá, lấy ba chìa khóa mở cửa ba phòng tối cứu những thiếu nữ bị bắt khác. ")
			Msg2Player("Đánh bại trợ thủ của tên ác bá, lấy ba chìa khóa mở cửa ba phòng tối cứu những thiếu nữ bị bắt khác. ")
		else
			Msg2Player("Bạn tìm ra cơ quan phòng tối giam các thiếu nữ, nhưng cần có 3 chiếc chìa khóa mới mở được cơ quan này. ")
		end
	else
		Msg2Player("ở đây có một cơ quan nhưng không biết dùng làm gì. ")
	end
end;
