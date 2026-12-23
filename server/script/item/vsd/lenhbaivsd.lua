Include("\\script\\maps\\checkmap.lua");
function main(nItemIndex)
	local pMapID, pMx, pMy = GetWorldPos();
	if GetFightState()>=1 or (IsCityMap(pMapID)~=1 and IsFreshmanMap(pMapID)~=1 and pMapID ~= 175)  then
		Msg2Player("<color=yellow>Lệnh bài Vi Sơn Đảo chỉ có thể sử dụng tại khu vực phi chiến đấu của thành thị, tân thủ thôn và tây sơn thôn<color>");
		return 1;
	end;
	--DinhHQ
	--20110407: không cho sử dụng lệnh bài VSD trong vượt ải 30
	if pMapID == 957 then
		Msg2Player("<color=yellow>Cuộn truyền tống Mạc Bắc chỉ có thể sử dụng tại khu vực phi chiến đấu của thành thị, tân thủ thôn và tây sơn thôn<color>");
		return 1;
	end
	NewWorld(342, 1417, 2801)
	SetFightState(0);
	return 0
end


