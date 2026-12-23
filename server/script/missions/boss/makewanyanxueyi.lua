--完颜雪衣(564)，生于每天21：05，在227,1504,3144
function main()
	mapindex = SubWorldID2Idx(227)
	if (mapindex < 0 ) then
		return
	end;
	bossid = 564
	bosslvl = 95
	posx = 1504*32
	posy = 3144*32
	AddNpcEx(bossid,bosslvl,3,mapindex,posx,posy,1, "Hoàn Nhan Tuyết Y", 1)
	AddGlobalNews("Nghe nói Thất công chúa của Kim quốc Hoàn Nhan Tuyết Y đã truy đuổi theo Đoan Mộc Duệ đến Mê Cung ở sa mạc Đôn Hoàng của nước Tây Hạ (188, 196) . ")
end; 