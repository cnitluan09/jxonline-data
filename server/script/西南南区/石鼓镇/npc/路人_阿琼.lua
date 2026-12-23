--石鼓镇 路人 阿琼 新手任务：阿琼的戒指
-- By: Dan_Deng(2003-09-04)

Include("\\script\\global\\itemhead.lua")

function main(sel)
	UTask_world24 = GetTask(24)
	if (UTask_world24 == 0) and (GetLevel() >= 5) then		-- 任务启动
		Say("Chiếc nhẫn của ta tìm không thấy, nhất định là con linh miêu tha đi rồi. ",2,"Giúp cô ta tìm. /W24_get_yes","Giả vờ như không nghe/W24_get_no")
	elseif (UTask_world24 == 5) and (HaveItem(234) == 1) then		-- 任务完成
		p1,p2,p3,p4,p5,p6 = RndItemProp(6,15)
		if (GetSex() == 0) then
			W24_rank = "<#> Tấm bùa hộ thân này ta giữ cũng chẳng ích gì, hãy cầm lấy coi như là tạ lễ."
			AddItem(0, 4, 1, 1, random(0,4), GetLucky(), p1,p2,p3,p4,p5,p6)
			Msg2Player("Được miếng lệnh phù hộ thân Lục Công Thạch. ")
		else
			W24_rank = "<#> Sợi dây chuyền này mặc dù rất đẹp nhưng là của một kẻ đáng ghét tặng cho ta, bây giờ ta đưa lại cho ngươi."
			AddItem(0, 4, 0, 1, random(0,4), GetLucky(), p1,p2,p3,p4,p5,p6)
			Msg2Player("Được một dây chuyền Đồng. ")
		end
		Talk(1,"","<#> ái chà! Đây chẳng phải là chiếc nhẫn của ta sao? Thật cảm ơn ngươi đã tìm nó giúp ta!"..W24_rank)
		SetTask(24,10)
		DelItem(234)
		AddRepute(7)
		AddNote("Giao nhẫn cho A Kinh. Hoàn thành nhiệm vụ ")
		Msg2Player("Giao nhẫn cho A Kinh. Hoàn thành nhiệm vụ ")
		Msg2Player("Danh vọng của bạn tăng thêm 7 điểm. ")
	else				-- 非任务对话
		Talk(1,"","Thôn ta con gái đều khéo tay, thường cắt giấy kính thần bái phật, ta thích nhất là chiếc nhẫn này, làm rất tinh xảo.")
	end
end;

function W24_get_yes()
	SetTask(24,5)
	Talk(1,"","Đừng lo! Ta sẽ đi tìm lại cho muội!")
	AddNote("Nhận nhiệm vụ: Giúp A Kinh tìm chiếc nhẫn bị đánh mất. ")
	Msg2Player("Nhận nhiệm vụ: Giúp A Kinh tìm chiếc nhẫn bị đánh mất. ")
end

function W24_get_no()
end
