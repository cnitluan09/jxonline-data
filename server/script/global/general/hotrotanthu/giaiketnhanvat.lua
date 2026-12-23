
function GiaiKetNhanVat()
	local nW, nX, nY = GetWorldPos();
	if (nW == 246) then
	Msg2Player("Map này không thể sử dụng tính năng này!")
	return 1
	end
	if (nW == 53) then
		SetPos(1626,3179);
	else
		NewWorld(53, 1626, 3179);
	end
	SetFightState(0);
	Msg2Player("Giải kẹt nhân vật thành công!")
end
