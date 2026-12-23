-- 扬州 路人NPC 任天涯（入门任务）
-- byÊºDan_Deng(2003-07-28)
Include("\\script\\misc\\eventsys\\eventsys.lua")
Include("\\script\\dailogsys\\dailog.lua")

function main()
	local nNpcIndex = GetLastDiagNpc()
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end
	local tbDailog = DailogClass:new(szNpcName)
	EventSys:GetType("AddNpcOption"):OnEvent(szNpcName,tbDailog , nNpcIndex)
	if getn(tbDailog.tbOptionList) > 0 then
		tbDailog:AddOptEntry("Ta đến tìm ông có việc khác", old_main)
		tbDailog:Show()
	else
		old_main()
	end
end
function old_main()
	Uworld30 = GetByte(GetTask(30),2)
	if ((Uworld30 == 10) and (HaveItem(73) == 0)) then		--入门任务中并且没有该物品
		Say("Phải khen thế nào đây?",4,"Con cháu. /prise_1","Tướng mạo /prise_2","công danh /prise_3","Rời khỏi/prise_exit")
	else					--在普通对话中给一点点任务提示。
		i = random(0,2)
		if (i == 0) then
			Talk(1,"","Tiểu sinh gia cảnh bần hàn đến nay thê tử vẫn chưa có: 'Cổ nhân vân,bất hiếu hữu tam,vô hậu vi đại'. Nếu như vầy sau này ta làm sao có thể nhìn mặt tổ tông?!")
		elseif (i == 1) then
			Talk(1,"","Chính vì ta lớn lên xấu xí như vầy nên không có cô gái nào chịu gả cho ta cả! Tại sao các cô gái trên đời lấy chồng đều chỉ thích nhìn tướng mạo?")
		else
			Talk(1,"","Thập niên hàn song vô nhân hiểu; nhất cử thành danh thiên hạ tri'? Phải chăng chỉ đến khi nào ta thành danh thì mới mong đến chuyện thê tử?")
		end
	end
end;

function prise_1()
	Talk(2,"","Vị huynh đài này, vừa nhìn thấy tướng mạo, đã biết ngay là người có phúc số, con cháu đầy nhà!","Tiểu sinh gia cảnh bần hàn đến nay thê tử vẫn chưa có: 'cổ nhân vân,bất hiếu hữu tam,vô hậu vi đại'. Nếu như vầy sau này ta làm sao có thể nhìn mặt tổ tông?!")
end;

function prise_2()
	Talk(2,""," Vị huynh đài này, vừa nhìn thấy tướng mạo, đã biết ngay là người có phúc số, con cháu đầy nhà!","Ngươi đừng có đùa giỡn nữa! Chính vì ta lớn lên xấu xí như vầy nên không có cô gái nào chịu gả cho ta cả! Tại sao các cô gái trên đời lấy chồng đều chỉ thích nhìn tướng mạo?")
end;

function prise_3()
	Talk(2,""," Vị huynh đài này, vừa nhìn thấy tướng mạo, đã biết ngay là người có phúc số, con cháu đầy nhà!","Nhân sinh khó có tri âm, ngươi thật là tri kỷ của ta! Tiểu sinh không có vật gì đáng giá, chỉ có phiến quạt này, tặng ngươi gọi là lễ tương kiến")
	AddEventItem(73)
	Msg2Player("Nhiệm Thiên Nhai tặng bạn chiếc quạt ")
	AddNote("Nhiệm Thiên Nhai tặng bạn chiếc quạt ")
end;

function prise_exit()
end;
