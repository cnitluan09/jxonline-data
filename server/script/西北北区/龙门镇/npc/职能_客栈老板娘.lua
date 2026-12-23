--龙门镇 路人 客栈老板娘 新手任务：介绍工作
-- By: Dan_Deng(2003-09-04)

Include("\\script\\global\\itemhead.lua")

function main(sel)
	UTask_world25 = GetTask(25)
	UTask_world27 = GetTask(27)
	if (UTask_world25 == 3) then		-- 任务“介绍工作”进行中
		Talk(5,"W25_step","Bà chủ! Có cần thêm người giúp việc không?","Giúp việc? Hiện còn đang thiếu một chân tiểu nhị để dọn bàn","Có người muốn dự tuyển, vậy nhận không?","Còn xem khả năng!","Từ trung Nguyên đến đây, tìm một bữa cơm thật không dễ dàng")
	elseif (UTask_world27 == 0) and (GetLevel() >= 5) then
		Say("Đi! Tìm cho ta 3 miếng thịt heo rừng, về đây cho ta đãi khách!",2,"Biết rồi/W27_get_yes","Phiền chết được! Đi tìm người khác đi! /W27_get_no")
	elseif (UTask_world27 == 5) then
		i = GetItemCount(228)
		if (i >= 3) then
			for j = 1,i do DelItem(228) end
			Talk(1,"","Ô! Động tác cực kỳ nhanh! Này! Cái mũ này ta không cần dùng đến nữa! Tặng cho ngươi đó!")
			SetTask(27,10)
			AddRepute(9)
			AddNote("Hãy mau đem thịt heo rừng về giao cho bà chủ, hoàn thành nhiệm vụ! ")
			Msg2Player("Hãy mau đem thịt heo rừng về giao cho bà chủ, hoàn thành nhiệm vụ! ")
			p1,p2,p3,p4,p5,p6 = RndItemProp(6,15)
			if(GetSex() == 0) then
				AddItem(0, 7, 6, 2, random(0,4), GetLucky(), p1,p2,p3,p4,p5,p6)
				Msg2Player("Nhận được một tấm khăn vải ")
			else
				AddItem(0, 7, 10, 2, random(0,4), GetLucky(), p1,p2,p3,p4,p5,p6)
				Msg2Player("Sẽ được một miếng sắt hình tròn ")
			end
			Msg2Player("Danh vọng của bạn tăng thêm 9 điểm ")
		else
			Talk(1,"","Làm gì mà cứ đứng thần người ra vậy? Xem bộ dạng của ngươi kìa! Còn chưa chịu đi?!")
		end
	elseif (UTask_world25 == 6) then
		Talk(1,"","à! Ngươi nói cái người tên là Thượng Quan Thu gì đóGọi hắn đến đây! Số trợ thủ của ta vẫn còn thiếu!")
	else				-- 非任务对话
		Talk(1,"","Oa Oa! Khách quan không trọ ở Lữ quán này ư? 100 dặm xung quanh 'Long môn trấn' này không ai hơn được Lữ quán của ta! Không tin thì ngươi sẽ hối hận đó!")
	end
end;

function W25_step()
	Talk(1,"","Được rồi! Vậy hãy mau gọi y đến đây giúp ta!")
	SetTask(25,6)
	AddNote("Bà chủ đã đồng ý mời Thượng Quan Thu đến đây giúp vệc! Hãy mau mang tin vui này đến cho hắn! ")
	Msg2Player("Bà chủ đã đồng ý mời Thượng Quan Thu đến đây giúp vệc! Hãy mau mang tin vui này đến cho hắn! ")
end

function W27_get_yes()
	SetTask(27,5)
	AddNote("Nhận nhiệm vụ! Vào rừng lấy 3 miếng thịt heo rừng về giao cho bà chủ! ")
	Msg2Player("Nhận nhiệm vụ! Vào rừng lấy 3 miếng thịt heo rừng về giao cho bà chủ! ")
end

function W27_get_no()
end
