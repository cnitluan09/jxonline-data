-- 黄河源头 路人NPC 老者（昆仑派出师任务）
-- byÊºDan_Deng(2003-07-31)

function main()
	UTask_kl = GetTask(9);
	if (UTask_kl == 60*256+10) then		--出师任务中
		Talk(1,"","Chàng Thanh niên! Ngươicũng đang muốn đi tìm Ngũ sắc thạch phải không? Nghe nói mê cung đi vào đã bị 5 vị Thiên đế thời thiên cổ dùng khóa trời khóa lại rồi! Muốn lấy được Ngũ Sắc thạch, ngươi phải có được 5 chiếc 'Thiên Tỏa'")
		SetTask(9,60*256+20)
		AddNote("Phải làm theo sự chỉ dẫn, đi vào sơn động để tìm 5 chiếc chìa khóa, mới lấy được Ngũ Sắc Thạch ")
		Msg2Player("Phải làm theo sự chỉ dẫn, đi vào sơn động để tìm 5 chiếc chìa khóa, mới lấy được Ngũ Sắc Thạch ")
	else
		Talk(1,"","Ngũ Sắc thạch bị tản lạc trong nhân gian, đã gây nên biết bao nhiêu trận máu đổ. Rốt cuộc là nó mang nên 'họa'hay là 'phúc'?")
	end
end;
