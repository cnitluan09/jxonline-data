--西北北区 留仙洞五层3to留仙洞六层
--TrapID：西北北区 41
-- byÊºDan_Deng(2003-07-31)

function main(sel)
	Talk(1,"L60_q5","Bạn nhìn thấy một cơ quan, trên có khắc mấy dòng chữ: ")
--	AddTermini(47)		--这是什么东西？
end;

function L60_q5()
	Say("Hoàng Đế ở trong trung tâm Thiên đình, phò tá ông có thổ thần hậu thổ. Hoàng đế kiến tạo ra chiếc xe, vì vậy gọi là 'Hiên Viên Thị'. Ngươi có biết 'Hiên' là chỉ bộ phận nào trong chiếc xe không? ",4,"Bánh xe /L60_S5_wrong","Trục xe /L60_S5_wrong","Hai bức tượng súc vật bằng gỗ /L60_S5_correct","Khúc gỗ sau xe /L60_S5_wrong")
end

function L60_S5_correct()
	UTask_kl = GetTask(9)
	if (GetFaction() == "kunlun") and ((UTask_kl >= 70*256) or ((UTask_kl == 60*256+20) and (HaveItem(15) == 1))) then
--	if ((UTask_kl == 60*256+20) and (HaveItem(15) == 1)) then
		Msg2Player("Bạn hãy ấn vào đáp án thứ ba, cơ quan sẽ khởi động đưa ngươi đến một mật thất ")
		SetFightState(1);
		NewWorld(130, 1547, 3143);
	else
		Msg2Player("Bạn ấn loạn xạ vào những ký tự, nhưng không thấy phản ứng gì ")
	end
end;

function L60_S5_wrong()
	Msg2Player("Bạn ấn loạn xạ vào những ký tự, nhưng không thấy phản ứng gì ")
end;
