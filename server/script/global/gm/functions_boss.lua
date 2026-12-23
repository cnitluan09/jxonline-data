--------------------------------------------------------------
--			 			Boss Hoàng Kim						--
--------------------------------------------------------------
function bosshk()
		local strFaction = GetFaction()
		local nW,nX,nY = GetWorldPos();
		local tbSay = {format(TITLEDIALOG, GetName(), GetAccount() ,nW,nX,nY)};
			tinsert(tbSay, "Gọi Boss Hoàng Kim/Auto_TestBoss");
			tinsert(tbSay, "Tìm Boss Hoàng Kim/timbosshk");
			tinsert(tbSay, "Kết thúc đối thoại./no")
		CreateTaskSay(tbSay)
	return 1;
end
---------------Gọi Boss HK------------------------
----Youtube/c/PYTAGAMING---------
----HAM TEST GOI BOSS KHU VUC
TBBOSS  = 
{ --tên boss,id boss, tỷ lệ rơi đồ,series boss,nLevel
        [1]={	szName = "Tịnh Thông",		        nBossId = 1355,	nRate = 322,	nSeries = 0,	nLevel = 95},
        [2]={	szName = "Ngạo Thiên Tướng Quân",	nBossId = 1356,	nRate = 322,	nSeries = 0,	nLevel = 95},
	[3]={	szName = "Liễu Thanh Thanh",		nBossId = 523,	nRate = 322,	nSeries = 1,	nLevel = 95},
	[4]={	szName = "Tây Vương Tà Độc",		nBossId = 1358,	nRate = 322,	nSeries = 1,	nLevel = 95},
        [5]={	szName = "Diệu Như",			nBossId = 513,	nRate = 322,	nSeries = 2,	nLevel = 95},
        [6]={	szName = "Doãn Thanh Vân",		nBossId = 1360,	nRate = 322,	nSeries = 2,	nLevel = 95},
        [7]={	szName = "Hắc Y Sát Thủ",		nBossId = 1361,	nRate = 322,	nSeries = 3,	nLevel = 95},
        [8]={	szName = "Thập Phương Câu Diệt",		nBossId = 1362,	nRate = 322,	nSeries = 3,	nLevel = 95},
        [9]={	szName = "Trương Tông Chính",		nBossId = 511,	nRate = 322,	nSeries = 4,	nLevel = 95},
        [10]={	szName = "Thanh Y Tử",			nBossId = 1364,	nRate = 322,	nSeries = 4,	nLevel = 95},
}

TBBOSS2  = 
{ --tên boss,id boss, tỷ lệ rơi đồ,series boss,nLevel
        [1]={	szName = "Cổ Bách",			nBossId = 566,	nRate = 322,	nSeries = 0,	nLevel = 95},
	[2]={	szName = "Vương Tá",			nBossId = 739,	nRate = 322,	nSeries = 0,	nLevel = 95},	
        [3]={	szName = "Huyền Giác Đại Sư",		nBossId = 740,	nRate = 322,	nSeries = 0,	nLevel = 95},
        [4]={	szName = "Huyền Nan Đại Sư",		nBossId = 1365,	nRate = 342,	nSeries = 0,	nLevel = 95},
	[5]={	szName = "Đường Bất Nhiễm",		nBossId = 741,	nRate = 336,	nSeries = 1,	nLevel = 95},
	[6]={	szName = "Đường Phi Yến",		nBossId = 1366,	nRate = 342,	nSeries = 1,	nLevel = 95},
        [7]={	szName = "Bạch Doanh Doanh",		nBossId = 742,	nRate = 336,	nSeries = 1,	nLevel = 95},
	[8]={	szName = "Lam Y Y",			nBossId = 582,	nRate = 336,	nSeries = 1,	nLevel = 95},
        [9]={	szName = "Thanh Tuyệt Sư Thái",		nBossId = 743,	nRate = 341,	nSeries = 2,	nLevel = 95},
	[10]={	szName = "Hà Linh Phiêu",		nBossId = 568,	nRate = 336,	nSeries = 2,	nLevel = 95},
	[11]={	szName = "Chung Linh Tú",		nBossId = 567,	nRate = 336,	nSeries = 2,	nLevel = 95},
}

