--西北北区 留仙洞一层4to留仙洞二层1
--TrapID：西北北区 21
-- byÊºDan_Deng(2003-07-31)

function main(sel)
	Talk(1,"L60_q1","Bạn nhìn thấy một cơ quan, trên có khắc mấy dòng chữ: ")
--	AddTermini(47)		--这是什么东西？
end;

function L60_q1()
	Say("Trong truyền thuyết Phục Hy là con trai thần Sấm,ông ta đã lấy được cái chuông lửa từ trong lửa sấm tự nhiên mà đem cho nhân gian, sau thời Phục Hy, lại có cái khoan...cách thức lấy lửa này do ai phát minh ra vậy? ",4,"Mạc Mẫu /L60_S1_wrong","Tụy Nhân /L60_S1_correct","Nữ Oa /L60_S1_wrong","Vương Mẫu /L60_S1_wrong")
end

function L60_S1_correct()
	UTask_kl = GetTask(9)
	if (GetFaction() == "kunlun") and ((UTask_kl >= 70*256) or ((UTask_kl == 60*256+20) and (HaveItem(11) == 1))) then
		Msg2Player("Bạn nhìn thấy một Cơ quan, bên trên có khắc mấy dòng chữ: ")
		SetFightState(1);
		NewWorld(126,1483,3039)
	else
		Msg2Player("Bạn ấn loạn xạ vào những ký tự, nhưng không thấy phản ứng gì ")
	end
end;

function L60_S1_wrong()
	Msg2Player("Bạn ấn loạn xạ vào những ký tự, nhưng không thấy phản ứng gì ")
end;

