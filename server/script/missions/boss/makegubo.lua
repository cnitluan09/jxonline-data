--古柏(566)，生于每天17：05，在225,1546,3278
function main()
	mapindex = SubWorldID2Idx(225)
	if (mapindex < 0 ) then
		return
	end;
	bossid = 566
	bosslvl = 95
	posx = 1546*32
	posy = 3278*32
	AddNpcEx(bossid,bosslvl,0,mapindex,posx,posy,1, "Cổ Bách", 1)
	AddGlobalNews("Nghe nói Thiên Vương Bang chủ Tả sứ Cổ Bách và các đầu mục của Thiên Nhẫn Giáo đã xuất hiện tại Mê Cung sa mạc (193, 204) Đôn Hoàng. ")
end; 