TBBOSS22  = 
{ --tên boss,id boss, tỷ lệ rơi đồ,series boss,nLevel
        [1]={	szName = "Yên Hiểu Trái",		nBossId = 744,	nRate = 336,	nSeries = 2,	nLevel = 95},
        [2]={	szName = "Hà Nhân Ngã",			nBossId = 745,	nRate = 321,	nSeries = 3,	nLevel = 95},
	[3]={	szName = "Mạnh Thương Lương",		nBossId = 583,	nRate = 321,	nSeries = 3,	nLevel = 95},
	[4]={	szName = "Đoạn Mộc Duệ",		nBossId = 565,	nRate = 227,	nSeries = 3,	nLevel = 95},
	[5]={	szName = "Gia Luật Tị Ly",		nBossId = 563,	nRate = 227,	nSeries = 3,	nLevel = 95},
        [6]={	szName = "Hàn Mông",			nBossId = 748,	nRate = 341,	nSeries = 3,	nLevel = 95},
	[7]={	szName = "Đơn Tử Nam",			nBossId = 746,	nRate = 341,	nSeries = 4,	nLevel = 95},
        [8]={	szName = "Đạo Thanh Chân Nhân",		nBossId = 562,	nRate = 341,	nSeries = 4,	nLevel = 95},
	[9]={	szName = "Từ Đại Nhạc",			nBossId = 1367,	nRate = 342,	nSeries = 4,	nLevel = 95},	
	[10]={	szName = "Thanh Liên Tử",		nBossId = 1368,	nRate = 875,	nSeries = 4,	nLevel = 95},
        [11]={	szName = "Tuyền Cơ Tử",			nBossId = 747,	nRate = 341,	nSeries = 4,	nLevel = 95},
}


TBBOSSCAONHAN  = 
{ --tên boss,id boss, tỷ lệ rơi đồ,series boss,nLevel
	[1]={	szName = "Thiếu Lâm Hộ Tự Võ Tăng",	nBossId = 1194,	nRate = 300,	nSeries = 0,	nLevel = 95},
	[2]={	szName = "Thiên Vương Trấn Bang Hộ Vệ",	nBossId = 1193,	nRate = 300,	nSeries = 4,	nLevel = 95},
	[3]={	szName = "Dương Gia Trang Hiệp Khách",	nBossId = 1195,	nRate = 300,	nSeries = 3,	nLevel = 95},
	[4]={	szName = "Ngũ Độc Vô Sắc La Sát",	nBossId = 1196,	nRate = 300,	nSeries = 1,	nLevel = 95},
	[5]={	szName = "Nga Mi Kim Đỉnh Sư Thái",	nBossId = 1197,	nRate = 300,	nSeries = 2,	nLevel = 95},
	[6]={	szName = "Thúy Yên Môn Vô ảnh Sát Thủ",	nBossId = 1198,	nRate = 300,	nSeries = 2,	nLevel = 95},
	[7]={	szName = "Cái Bang Tiêu Dao Thần Cái",	nBossId = 1199,	nRate = 300,	nSeries = 3,	nLevel = 95},
	[8]={	szName = "Thiên Nhẫn Hộ Giáo Thánh Sứ",	nBossId = 1200,	nRate = 300,	nSeries = 3,	nLevel = 95},
	[9]={	szName = "Võ Đang Thái ất Chân Quân",	nBossId = 1201,	nRate = 300,	nSeries = 4,	nLevel = 95},
	[10]={	szName = "Côn Lôn Hộ Phái Thiên Quân",	nBossId = 1202,	nRate = 300,	nSeries = 4,	nLevel = 95},
	[11]={	szName = "Hoa Sơn Độc Cô Kiếm Tiên",	nBossId = 1231,	nRate = 300,	nSeries = 2,	nLevel = 95},
}

TBBOSSCAOCAP  = 
{ --tên boss,id boss, tỷ lệ rơi đồ,series boss,nLevel
	[1]={	szName = "Mộ Dung Toàn",		nBossId = 1875,	nRate = 300,	nSeries = 2,	nLevel = 95},
	[2]={	szName = "Kim Thí Lượng",		nBossId = 1874,	nRate = 300,	nSeries = 0,	nLevel = 95},
	[3]={	szName = "Trương Tuyên",			nBossId = 1873,	nRate = 300,	nSeries = 3,	nLevel = 95},
}

