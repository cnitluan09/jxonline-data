-- special_horse.lua Ⅳ特殊㈨(80级㈨)的NPC脚本
-- By Dan_Deng(2003-11-10)

function main()
	UWorld97 = GetTask(97)
	if (UWorld97 == 10) then		-- 已经Ⅱ过
		Talk(1,"","Thẩm Câu : Ngươi nhất định phải thật tốt đối đãi con ngựa, mỗi ngày cấp cho nó tắm, đậu bính bên trong muốn sảm thượng tinh mặt......")
	elseif (UWorld97 == 1) and (IsTongMaster() == 1) then			-- 可以Ⅱ㈨
		Talk(4,"sele_color","Thẩm Câu : Vị này anh hùng xin dừng bước.","Người chơi : Huynh đài có chuyện gì ? ","Thẩm Câu : Tại hạ Thẩm Câu, hiện dưới có một thất ngàn dặm lương câu ra để cho, nhìn vị này anh hùng khí vũ bất phàm, nhất định là khai tông lập phái đích đại tông sư, tại hạ đích BMW khi không có nhục không có anh hùng danh tiến. ","Người chơi : ta xem một chút ngươi......") 
else 
Talk(1,"","Thẩm Câu : Thiên lý mã thường có, mà bá nhạc không thường có. Đồ hô ! không biết sao !")
	end
end

function sele_color()
	Say("Thẩm Câu : Anh hùng mời xem :",6,"Đây không phải là Ô Vân Đạp Tuyết sao/buy_black","Đây không phải là Xích Thố sao !/buy_red","Đây không phải là Tuyệt ?nh sao !/buy_cyan","Đây không phải là Đích Lô sao!/buy_yellow","Đây không phải là Chiếu Dạ Ngọc Sư Tử sao !/buy_white","Đây là cái gì mã, thứ cho thính hạ mắt vụng về không biết . /buy_none")
end

function buy_black()
	the_buy(1)
end

function buy_red()
	the_buy(2)
end

function buy_cyan()
	the_buy(3)
end

function buy_yellow()
	the_buy(4)
end

function buy_white()
	the_buy(5)
end

function buy_none()
	Talk(1,"","Thẩm Câu : Đứng đầu một bang , tông sư nhân vật như thế nào không biết như thế long câu ? xin lỗi, xem ra tại hạ là nhận lầm người .")
end

function the_buy(i)
	SetTaskTemp(49,i)
	Say("Thẩm Câu : Không tệ, anh hùng quả nhiên nhận biết ! Tại hạ vốn cũng không bỏ được vì vậy bán nó, nhưng là hiện hạ cần 300 vạn lượng bạc , nhìn anh hùng là thật bá nhạc , nhịn đau cắt yêu , ngắm anh hùng ngàn vạn hảo sinh đối xử tử tế với nó . ",2,"Không thành vấn đề, ta nhất định sẽ không bạc đãi nó /buy_yes","Cái này nhất thời hồi lâu đang lúc lại lên kia đi trù số tiền kia đây ? /buy_no")
end

function buy_yes()
	if (GetCash() >= 3000000) then
		i = GetTaskTemp(49)
		Pay(3000000)
		AddItem(0,10,5,i,0,0,0)
		SetTask(97,100+i)			-- 变量赋值，并且记住Ⅱ的是什么颜色㈨
		Talk(1,"","Thẩm Câu : Con ngựa nha con ngựa, sau này ngươi theo vị này anh hùng, nhất định phải ngoan ngoãn nha.") 
else 
Talk(1,"","Người chơi : Ta trên người bây giờ ngân lượng mang phải không đủ, ngươi thả đợi chút. ")
	end
end

function buy_no()
	Talk(1,"","Thẩm Câu : Thật đúng là muốn một văn tiền làm khó anh hùng hán sao ?")
end
