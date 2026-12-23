--西北北区 龙门镇to风陵渡
--TrapIDÊº

function main(sel)
	if (GetLevel() >= 5) then
		SetFightState(1);
		NewWorld(336, 1119, 3192);
		AddTermini(224);
	else
		Talk(1,"","Phía trước nguy hiểm! Xin hãy quay về rèn luyện thêm!")
	end
end;