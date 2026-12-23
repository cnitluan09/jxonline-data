--石鼓镇 路人 阿玛&阿全 新手任务：还钱
-- By: Dan_Deng(2003-09-03)

Include("\\script\\global\\itemhead.lua")

function main(sel)
	UTask_world23 = GetTask(23)
	if (UTask_world23 == 0) and (GetLevel() >= 3) then		-- 任务启动
		Talk(3,"W23_get","A Toàn, con đừng đi, sức khỏe như vậy mà đi đâu?","A Mã đừng cản con, nếu con không đi hái nấm lấy tiền ở đâu ra? Thẩm Gia sẽ không tha cho chúng ta!","Xảy ra chuyện gì vậy?")
	elseif (UTask_world23 == 6) then
		Talk(2,"W23_prise","Ta đã giúp các người trả nợ rồi!","Thật cảm ơn đại hiệp!")
	else				-- 非任务对话
		if (random(0,1) == 0) then
			Talk(1,"","Nhìn thấy A Quyên nhà bên cạnh vừa xinh vừa hiểu chuyện, ta cũng muốn có một đứa con, nhưng chúng ta hiện giờ rất cực, thiếu nợ người ta, làm gì có tiền nuôi con nổi.")
		else
			Talk(1,"","Ôi! Hồi trước sức khỏe ta tốt lắm, bởi vì có lần hái củ ấu té xuống nước, từ đó ngã bệnh không thể nào chữa trị ")
		end
	end
end;

function W23_get()
	Say("Ai dà! Chúng ta thiếu tiền Thẩm Gia trong thôn, nhưng vì A Toàn lâm bệnh rất lâu, không có tiền trả nợ. Thẩm gia bảo mang nhà chúng ta bán hoặc cầm để lấy tiền trả ông.",2,"Đừng vội, để ta quyết định giùm ông. /W23_get_yes","Vốn đã thiếu nợ thì mọi người phải cố gắng hơn. /W23_get_no")
end;

function W23_get_yes()
	SetTask(23,3)
	Talk(1,"","Yên tâm! Giao cho ta đi! Các người ở đây chờ tin của ta.")
	AddNote("Nhận nhiệm vụ giúp A Mã và A Toàn giải quyết gánh nặng, ép Thẩm gia bỏ nợ. ")
	Msg2Player("Nhận nhiệm vụ giúp A Mã và A Toàn giải quyết gánh nặng, ép Thẩm gia bỏ nợ. ")
end

function W23_get_no()
end

function W23_prise()
	Talk(1,"","Đây là quần áo do chính tay ta may, xin hãy nhận lấy!")
	SetTask(23,10)
	AddNote("Nói với A Mã và A Toàn là đã trả hết nợ, nhiệm vụ hoàn thành. ")
	Msg2Player("Nói với A Mã và A Toàn là đã trả hết nợ, nhiệm vụ hoàn thành. ")
	p1,p2,p3,p4,p5,p6 = RndItemProp(6,10)
	if(GetSex() == 0) then
		AddItem(0, 2, 2, 1, random(0,4), GetLucky(), p1,p2,p3,p4,p5,p6)
		Msg2Player("Nhận Cổn y ")
	else
		AddItem(0, 2, 10, 1, random(0,4), GetLucky(), p1,p2,p3,p4,p5,p6)
		Msg2Player("Nhận Cẩm Sam ")
	end
	AddRepute(7)
	Msg2Player("Danh vọng của bạn tăng thêm 7 điểm. ")
end;
