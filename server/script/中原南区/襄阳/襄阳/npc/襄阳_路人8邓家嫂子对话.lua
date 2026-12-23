--description: 中原南区 襄阳府 路人8邓家嫂子对话 武当派50级任务
--author: yuanlan	
--date: 2003/5/16
-- Update: Dan_Deng(2003-08-17)

function main(sel)
	UTask_wd = GetTask(5);
	if (UTask_wd == 50*256+50) then 
		Talk(3, "select", "Nhà ta không còn gì để ăn, nhìn con nhỏ luôn miêng kêu đói, làm mẹ như ta thật rất đau lòng!", "Đại tẩu, ta đây có 1 vạn lượng. Tẩu mau nhận đi! Chỉ cần có đệ tử Võ Đang ta ở đây, các người sẽ không phải chịu đói lạnh nữa!", "ái da,ta quả là gặp được bồ tát sống rồi! Ta đang tỉnh hay mơ? Bây giờ còn có người tốt vậy sao?")
	elseif (UTask_wd > 50*256+50) then
		Talk(1,"","Các đại hiệp trên Võ Đang sơn thật là bồ tát sống cứu mạng bọn người cùng khổ ta! Nếu họ không thường giúp đỡ, mẹ con ta chắc đã chết đói mất rồi!")
	else
		Talk(1,"","Nhà ta không còn gì để ăn, nhìn con nhỏ luôn miêng kêu đói, làm mẹ như ta thật rất đau lòng!")
	end
end;

function select()
	if (GetCash() >= 10000) then
		Pay(10000)
		Msg2Player("Đem toàn bộ một vạn lạng bạc cướp được trao cho con dâu Đặng gia ")
		SetTask(5, 50*256+80)
		AddNote("Đem toàn bộ một vạn lạng bạc cướp được trao cho con dâu Đặng gia ")
	else
		Talk(1,"","Thật tệ! 1 vạn lượng đó ta đã dùng mất rồi, thế này thì làm sao mới phải đây?Ta phải đi kiếm chút ngân lượng!")
		AddNote("Ngân lượng không đủ, đi kiếm tiền trước. ")
	end
end;