function Auto_TestBoss()
	tb = {"<color=red>"..GetName().."<color> bạn muốn thả boss nào?"}
	for k=1,getn(TBBOSS) do 
		tinsert(tb,format("%s/#PickBoss(%d)",TBBOSS[k].szName,k));
	end	
	tinsert(tb,"Trang sau/Auto_TestBoss2");
	tinsert(tb,"Thoát/cancel");
	CreateTaskSay(tb)
end
function Auto_TestBoss2()
	tb = {"<color=red>"..GetName().."<color> bạn muốn thả boss nào?"}
	for k=1,getn(TBBOSS2) do 
		tinsert(tb,format("%s/#PickBoss2(%d)",TBBOSS2[k].szName,k));
	end	
	tinsert(tb,"Trang sau/Auto_TestBoss22");
	tinsert(tb,"Thoát/cancel");
	CreateTaskSay(tb)
end
function Auto_TestBoss22()
	tb = {"<color=red>"..GetName().."<color> bạn muốn thả boss nào?"}
	for k=1,getn(TBBOSS22) do 
		tinsert(tb,format("%s/#PickBoss22(%d)",TBBOSS22[k].szName,k));
	end	
	tinsert(tb,"Trang sau/Auto_TestBoss3");
	tinsert(tb,"Thoát/cancel");
	CreateTaskSay(tb)
end

function Auto_TestBoss3()
	tb = {"<color=red>"..GetName().."<color> bạn muốn thả boss nào?"}
	for k=1,getn(TBBOSSCAONHAN) do 
		tinsert(tb,format("%s/#PickBoss3(%d)",TBBOSSCAONHAN[k].szName,k));
	end	
	tinsert(tb,"Trang sau/Auto_TestBoss4");
	tinsert(tb,"Thoát/cancel");
	CreateTaskSay(tb)
end

function Auto_TestBoss4()
	tb = {"<color=red>"..GetName().."<color> bạn muốn thả boss nào?"}
	for k=1,getn(TBBOSSCAOCAP) do 
		tinsert(tb,format("%s/#PickBoss4(%d)",TBBOSSCAOCAP[k].szName,k));
	end	
	tinsert(tb,"Thoát/cancel");
	CreateTaskSay(tb)
end

function PickBoss(nIndex)
	if GetFightState() == 0 then 
		Talk(1,"","Không thể thả boss ở những nơi phi chiến đấu được.")
		return 
	end
	local item = TBBOSS[nIndex];
	local nw,nx,ny = GetWorldPos();
	local index = AddNpcEx(item.nBossId,item.nLevel,item.nSeries,SubWorldID2Idx(nw),nx*32,ny*32,1,item.szName,1);
	SetNpcDeathScript(index,"\\script\\missions\\boss\\bosstieu.lua")		
	SetNpcParam(index,1,item.nBossId); --lưu id boss.
	SetNpcTimer(index,120*60*18)
	local W,X,Y = GetWorldPos();
	str = format("<color=yellow>%s<color> đã xuất hiện tại <color=yellow>%s (%d,%d)<color>",item.szName,SubWorldName(SubWorld),floor(X/8),floor((Y+5)/16))
	local handle = OB_Create();
	ObjBuffer:PushObject(handle, str)
	RemoteExecute("\\script\\event\\msg2allworld.lua", "broadcast", handle)
	OB_Release(handle)
end

function PickBoss2(nIndex)
	if GetFightState() == 0 then 
		Talk(1,"","Không thể thả boss ở những nơi phi chiến đấu được.")
		return 
	end
	local item = TBBOSS2[nIndex];
	local nw,nx,ny = GetWorldPos();
	local index = AddNpcEx(item.nBossId,item.nLevel,item.nSeries,SubWorldID2Idx(nw),nx*32,ny*32,1,item.szName,1);
	SetNpcDeathScript(index,"\\script\\missions\\boss\\bossdeath.lua")		
	SetNpcParam(index,1,item.nBossId); --lưu id boss.
	SetNpcTimer(index,120*60*18)
	local W,X,Y = GetWorldPos();
	str = format("<color=yellow>%s<color> đã xuất hiện tại <color=yellow>%s (%d,%d)<color>",item.szName,SubWorldName(SubWorld),floor(X/8),floor((Y+5)/16))
	local handle = OB_Create();
	ObjBuffer:PushObject(handle, str)
	RemoteExecute("\\script\\event\\msg2allworld.lua", "broadcast", handle)
	OB_Release(handle)
