--西北北区 留仙洞二层4to留仙洞三层1
--TrapID：西北北区 27
--黄河源头迷宫 F2-F3 trap
-- byÊºDan_Deng(2003-07-31)

function main(sel)
	Talk(1,"L60_q2","Bạn nhìn thấy một cơ quan, trên có khắc mấy dòng chữ: ")
--	AddTermini(47)		--这是什么东西？
end;

function L60_q2()
	Say("Viêm Đế vốn là thần Thái Dương, cũng là vị thần nông nghiệp, ông ấy bảo mặt trời phát ra ánh sáng, giúp cho ngũ cốc sinh trưởng. Từ đó con người trên mặt đất không phải lo miếng cơm manh áo, vì vậy mọi người tôn xưng ông là Thần Nông thị. Thần Nông thị còn là vị thần về y dược, ông đã vì người ta nếm qua hàng trăm loại cỏ, cuối cùng trúng độc mà chết. Thần Lửa có một cô con gái, trong lúc đi chơi ở Đông hải chẳng may bị chết đuối, từ đó biến thành một con chim nhỏ, miệng ngậm hòn đá cành cây thả vào Đông Hải, muốn lấp đầy biển lớn. Bạn có biết con chim nhỏ đó tên gì không?",4,"Khoa Phụ /L60_S2_wrong","Ngu Công /L60_S2_wrong","Hậu Nghệ /L60_S2_wrong","Tinh Vệ /L60_S2_correct")
end

function L60_S2_correct()
	UTask_kl = GetTask(9)
	if (GetFaction() == "kunlun") and ((UTask_kl >= 70*256) or ((UTask_kl == 60*256+20) and (HaveItem(12) == 1))) then
--	if ((UTask_kl == 60*256+20) and (HaveItem(12) == 1)) then
		Msg2Player("Bạn nhấn vào đáp án thứ tư, Cơ quan sẽ đưa bạn đến tầng thứ ba. ")
		SetFightState(1);
		NewWorld(127, 1678, 2991);

	else
		Msg2Player("Bạn ấn loạn xạ vào những ký tự, nhưng không thấy phản ứng gì ")
	end
end;

function L60_S2_wrong()
	Msg2Player("Bạn ấn loạn xạ vào những ký tự, nhưng không thấy phản ứng gì ")
end;
