-- 大理　职能　城门卫兵甲&城门卫兵乙
-- byÊºDan_Deng(2003-09-16)
-- Update: Dan_Deng(2004-05-27) 小儿失踪任务

Include("\\script\\global\\repute_head.lua")
Include("\\script\\global\\map_helper.lua")
npc_name = "<#> Vệ binh Thành môn"

function default_talk()
	UTask_world42 = GetTask(42)	-- 设置任务变量
	if ((UTask_world42 == 0) and (GetLevel() >= 80) and (GetReputeLevel(GetRepute()) >= 7)) then		-- 任务启动，声望等级和声望值的关系不是很明确，要问明白
		Talk(6,"U42_get","Vệ Binh Thành Môn: Nghe nói gần đây trong thành xảy ra nhiều vụ tiểu hài tử vô cớ bị mất tích?","Vệ Binh ất: Đúng vậy! Mới vừa rồi Lý đại thẩm có đến nhờ ta tìm giúp Nhị hài tử của nàng bị mất tích...","Người chơi: Nhị vị, có thể nói rõ hơn cho tại hạ được biết hay không?","Vệ Binh Giáp: Ha ha, vị đại hiệp này dáng vẻ đường đường, anh minh thần võ, xem ra là muốn quản việc bất bình này hay sao?","Người chơi: Khách khí, gặp chuyện bất bình rút đao tương trợ là bổn phận của những người hành tẩu giang hồ.","Vệ Binh ất: Ai nha, đêm nay tiền thưởng dường như không mang đủ a!")
	else
		Talk(4,"","Hôm nay ta đã thấy được 9 mỹ nhân, không nhìn thì tiếc, nhìn không mất tiền mà! ","Tiểu từ này hình như chán sống rồi!","Nhàn hạ thì có nhàn hạ, nhìn bên này bên kia, lớn lên cũng tốt!","Không sai! Dáng vẻ thật tuyệt! ")
	end;
end;

function U42_get()
	Say("Đúng vậy! Hãy còn thiếu 5 vạn lượng.",2,"Hai vị đại ca thú vị thật/yes1","Dối được người nhưng không dối được mình!/no")
end;

function yes1()
	if (GetCash()>=50000) then 
		Pay(50000)
		Talk(1,"","Các hạ ra tay hào phóng, hãy đi Dược Vương Cốc hỏi đạo nhân chân què, ông ta biết những việc bí mật này.")
		SetTask(42, 10)
		AddNote("Nhiệm vụ Tiểu Nhi mất tích: Tiếp nhận nhiệm vụ, đi Dược Vương Cốc tìm Qua Cước đạo nhân hỏi về tin tức của đứa trẻ.")
		Msg2Player("Nhiệm vụ Tiểu Nhi mất tích: Tiếp nhận nhiệm vụ, đi Dược Vương Cốc tìm Qua Cước đạo nhân hỏi về tin tức của đứa trẻ.")
	else
		Talk(1,"","Đi đi! Tiền không có làm Đại hiệp gì, về quê làm ruộng đi!")
	end
end;

function no()
	Talk(1,"","Đi đi! Tiền không có làm Đại hiệp gì, về quê làm ruộng đi!")
end;