end

function PickBoss22(nIndex)
	if GetFightState() == 0 then 
		Talk(1,"","Không thể thả boss ở những nơi phi chiến đấu được.")
		return 
	end
	local item = TBBOSS22[nIndex];
	local nw,nx,ny = GetWorldPos();
	local index = AddNpcEx(item.nBossId,item.nLevel,item.nSeries,SubWorldID2Idx(nw),nx*32,ny*32,1,item.szName,1);
	SetNpcDeathScript(index,"\\script\\missions\\boss\\bossdeath.lua")		
	SetNpcParam(index,1,item.nBossId); --lưu id boss.
	SetNpcTimer(index,120*60*18)
	local W,X,Y = GetWorldPos();
	str = format("<color=yellow>%s<color> đã xuất hiện tại <color=yellow>%s (%d,%d)<color>",item.szName,SubWorldName(SubWorld),floor(X/8),floor((Y+5)/16))
	local handle = OB_Create();
	ObjBuffer:PushObject(handle, str)
	RemoteExecute("\\script\\event\\msg2allworld.lua", "broadcast", handle)
	OB_Release(handle)
end

function PickBoss3(nIndex)
	if GetFightState() == 0 then 
		Talk(1,"","Không thể thả boss ở những nơi phi chiến đấu được.")
		return 
	end
	local item = TBBOSSCAONHAN[nIndex];
	local nw,nx,ny = GetWorldPos();
	local index = AddNpcEx(item.nBossId,item.nLevel,item.nSeries,SubWorldID2Idx(nw),nx*32,ny*32,1,item.szName,1);
	SetNpcDeathScript(index,"\\script\\misc\\boss\\callbossdeath.lua")		
	SetNpcParam(index,1,item.nBossId); --lưu id boss.
	SetNpcTimer(index,120*60*18)
	local W,X,Y = GetWorldPos();
	str = format("<color=yellow>%s<color> đã xuất hiện tại <color=yellow>%s (%d,%d)<color>",item.szName,SubWorldName(SubWorld),floor(X/8),floor((Y+5)/16))
	local handle = OB_Create();
	ObjBuffer:PushObject(handle, str)
	RemoteExecute("\\script\\event\\msg2allworld.lua", "broadcast", handle)
	OB_Release(handle)
end
function PickBoss4(nIndex)
	if GetFightState() == 0 then 
		Talk(1,"","Không thể thả boss ở những nơi phi chiến đấu được.")
		return 
	end
	local item = TBBOSSCAOCAP[nIndex];
	local nw,nx,ny = GetWorldPos();
	local index = AddNpcEx(item.nBossId,item.nLevel,item.nSeries,SubWorldID2Idx(nw),nx*32,ny*32,1,item.szName,1);		
	SetNpcParam(index,1,item.nBossId); --lưu id boss.
	SetNpcTimer(index,120*60*18)
	local W,X,Y = GetWorldPos();
	str = format("<color=yellow>%s<color> đã xuất hiện tại <color=yellow>%s (%d,%d)<color>",item.szName,SubWorldName(SubWorld),floor(X/8),floor((Y+5)/16))
	local handle = OB_Create();
	ObjBuffer:PushObject(handle, str)
	RemoteExecute("\\script\\event\\msg2allworld.lua", "broadcast", handle)
	OB_Release(handle)
end

