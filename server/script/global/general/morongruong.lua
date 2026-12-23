
Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\misc\\eventsys\\type\\npc.lua")

function MoRongRuong()
	local tbSay = {"Bạn muốn mở rộng rương, trước hết phải có tiền. Ngươi có mang theo tiền không?"};
	if (CheckStoreBoxState(1) == 0) then
		tinsert(tbSay, "Mở rộng rương 1 [20 xu]/#MoRongRuongConfirm(1)")
	elseif (CheckStoreBoxState(1) == 1) and (CheckStoreBoxState(2) == 0) then
		tinsert(tbSay, "Mở rộng rương 2 [40 xu]/#MoRongRuongConfirm(2)")
	elseif (CheckStoreBoxState(2) == 1) and (CheckStoreBoxState(3) == 0) and (CheckStoreBoxState(1) == 1) then
		tinsert(tbSay, "Mở rộng rương 3 [60]/#MoRongRuongConfirm(3)")
	else
		Talk(1, "", "Bạn đã mở rộng hết rương rồi, không thể mở rộng rương thêm được nửa.")
		return
	end
		tinsert(tbSay, "Kết thúc đối thoại./no")
	CreateTaskSay(tbSay)
end

function MoRongRuongConfirm(nRoom)
	if (nRoom == 1) then
		if (CalcEquiproomItemCount(4,417,1,-1) < 20) then
			Talk(1, "", "Quý khách không mang đủ <color=red>20 Tiền Đồng<color>, không thể tiến hành mở rộng rương.")
		return end
		ConsumeEquiproomItem(20, 4,417,1,-1);
		OpenStoreBox(1);
		Msg2Player("Bạn đã mở rộng rương 1 thành công!")
	elseif (nRoom == 2) then
		if (CalcEquiproomItemCount(4,417,1,-1) < 40) then
			Talk(1, "", "Quý khách không mang đủ <color=red>40 Tiền Đồng<color>, không thể tiến hành mở rộng rương.")
		return end
		ConsumeEquiproomItem(40, 4,417,1,-1);
		OpenStoreBox(2);
		Msg2Player("Bạn đã mở rộng rương 2 thành công!")
	elseif (nRoom == 3) then
		if (CalcEquiproomItemCount(4,417,1,-1) < 60) then
			Talk(1, "", "Quý khách không mang đủ <color=red>60 Tiền Đồng<color>, không thể tiến hành mở rộng rương.")
		return end
		ConsumeEquiproomItem(60, 4,417,1,-1);
		OpenStoreBox(3);
		Msg2Player("Bạn đã mở rộng rương 3 thành công!")
	end
end

--pEventType:Reg("Lễ Quan", "Mở rộng rương", MoRongRuong);