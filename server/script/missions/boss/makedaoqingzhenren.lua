--道清真人(562)，生于每天20：05，在224,1596,2978
function main()
	mapindex = SubWorldID2Idx(224)
	if (mapindex < 0 ) then
		return
	end;
	bossid = 562
	bosslvl = 95
	posx = 1596*32
	posy = 2978*32
	AddNpcEx(bossid,bosslvl,4,mapindex,posx,posy,1, "Đạo Thanh Chân Nhân", 1)
	AddGlobalNews("Nghe nói Đạo Thanh Chân Nhân ở Đôn Hoàng sa mạc là người (199, 186) trừ gian diệt ác ")
end; 