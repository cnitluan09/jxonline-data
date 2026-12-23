Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\task\\newtask\\branch\\zhongli\\branch_zhonglitasknpc.lua")

function main()
dofile("script/西南南区/大理府/大理府/npc/路人_龙追舞.lua")
	Uworld42 = GetTask(42)
	Uworld1057 = nt_getTask(1057)
		branch_longzhuiwu()
	if (Uworld42 == 50) then
		Talk(12,"aaa","Long Truy Vũ: Không cần phải nói, ta biết tất cả mọi chuyện. Tiểu huynh đệ, ba mươi năm trước Trung Nguyện đã từng có bốn võ nhân, các bằng hữu khách khí xưng là 'Võ lâm tứ kỳ' ngươi có từng nghe nói?","Người chơi: tại hạ xuất đạo rất muộn nên không rõ lắm.","Long Truy Vũ: Giang hồ rộng lớn, không thể trách ngươi được. Trong bốn người ta bé nhất, làm đồ long đoạt pháp. Cùng 2 huynh đệ Đạo Nhân Què và Vô Danh Thần Tăng. Lão Đại của chúng ta là Thương Lượng Khách, trong tay nắm tuyệt kỹ, lúc ấy không đối thủ.","Người chơi: Hóa ra tiền bối từng là Vũ Mục Tướng lĩnh, thất kính thất kính","Long Truy Vũ: Không có gì phải ngưỡng mộ. Hoàng Thượng dùng kim bài lệnh tiễn chiêu giết nguyên soái tại Phong Ba Đình, chúng ta bị Tần Quái thủ hạ truy sát. Lão đại thảm nhất, cả gia đình đã bị giết sạch, phải rơi vào cảnh cô độc một mình.","Người chơi: Thế sự đã rõ Lão đại của huynh như thế nào rồi?","Long Truy Vũ:Hiện giờ lão đại đã nữa tỉnh nữa điên, bắt giữ con người khác xem là con mình.Người không biết lấy cải ném hắn, hắn cũng không né. Người không giống người.ư","Người chơi: Hẳn là đứa trẻ bị Thương Lạng Khách bắt đi?","Long Truy Vũ: Đúng. Để kỷ niệm sinh thần 90 của mình, hắn đã bắt một vài đứa bé làm con cháu, không có ý định làm hại chúng. Ngươi đi tìm người, không được làm hại lão đại ta.","Người chơi: Long đại hiệp nói đùa, võ công của tại hạ sao so sánh được với Thương Lạng Khách tiền bối.","Long Truy Vũ: Các hạ quá khiêm tốn, ta thấy ngươi rõ ràng là một cao thủ. Lão đại hôm đó vì thương tâm quá độ dẫn đến tẩu hỏa nhập ma, công lực suy giảm. Huynh ấy bây giờ đang ẩn cư ở Điểm Thương Sơn. Ngươi có thể đi đến đó.","Người chơi: đa tạ tiền bối.")
		SetTask(42,60)
		AddNote("Tiếp nhận nhiệm vụ: đến Điểm Thương Sơn tìm Thương Lượng Khách thăm dò tin tức đứa bé mất tích.")
		Msg2Player("Tiếp nhận nhiệm vụ: đến Điểm Thương Sơn tìm Thương Lượng Khách thăm dò tin tức đứa bé mất tích.")
	elseif (Uworld42 >= 60) then
		Talk(1,"","Long Truy Vũ: Ngươi không làm hại Lão Đại của ta chứ?")
	else
		Talk(1,"","Đừng có suốt ngày phiền ta.")
	
	end
end



function aaa()
Talk(12,"","Long Truy Vũ:...Hiện giờ lão đại đã nữa tỉnh nữa điên, bắt giữ con nít xem là con cháu mình...Người không biết lấy cải ném hắn, hắn cũng không né. Người không giống người..ư","Người chơi: Hẳn là đứa trẻ bị Thương Lạng Khách bắt đi?","Long Truy Vũ: Đúng. Để kỷ niệm sinh thần 90 của mình, hắn đã bắt một vài đứa bé làm con cháu, không có ý định làm hại chúng. Ngươi đi tìm người, không được làm hại lão đại ta.","Người chơi: Long đại hiệp nói đùa, võ công của tại hạ sao so sánh được với Thương Lạng Khách tiền bối.","Long Truy Vũ: Các hạ quá khiêm tốn, ta thấy ngươi rõ ràng là một cao thủ. Lão đại hôm đó vì thương tâm quá độ dẫn đến tẩu hỏa nhập ma, công lực suy giảm. Huynh ấy bây giờ đang ẩn cư ở Điểm Thương Sơn. Ngươi có thể đi đến đó.","Người chơi: đa tạ tiền bối.")
end

