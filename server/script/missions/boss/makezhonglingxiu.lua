--钟灵秀(567)，生于每天00：05，在224,1889,2973
function main()
	mapindex = SubWorldID2Idx(224)
	if (mapindex < 0 ) then
		return
	end;
	bossid = 567
	bosslvl = 95
	posx = 1889*32
	posy = 2973*32
	AddNpcEx(bossid,bosslvl,2,mapindex,posx,posy,1, "Chung Linh Tú ", 1)
	AddGlobalNews("Có người nhìn thấy Thúy Yên môn Lê Hoa sứ giả Chung Linh Tú tại sa mạc Đôn Hoàng (236, 185) giết chết vô số người của Thiên Nhẫn Giáo. ")
end; 