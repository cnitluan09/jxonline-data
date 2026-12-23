-- 江南区 罗宵山 路人_云部鹰主.lua （消灭采花贼任务）
-- By: Dan_Deng(2004-05-28)

function main(sel)
	Uworld43 = GetTask(43)
	if (Uworld43 == 50) then
		Talk(5,"U43_50","Ngươi đã có được chìa khóa rồi. Còn muốn hỏi ta gì nữa?","Giúp cho kẻ ác, sẽ bị thiên hạ nguyền rủa!","Nói xàm! Cái gì chánh? Cái gì tà?! Ta thích làm điều ác đó! Ngươi làm gì ta nào?","Vậy ta xin đắc tội!","Hừm! Ngươi chưa có tư cách để đấu với ta! Để ta cho bọn đệ tử Sơn Ưng đùa với ngươi một chút")
	elseif (Uworld43 == 70) then						-- 打完山鹰，来拿钥匙
		Talk(2,"U43_70","Hãy mau giao chìa khóa ra đây!","Hảo tiểu tử! Ngươi đợi đấy! Chủ nhân nhất định sẽ báo thù cho Lôi Vân nhị bộ ")
	elseif (Uworld43 >= 80) and (Uworld43 < 100) and (HaveItem(382) == 0) then				-- 或之后的任一步骤中钥匙丢失
		AddEventItem(382)
		Msg2Player("Tiếp tục lấy được Vân thược. ")
		Talk(1,"","Hạng tiểu tốt như ngươi thử xem có thể làm được cái gì. Chìa khóa đang ở đây, nếu như ngươi có thể tiếp được ta 3 chiêu, thì sẽ giao cho ngươi")
	elseif (Uworld43 >= 80) and (Uworld43 < 255) and (HaveItem(382) == 1) then
		Talk(1,"","Ngươi đã có được chìa khóa rồi. Còn muốn hỏi ta gì nữa?")
	elseif (Uworld43 == 60) then		-- 对话完成，打狂狼未完成
		Talk(1,"","Hừm! Ngươi chưa có tư cách để đấu với ta! Để ta cho bọn đệ tử Sơn Ưng đùa với ngươi một chút")
	elseif (Uworld43 >= 255) then
		Talk(1,"","NgươiNgươi thật sự đã giết thiếu chủ?")
	else
		Talk(1,"","Đừng có lảm nhảm nữa! Chưa thấy bộ dạng này bao giờ sao?")
	end
end;

function U43_50()
	SetTask(43,60)
	Msg2Player("Ngươi thật sự đã giết chết thiếu chủ? ")
end

function U43_70()
	SetTask(43,80)
	AddEventItem(382)
	Msg2Player("Đã lấy được Vân thược, trở về Lâm An giao cho Công Sai đại ca, bàn bàn kế hoạch tiếp theo ")
end
