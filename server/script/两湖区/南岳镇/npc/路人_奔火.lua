-- 南岳镇 路人 奔火
-- 2004/4/17 名驹奔火任务 by fangjieying

function main()
	Uworld76 = GetTask(76)
	if (Uworld76 == 10) then
		Talk(1,"","Một con tuấn mã đứng nơi gốc cây, hình như đang dỏng tai lên nghe lời bạn nói")
		SetTask(76,20)
		Msg2Player("Xem ra con ngựa này đã bị bệnh, việc Bành đại gia nhờ phải chăng là có liên quan đến chuyện này ")
	elseif (Uworld76 == 50) and (HaveItem(375) == 1) then		-- 治好了
		DelItem(375)
		SetTask(76,60)
		DelMagic(396)
		if (HaveMagic(397) == -1) then		-- 必须没有技能的才给技能
			AddMagic(397)
		end
		Msg2Player("Bạn lĩnh ngộ được tâm pháp Vũ Lộ trùng Sinh ")
		Talk(1,"","Bạn đưa Huyết Dùng hòa cho ngựa nuốt, đồng thời vận khởi 'Xuân Phong Vũ Lộ' Kỳ thuật Tâm pháp, mắt của Bôn Hỏa dần dần sáng lên. Cho đến lúc này bạn mới thật sự lĩnh ngộ được'Vũ Lộ phục sinh' Tâm pháp")
	elseif (Uworld76 >10) and (Uworld76 < 50) then
		Talk(1,"","Bôn Hỏa hí vang lên một tiếng như sấm động ngang tai")
	elseif (Uworld76 > 50) then
		Talk(1,"","Bạn đã chữa lnàh bệnh cho Bôn Hỏa")
	else
		Talk(1,"","Đây là con ngựa có lông đỏ như máu, tên gọi 'BônHỏa'")
	end
end
