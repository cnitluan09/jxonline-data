--西北北区 留仙洞四层4to留仙洞五层1
--TrapID：西北北区 37
--黄河源头迷宫 F4-F5 trap
-- byÊºDan_Deng(2003-07-31)

function main(sel)
	Talk(1,"L60_q4","Bạn nhìn thấy một cơ quan, trên có khắc mấy dòng chữ: ")
--	AddTermini(47)		--这是什么东西？
end;

function L60_q4()
	Say("Vũ trụ lúc khai sơ, đất trời cách nhau không xa, loài người có thể bước qua những bậc thang để lên Thiên đình. Ngọc Hoàng cho rằng: người phàm và thiên thần gần gũi với nhau như vậy thật là hỗn độn, bèn lệnh các thiên thần làm cho trời đất cách xa nhau. Ngươicó hiểu được ý nghĩa huyền bí của những câu thành ngữ phía dưới không?",4,"Trời hoang, đất già /L60_S4_wrong","Đất trời phân đôi /L60_S4_correct","Trời Nam, đất Bắc /L60_S4_wrong","Trời cao, đất dầy /L60_S4_wrong")
end

function L60_S4_correct()
	UTask_kl = GetTask(9)
	if (GetFaction() == "kunlun") and ((UTask_kl >= 70*256) or ((UTask_kl == 60*256+20) and (HaveItem(14) == 1))) then
--	if ((UTask_kl == 60*256+20) and (HaveItem(14) == 1)) then
		Msg2Player("Bạn hãy ấn vào đáp án thứ 2 ngay trước mặt, cơ quan sẽ khởi động đưa ngươi lên tầng thứ 5 ")
		SetFightState(1);
		NewWorld(129, 1694, 3143);
	else
		Msg2Player("Bạn ấn loạn xạ vào những ký tự, nhưng không thấy phản ứng gì ")
	end
end;

function L60_S4_wrong()
	Msg2Player("Bạn ấn loạn xạ vào những ký tự, nhưng không thấy phản ứng gì ")
end;
