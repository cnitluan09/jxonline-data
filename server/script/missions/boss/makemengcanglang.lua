--孟苍浪(583)，生于每天22：31，在204,1626,3379
function main()
	mapindex = SubWorldID2Idx(204)
	if (mapindex < 0 ) then
		return
	end;
	bossid = 583
	bosslvl = 95
	posx = 1626*32
	posy = 3379*32
	AddNpc(bossid,bosslvl,mapindex,posx,posy,1, "Mạnh Thương Lương", 1)
	AddGlobalNews("Có người nhìn thấy Cái bang Chấp pháp chưởng lão Mạnh Thương Lương tại Phi thiên động (202, 210) đang truy sát phản đồ Mạnh Viễn Tài ")
end; 