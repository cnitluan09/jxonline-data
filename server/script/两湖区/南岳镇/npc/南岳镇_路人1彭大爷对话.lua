-- 南岳镇　路人　彭大爷 (名驹奔火任务)
-- 2004/4/17 名驹奔火任务 by fangjieying

Include("\\script\\global\\repute_head.lua")

function main()
	Uworld76 = GetTask(76)
--	if (GetLevel() >= 60) and (Uworld76 == 0) then       -- 符合任务条件
--		Talk (8,"","玩家：老大爷，您的茶饮下一口便满嘴生津，困乏全无啊。","彭大爷：不瞒您说，小老儿几十年的功夫，都花在这上面了。","玩家：在下经年奔波，常受日毒之害，若能天天喝到您的凉茶，那真是一大快活。","彭大爷：莫非你是江湖中人？","玩家：不错，老大爷真是目光如炬。","彭大爷：哎呀！太好了。小兄弟，我见你英气逼人，又是江湖朋友。小老儿这有一件事想请你帮忙，若能成则你那日行之苦也自可解。","玩家：大爷您切莫折煞小子，有事尽管说。","彭大爷：小兄弟看我身边这匹马。")
--		SetTask(76,10)
--		Msg2Player("探查彭大爷身边的马")
	if (Uworld76 == 10) then
		Talk (1,"","ông hãy xem con ngựa bên cạnh ta này. ")
	elseif (Uworld76 == 20) then
		SetTask(76,25)
		Talk (3,"W76_get","Màu lông thuần khiết, kỳ liệt như hoả, bốn vó khỏe mạnh, chạy nhanh như bay. Đây là con ngựa tuyệt vời. ","Ngươi thật là có mắt nhìn, con Bôn Hỏa này là của một tiểu lão đệ. Sau khi ông ấy qua đời thì do ta thay thế chăm sóc. Chỉ tiếc là cách đây không lâu, Hoả Nhi mắc bệnh nên ngày càng yếu, cần phải nhanh chóng trị liệu. ","Ôi. Đáng tiếc tại hạ không phải là thầy thuốc, không đủ sức giải quyết. ")
	elseif (Uworld76 == 25) then				-- 中断后重接任务的处理
		Talk(1,"W76_get","Thế nàò? Đồng ý giúp lão không?")
	elseif (Uworld76 == 60) then
		Talk(1,"W76_prise","Quả nhiên đã chữa lành, không biết ta phải tạ ơn ngươithế nào đây!")
	elseif (Uworld76 == 30) then				-- 任务进行中
		if (HaveItem(393) == 0) then         -- 书信丢失处理
			Talk (1,"","Không ngờ tiểu huynh đệ lại bất cẩn thế, thôi được rồi để ta viết lại bức thư vậy. ")
			AddEventItem(393)			-- 通用书信
		else
			Talk (1,"","Tiểu huynh đệ, bệnh của Bôn Hoả không thể đợi lâu được nữa phải nhanh lên thôi ")
		end
	elseif (Uworld76 == 70) then			-- 任务已经完成
		Talk(1,"","Tuy Bôn Hoả không biết nói nhưng ta nhìn thấy nó rất nhớ ngươi")
	else
		Talk(1,"","Bạn rẻ! Không có việc gì thì nên học một chút nghề nghiệp, không nên cả ngày vác kiếm chém chém giết giết. ")
	end
end

function W76_get()
	Say("Không cần tiểu huynh đệ ra tay. Lão Hán có quen một người, y thuật tinh thông, chỉ bó tay với những chứng bệnh quá nghiêm trọng, lại không tìm được người đáng tin cậy. Mong ngươicó thể giúp lão một tay!",2,"Không có vấn đề gì, nhất định sẽ làm được /W76_get_yes","Hôm nay ta có việc, hay là để lần sau /no")
end

function W76_get_yes()                                        -- 任务启动
	Talk(2,"","Được! Ta có bức thư này, năm xưa người đó đã chịu ân đức của lão, ngươi hãy giao cho người đó, ông ta nhất định sẽ đến. Sau khi trị xong cho Bôn Hỏa, ta sẽ xin ông ta dạy cho ngươi thuật 'Hồi Thể Đề Tinh'","Dược Vương Cốc? Bả Đạo Nhân? Ha ha! Tiểu tử và ông ta cũng có duyên đấy! Lần này nhất định sẽ được, nếu không sẽ không còn mặt mũi để gặp ông.")
	SetTask(76,30)
	AddEventItem(393)			-- 通用书信
	Msg2Player("Nhận được một bức thư chỗ Bành Đại Gia, đi đến Dược Vương Cốc cứu sống con ngựa quý Bôn Hoả ")
	AddNote("Nhận được một bức thư chỗ Bành Đại Gia, đi đến Dược Vương Cốc cứu sống con ngựa quý Bôn Hoả ")
end

function W76_prise()
	Talk(1,"","Bành Đại Gia không cần khách khí, ta cũng nhờ đó mà học được ít nhiều bản lĩnh, cũng được lợi phần nào")
	SetTask(76,70)
	add_repute = ReturnRepute(40,70,3)			-- 声望奖励：最大40点，从70级起每级递减3%
	AddRepute(add_repute)
	Msg2Player("Nhiệm vụ hoàn thành, danh vọng của bạn được tăng lên "..add_repute.."điểm.")
	AddNote("Chữa khỏi bệnh cho con ngựa Bôn Hoả, hoàn thành nhiệm vụ ")
end

function no()
end
