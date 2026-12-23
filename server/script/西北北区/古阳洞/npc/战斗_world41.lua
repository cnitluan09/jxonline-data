-- 龙门镇-古阳洞-“妖刀”赵方(世界任务“救小娟”)
-- byÊºDan_Deng(2004-03-03)

function OnDeath()
	Uworld41 = GetByte(GetTask(41),1)
	if (Uworld41 >= 10) and (Uworld41 < 100) and (HaveItem(352) == 0) and (random(0,99) < 50) then		-- 任务中并且没有钥匙，50%机率
		if (Uworld41 == 10) then		-- 第一次打时加剧情对话,及变量赋值
			if (GetSex() == 0) then		-- 对话男女不同
				Talk(1,"","Anh hùng xin tha mạng! Hôm qua bắt Tiểu Quyên giam trong Hắc lao nhưng cô ta không bị tổn hại gì! Đây là chìa khóa. Xin anh hùng tha cho mạng sống!")
			else
				Talk(1,"","Nữ hiệp xin tha mạng! Hôm qua bắt Tiểu Quyên giam trong Hắc lao nhưng cô ta không bị tổn hại gì! Đây là chìa khóa. Xin nữ hiệp tha cho mạng sống!")
			end
			Uworld41 = SetByte(GetTask(41),1,30)
			SetTask(41,Uworld41)
			AddNote("Đánh bại được đầu lĩnh Yêu đao Triệu phương. Lấy được chìa khóa để mở Hắc lao cứu Tiểu Quyên ")
		end
		AddEventItem(352)			-- 机关钥匙
		Msg2Player("Lấy được chìa khóa Cơ quan ")
	end
end;
