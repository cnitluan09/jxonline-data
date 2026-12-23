--中原南区 襄阳府 衙门卫兵1对话

FESTIVAL06_NPCNAME = "<color=yellow>Vệ binh Nha môn:<color>";
Include([[\script\global\路人_衙门卫兵.lua]]);

function main(sel)
    gsoldier_entance();
end;

function main_former()
	UTask_wd = GetTask(5);
	UTask_wd60sub = GetByte(GetTask(17),3)
	if (UTask_wd == 60*256+20) and (UTask_wd60sub == 2) then
		Say("Thủ thành đại nhân đã tháo chạy trong mật đạo phía sau nha môn. Giặc Kim còn chưa tới đã sợ hãi như vậy!", 0)
		AddNote("Đến nha môn, nói chuyện với người vệ bịnh và biết tể tướng đã thoát qua đường bí mật phía sau nha môn. ")
		Msg2Player("Thì ra tể tướng Tương Dương đã sớm thoát nhờ đường bí mật phía sau nha môn. ")
	else
		Talk(1,"","Này! Tiểu tử! Ngươi thậm thụt như thế, muốn làm gì? Lẽ nào ngươi là gian tế của giặc Kim?")
	end
end;
