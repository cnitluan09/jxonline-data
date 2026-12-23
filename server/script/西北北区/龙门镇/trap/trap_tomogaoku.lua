--西北北区 龙门镇to莫高窟
--TrapIDÊº

function main(sel)
	if (GetLevel() >= 5) then
		SetFightState(1);
		NewWorld(340,1853,3446);
		AddTermini(225);
	else
		Talk(1,"","Phía trước nguy hiểm! Xin hãy quay về rèn luyện thêm!")
	end
end;