function cancel()
end
-------------------------Tìm Boss HK-----------------------------------------
tbMapGoldBoss = {
{"Cổ Bách","Phù Dung động",202,"Sơn Bảo động",76,"Tương Dương",78,"Phượng Tường",1,"Thành Đô",11,"Dương Châu",80,"Biện Kinh",37,"Đại Lý",162,"Lâm An",176},
{"Huyền Giác Đại Sư","Nhạn Thạch động",10,"Thanh khê động",198,"Tương Dương",78,"Phượng Tường",1,"Thành Đô",11,"Dương Châu",80,"Biện Kinh",37,"Đại Lý",162,"Lâm An",176},
{"Đường Phi Yến", "Phong Lăng độ",336,"Khoả Lang động",75,"Tương Dương",78,"Phượng Tường",1,"Thành Đô",11,"Dương Châu",80,"Biện Kinh",37,"Đại Lý",162,"Lâm An",176},
{"Lam Y Y","Vũ Lăng động",199,"Phi Thiên động",204,"Tương Dương",78,"Phượng Tường",1,"Thành Đô",11,"Dương Châu",80,"Biện Kinh",37,"Đại Lý",162,"Lâm An",176},
{"Hà Linh Phiêu", "Trường Bạch sơn Bắc",322,"Vô Danh động",203,"Tương Dương",78,"Phượng Tường",1,"Thành Đô",11,"Dương Châu",80,"Biện Kinh",37,"Đại Lý",162,"Lâm An",176},
{"Yên Hiểu Trái", "Sa Mạc sơn  động 1",225,"Sa Mạc sơn  động 3",227,"Tương Dương",78,"Phượng Tường",1,"Thành Đô",11,"Dương Châu",80,"Biện Kinh",37,"Đại Lý",162,"Lâm An",176},
{"Mạnh Thương Lương","Sa mạc địa biểu",224,"Sa Mạc sơn  động 2",226,"Tương Dương",78,"Phượng Tường",1,"Thành Đô",11,"Dương Châu",80,"Biện Kinh",37,"Đại Lý",162,"Lâm An",176},
{"Gia Luật Tị Ly", "Lưỡng Thủy động",181,"Dương Trung động",205,"Tương Dương",78,"Phượng Tường",1,"Thành Đô",11,"Dương Châu",80,"Biện Kinh",37,"Đại Lý",162,"Lâm An",176},
{"Đạo Thanh Chân Nhân","Trường Bạch sơn Nam",321,"Mạc Cao Quật",340,"Tương Dương",78,"Phượng Tường",1,"Thành Đô",11,"Dương Châu",80,"Biện Kinh",37,"Đại Lý",162,"Lâm An",176},
{"Tuyền Cơ Tử", "Tây Sơn đảo",342,"Phi Thiên động",204,"Tương Dương",78,"Phượng Tường",1,"Thành Đô",11,"Dương Châu",80,"Biện Kinh",37,"Đại Lý",162,"Lâm An",176},
{"Vương Tá","Vũ Lăng động",199,"Phù Dung động",202,"Tương Dương",78,"Phượng Tường",1,"Thành Đô",11,"Dương Châu",80,"Biện Kinh",37,"Đại Lý",162,"Lâm An",176},
{"Huyền Nan Đại Sư","Phong Lăng độ",336,"Khoả Lang động",75,"Tương Dương",78,"Phượng Tường",1,"Thành Đô",11,"Dương Châu",80,"Biện Kinh",37,"Đại Lý",162,"Lâm An",176},
{"Đường Bất Nhiễm", "Trường Bạch sơn Nam",321,"Khoả Lang động",75,"Tương Dương",78,"Phượng Tường",1,"Thành Đô",11,"Dương Châu",80,"Biện Kinh",37,"Đại Lý",162,"Lâm An",176},
{"Bạch Doanh Doanh", "Thanh khê động",198,"Sa mạc địa biểu",224,"Tương Dương",78,"Phượng Tường",1,"Thành Đô",11,"Dương Châu",80,"Biện Kinh",37,"Đại Lý",162,"Lâm An",176},
{"Thanh Tuyệt Sư Thái", "Tây Sơn đảo",342,"Dương Trung động",205,"Tương Dương",78,"Phượng Tường",1,"Thành Đô",11,"Dương Châu",80,"Biện Kinh",37,"Đại Lý",162,"Lâm An",176},
{"Chung Linh Tú", "Phi Thiên động",204,"Vô Danh động",203,"Tương Dương",78,"Phượng Tường",1,"Thành Đô",11,"Dương Châu",80,"Biện Kinh",37,"Đại Lý",162,"Lâm An",176},
{"Hà Nhân Ngã", "Nhạn Thạch động",10,"Lưỡng Thủy động",181,"Tương Dương",78,"Phượng Tường",1,"Thành Đô",11,"Dương Châu",80,"Biện Kinh",37,"Đại Lý",162,"Lâm An",176},
{"Đoan Mộc Duệ", "Phong Lăng độ",336,"Sơn Bảo động",76,"Tương Dương",78,"Phượng Tường",1,"Thành Đô",11,"Dương Châu",80,"Biện Kinh",37,"Đại Lý",162,"Lâm An",176},
{"Từ Đại Nhạc", "Mạc Bắc Thảo Nguyên",341,"Vũ Lăng động",199,"Tương Dương",78,"Phượng Tường",1,"Thành Đô",11,"Dương Châu",80,"Biện Kinh",37,"Đại Lý",162,"Lâm An",176},
{"Thanh Liên Tử","Trường Bạch sơn Bắc",322,"Sa Mạc sơn  động 3",227,"Tương Dương",78,"Phượng Tường",1,"Thành Đô",11,"Dương Châu",80,"Biện Kinh",37,"Đại Lý",162,"Lâm An",176},
{"Thanh Tuyệt Sư Thái","Sa Mạc sơn  động 1",225,"Sa Mạc sơn  động 3",227,"Tương Dương",78,"Phượng Tường",1,"Thành Đô",11,"Dương Châu",80,"Biện Kinh",37,"Đại Lý",162,"Lâm An",176},
{"Hàn Ngu Dốt","Phong Lăng độ",336,"Khoả Lang động",75,"Tương Dương",78,"Phượng Tường",1,"Thành Đô",11,"Dương Châu",80,"Biện Kinh",37,"Đại Lý",162,"Lâm An",176},
}

