--蓝伊伊(582)，生于每天21：31，在181,1636,3073
function main()
	mapindex = SubWorldID2Idx(181)
	if (mapindex < 0 ) then
		return
	end;
	bossid = 582
	bosslvl = 95
	posx = 1636*32
	posy = 3073*32
	AddNpc(bossid,bosslvl,mapindex,posx,posy,1, "Lam Y Y", 1)
	AddGlobalNews("Nghe nói Ngũ Độc Giáo Chủ Hắc Diện Lang Quân và nữ Lam Y Y đang luyện công trong (204, 191) Lưỡng Thủy động. ")
end; 