function main()
	if ( GetTask(1203) == 10 ) then
		SetPos(1414,3197);
		Msg2Player("Trước tiên phải đối thoại trước với Dịch Quan trong khu vực")
	elseif ( GetTask(1203) == 21 ) then
		SetPos(1414,3197);
		Msg2Player("Hãy đối thoại với Dịch Quan trong bản đồ trước để tiếp tục nhiệm vụ.")
	elseif ( GetTask(1203) == 20 ) then
		SetPos(1414,3191);
		Msg2Player("Muốn ra khỏi bản đồ này hãy đi tìm Tiêu Trấn")
	elseif ( GetTask(1203) == 30 or GetTask(1203) == 25 or   GetTask(1203) == 0 ) then
		SetPos(1414,3197);
		Msg2Player("Xin lỗi! Hiện tại bạn không thể vào ải được.")
	end
end