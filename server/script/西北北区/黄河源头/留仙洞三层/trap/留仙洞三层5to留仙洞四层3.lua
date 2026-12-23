--西北北区 留仙洞三层5to留仙洞四层3
--TrapID：西北北区 35
--黄河源头迷宫 F3-F4 trap
-- byÊºDan_Deng(2003-07-31)

function main(sel)
	Talk(1,"L60_q3","Bạn nhìn thấy một cơ quan, trên có khắc mấy dòng chữ: ")
--	AddTermini(47)		--这是什么东西？
end;

function L60_q3()
	Say("Cha của Thiếu Ngô là Thái Bạch Kim Tinh,ông sống trong một thôn làng nghèo khó,vì vậy được gọi  là Cùng Tang thị...Thiếu Ngô đã từng thiết lập vương quốc chim ở Đông phương,bách quan văn võ trong nước đều là chim. Trong đó,chim yến là một trong bốn lý quan,ngươicó biết chưởng quan của nó là lý quan nào không? ",4,"Xuân /L60_S3_correct","Hạ /L60_S3_wrong","Thu/L60_S3_wrong","Đông /L60_S3_wrong")
end

function L60_S3_correct()
	UTask_kl = GetTask(9)
	if (GetFaction() == "kunlun") and ((UTask_kl >= 70*256) or ((UTask_kl == 60*256+20) and (HaveItem(13) == 1))) then
--	if ((UTask_kl == 60*256+20) and (HaveItem(13) == 1)) then
		Msg2Player("Bạn nhấn vào đáp án thứ nhất, Cơ quan sẽ đưa bạn đến tầng thứ tư. ")
		SetFightState(1);
		NewWorld(128, 1607, 2969);
	else
		Msg2Player("Bạn ấn loạn xạ vào những ký tự, nhưng không thấy phản ứng gì ")
	end
end;

function L60_S3_wrong()
	Msg2Player("Bạn ấn loạn xạ vào những ký tự, nhưng không thấy phản ứng gì ")
end;