function timbosshk()
    findgoldboss(1,12)
end
function findgoldboss(f_bossx,f_bossy)

	if (not f_bossx) then
		f_bossx1 = 1;
		f_bossy1 = 12;
	else
		f_bossx1 = f_bossx;
		f_bossy1 = f_bossy;
	end

	if (f_bossy1 - f_bossx1 > 11) then
		f_bossy1 = f_bossx1 + 11;
	end

	local n_count = getn(tbMapGoldBoss);
	local tab_Content = {}

	for i = f_bossx1, f_bossy1 do
		tinsert(tab_Content, tbMapGoldBoss[i][1].."/#findgoldboss_Step2( "..i..")");
	end
	if (f_bossx1 ~= 1) then
		tinsert(tab_Content, "Trang trước/#findgoldboss( 1,"..(f_bossx1-1)..")");
	end

	if (f_bossy1 < n_count) then
		tinsert(tab_Content, "Trang sau/#findgoldboss( "..(f_bossy1+1)..","..n_count..")");
	end
	tinsert(tab_Content, "Thoát./no");
	Say("Đại hiệp tìm cao thủ nào?", getn(tab_Content), tab_Content);
end
function findgoldboss_Step2(nId)
	local tb = {}
	for i=2,getn(tbMapGoldBoss[nId]),2 do --"buoc nhay 2 tuc la i=2,4,6,8,10
	local npcidxtab = GetMapNpcWithName(tbMapGoldBoss[nId][i+1], tbMapGoldBoss[nId][1])
		if npcidxtab == nil then
				nNPCCount = 0
		else
			nNPCCount = getn(npcidxtab);
		end
		for j = 1, nNPCCount do
			x, y, subworld = GetNpcPos(npcidxtab[j]);
			m,n,k = floor(x/32),floor(y/32),SubWorldIdx2ID(subworld)

			--tinsert(tbOpt, {tbMapGoldBoss[nId][1].."-"..tbMapGoldBoss[nId][i].."["..m.."-"..n.."]",bbbbb, {m,n,k}})
			tinsert(tb,tbMapGoldBoss[nId][1].."-"..tbMapGoldBoss[nId][i].."["..floor(m/8).."-"..floor(n/16).."]/#findgoldboss_Step3("..m..","..n..","..k..")")
		end
	end
	strTittle = "Tìm thấy cao thủ võ lâm "..tbMapGoldBoss[nId][1].." tại các vị trí sau đây."
	--tinsert(tbOpt, {"thoát ",Quit})
	tinsert(tb,"Quay lại./#findgoldboss(1,12)")
	tinsert(tb,"Thoát./Quit")
	--CreateNewSayEx(strTittle, tbOpt)
	Say(strTittle,getn(tb),tb)
end
function findgoldboss_Step3(nX,nY,Map)
	NewWorld(Map,nX,nY) --
	SetFightState(1)
end
