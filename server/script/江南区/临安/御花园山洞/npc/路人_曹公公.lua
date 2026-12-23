-- 临安皇宫秘道 路人NPC 曹公公（丐帮50级任务）
-- byÊºDan_Deng(2003-07-28)

function main()
	UTask_gb = GetTask(8)
	if (UTask_gb == 50*256+20) and (HaveItem(199) == 1) then		-- 50级任务，第一次进宫
		Talk(3,"L50_after1","Vị công công này! Ta muốn vào gặp Hoàng thượng. Có một vật quan trọng muốn giao cho Hoàng thượng. "," Hoàng thượng hiện đang nghỉ ngơi. Cứ giao vật đó cho ta. Ta sẽ chuyển đến cho Hoàng thượng","àchuyện này ","Sao hả? Không tin tưởng ta à? Cũng không chịu hỏi trước xem Tào công công ta là người như thế nào. Hoàng thượng từ nhỏ đến lớn đều do ta săn sóc. Lẽ nào ta lại đi gạt ngươi sao? ","Vậy cũng được!")
	elseif (UTask_gb == 50*256+50) then		--50级任务，第二次进宫打败了卫士之后
		Talk(7,"L50_after2","Xin hãy tha mạng!","Nói! Bức địa đồ Trung Nguyên hiện đang ở đâu?","ở chỗ ta! ở chỗ ta!","Ta vốn muốn đến để giết ngươi đây!","Xin hãy tha mạng!","Nhưng mà ta lại không muốn khiến cho Hoàng thượng kinh sợnên mới tha cho cái mạng của ngươi. Ngươi hãy tự giữ lấy cái mạng của mình. Nếu như còn câu kết với bọn người Kimmãi quốc cầu vinh thì thiên hạ cũng sẽ không tha cho ngươi. ","Dạ! Dạ!")
	elseif (UTask_gb == 50*256+40) then			-- 50级任务，第二次进未打卫士
		Talk(1,"","Không được qua đây! Vệ sĩ! Mau đến cứu mang!")
	else
		Talk(1,"","Có thích khách! Vệ sĩ!")
		SetFightState(0)
		NewWorld(176, 1627, 3206)
	end
end;

function L50_after1()
	AddNote("Giao bức địa đồ cho Tào công công. ")
	Msg2Player("Giao bức địa đồ cho Tào công công. ")
	DelItem(199)
	SetTask(8,50*256+30)
	SetFightState(0)
	NewWorld(176, 1627, 3206)
end

function L50_after2()
	AddEventItem(199)
	AddNote("Đoạt lại bức địa đồ Trung Nguyên. ")
	Msg2Player("Đoạt lại bức địa đồ Trung Nguyên. ")
	SetFightState(0)
	NewWorld(176, 1627, 3206)
end
