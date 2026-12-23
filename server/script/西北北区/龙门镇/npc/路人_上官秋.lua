--龙门镇 路人 上官秋 新手任务：介绍工作
-- By: Dan_Deng(2003-09-04)

Include("\\script\\global\\itemhead.lua")

function main(sel)
	UTask_world25 = GetTask(25)
	if (UTask_world25 == 0) then		-- 任务启动
		Talk(2,"W25_get","Để tránh cuộc loạn chiến này, tại hạ từ Trung Nguyên đến đây! Nhưng không biết bây giờ nên đi về hướng nào!","Ngươi có thể tìm một công việc, sau đó từ từ nghĩ đến chuyện này!")
	elseif (UTask_world25 == 6) then
		Talk(1,"W25_prise","Bà chủ ở Lữ quán đã đồng ý cho ngươi đến giúp việc ở đó!")
	else				-- 非任务对话
		Talk(1,"","ầy! Chiến tranh ở Trung Nguyên này thật là khốc liệt! Ta bị bắt tham gia vào cuộc chiến này đã 2 năm! Thật sự không chịu nổi nữa nên đã đào tẩu! Hy vọng là có thể sống yên ổn ở thị trấn nhỏ bé này đến suốt đời")
	end
end;

function W25_get()
	Say("Tại hạ chưa biết được gì về vùng đất này, cũng chưa biết nơi đâu sẽ chứa nhận mình!",2,"Giúp hắn nghĩ ra biện pháp! /W25_get_yes","Khích lệ tinh thần hắn! /W25_get_no")
end

function W25_get_yes()
	Talk(1,""," Để ta thử hỏi giúp ngươi, xem có việc gì thích hợp không!")
	SetTask(25,3)
	AddNote("Nhận nhiệm vụ giới thiệu công việc cho Thượng Quan Thu ")
	Msg2Player("Nhận nhiệm vụ giới thiệu công việc cho Thượng Quan Thu ")
end

function W25_get_no()
	Talk(1,"","Vậy thì ta không giúp được cho ngươi rồi! Nhưng mà ngươi cứ tin tưởng rằng trời không tuyệt đường của người đâu! Hãy trấn tĩnh lên! Rồi sẽ có cách thôi!")
end

function W25_prise()
	Talk(1,"","Tại hạ thật không biết làm sao để thể hiện lòng cảm kích của mình! Đây là vật phòng thân trên đường đào tẩu, hy vọng sẽ hữu dụng đối với huynh")
	SetTask(25,10)
	AddRepute(3)
	AddNote("Hãy đi tìm một tin vui về công việc báo cho Thượng Quan Thu, hoàn thành nhiệm vụ! ")
	Msg2Player("Hãy đi tìm một tin vui về công việc báo cho Thượng Quan Thu, hoàn thành nhiệm vụ! ")
	i = random(0,8)
	p1,p2,p3,p4,p5,p6 = RndItemProp(6,10)
	if(i <= 5) then
		AddItem(0, 0, i, 1, random(0,4), GetLucky(), p1,p2,p3,p4,p5,p6)
	else
		i = i - 6
		AddItem(0, 1, i, 1, random(0,4), GetLucky(), p1,p2,p3,p4,p5,p6)
	end
	Msg2Player("Nhận được một món binh khí ")
	Msg2Player("Danh vọng của bạn tăng thêm 3 điểm ")
end
