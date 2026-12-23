--耶律辟离(563)，生于每天23：05，在226,1724,3227
function main()
	mapindex = SubWorldID2Idx(226)
	if (mapindex < 0 ) then
		return
	end;
	bossid = 563
	bosslvl = 95
	posx = 1724*32
	posy = 3227*32
	AddNpcEx(bossid,bosslvl,3,mapindex,posx,posy,1, "Gia Luật Tị Ly", 1)
	AddGlobalNews("Nghe nói Hữu sứ của Thiên Nhẫn Giáo Gia Luật Tị Ly đã xuất hiện ở Mê Cung sa mạc (215, 201) Đôn Hoàng. ")
end; 