-- 江南区 罗宵山 路人_雷部狼主.lua （消灭采花贼任务）
-- By: Dan_Deng(2004-05-28)

function main(sel)
	Uworld43 = GetTask(43)
	if (Uworld43 == 10) then
		Talk(6,"U43_10","Lang Chủ! Chắc người có biết chuyện môt thanh niên trên núi, trên tay thường cầm phiến quạt, thích ngâm thơ nhưng lại làm tặc ","Đồ ngốc! Làm gì có!","Ta kính ngươi vốn có tiếng trong võ lâm. Nói chuyện đừng thô lỗ ","Đừng có hù dọa ta! Khi ta lăn lóc trong giang hồ thì ngươi còn chưa sinh ra","Ta biết rằng tên đó gần đây thường hay giao du với Thái Hoa tặc, gian dâm phụ nữ! Ngươi tốt nhất nên nói ra chỗ trú ẩn của hắn, nếu không cũng sẽ bị liên lụy","Cứ cho là ngươi đã biết hết sự tình đi! Rồi sao hả? Đánh thắng được ta rồi mới nói!Ha! Ha! Ha! Ha! Ha!")
	elseif (Uworld43 == 30) then						-- 打完狂狼，来拿钥匙
		Talk(4,"U43_30","Xin thứ lỗi! Tại hạ còn chưa xuống Diêm La nhưng mà đám thuộc hạ của ngài thì đều xuống sông Nại Hà hết rồi","Hừm! Tiểu tử muốn làm anh hùng? Anh hùng không phải ai muốn là được đâu!","Đừng nói nhảm nữa! Nếu không thì ngươi cũng sẽ cùng đi hợp mặt với đám đệ tử kia","Tiểu tử! Xem như ngưoi có bản lĩnh! Nếu như ta giao chìa khóa này cho ngươi thì ngươi có tha mạng cho ta không?")
	elseif (Uworld43 >= 40) and (Uworld43 < 100) and (HaveItem(381) == 0) then				-- 或之后的任一步骤中钥匙丢失
		AddEventItem(381)
		Msg2Player("Tiếp tục nhận được Lôi thược ")
		Talk(1,"","Hạng tiểu tốt như ngươi thử xem có thể làm được cái gì. Chìa khóa đang ở đây, nếu như ngươi có thể tiếp được ta 3 chiêu, thì sẽ giao cho ngươi")
	elseif (Uworld43 >= 40) and (Uworld43 < 255) and (HaveItem(381) == 1) then
		Talk(1,"","Ngươi đã có được chìa khóa rồi. Còn muốn hỏi ta gì nữa?")
	elseif (Uworld43 == 20) then		-- 对话完成，打狂狼未完成
		Talk(1,"","Ngu ngốc! Nếu ngươi thắng được đám thủ hạ của ta thì mới có tư cách đấu với ta")
	elseif (Uworld43 >= 255) then
		Talk(1,"","NgươiNgươi thật sự đã giết thiếu chủ?")
	else
		Talk(1,"","Đừng có lảm nhảm nữa! Chưa thấy bộ dạng này bao giờ sao?")
	end
end;

function U43_10()
	SetTask(43,20)
	Msg2Player("Ngươi đã có được chìa khóa rồi. Còn muốn hỏi ta gì nữa? ")
end

function U43_30()
	SetTask(43,40)
	AddEventItem(381)
	Msg2Player("Đã lấy được Lôi thược, trở về Lâm An giao cho Công Sai đại ca, bàn bàn kế hoạch tiếp theo ")
end
