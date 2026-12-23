Include("\\script\\lib\\basic.lua");
QY_GOLDBOSS_DPOS_INFO = {
					[739]	= {"Vương Tá ",		739, 	95,	341,	0,	"\\settings\\maps\\东北区\\漠北草原\\wangzuoboss.txt"},
					[740]	= {"Huyền Giác Đại Sư ", 	740, 	95,	322, 	0, 	"\\settings\\maps\\东北区\\长白山麓\\xuanjuedashiboss.txt"},
					[741]	= {"Đường Bất Nhiễm", 	741, 	95, 336, 	1, 	"\\settings\\maps\\中原北区\\风陵渡南岸\\herenwoboss.txt"},
					[742]	= {"Bạch Doanh Doanh", 	742, 	95, 336,	1, 	"\\settings\\maps\\中原北区\\风陵渡北岸\\baiyingyingboss.txt"},
					[743]	= {"Thanh Tuyệt Sư Thái", 	743, 	95, 341, 	2, 	"\\settings\\maps\\东北区\\漠北草原\\qingxiaoshitaiboss.txt"},
					[744]	= {"Yên Hiểu Trái", 	744, 	95, 336, 	2, 	"\\settings\\maps\\中原北区\\风陵渡北岸\\yanxiaoqianboss.txt"},
					[745]	= {"Hà Nhân Ngã ", 	745, 	95, 321, 	3, 	"\\settings\\maps\\东北区\\长白山麓\\xuanjiziboss.txt"},
					[746]	= {"Đơn Tư Nam", 	746, 	95, 341, 	4, 	"\\settings\\maps\\东北区\\漠北草原\\shansinanboss.txt"},
					[747]	= {"Tuyền Cơ Tử ", 	747, 	95, 340, 	4, 	"\\settings\\maps\\西北北区\\莫高窟\\tangburanboss.txt"},
					[748]	= {"Hàn Mông", 		748, 	95, 342, 	1, 	"\\settings\\maps\\江南区\\西山屿\\hanmengboss.txt"},
					[565]	= {"Đoan Mộc Duệ ",	565, 	95, 227, 	3,	"\\settings\\maps\\西北北区\\沙漠迷宫\\duanmuruiboss.txt"},
					[582]	= {"Lam Y Y", 	582, 	95, 181, 	1,	"\\settings\\maps\\江南区\\两水洞迷宫\\lanyiyiboss.txt"},
					[567]	= {"Chung Linh Tú ", 	567, 	95, 181, 	2,	"\\settings\\maps\\江南区\\两水洞迷宫\\zhonglingxiuboss.txt"},
					[583]	= {"Mạnh Thương Lương", 	583, 	95, 341, 	3,	"\\settings\\maps\\东北区\\漠北草原\\wangzuoboss.txt"},
					[1365]	= {"Huyền Nan Đại Sư", 	1365, 	95, 342, 	0, 	"\\settings\\maps\\江南区\\西山屿\\big_goldboss.txt"},
					[1368]	= {"Thanh Liên Tử", 	1368, 	95, 875, 	4,	"\\settings\\maps\\西北北区\\沙漠迷宫\\qinglianziboss.txt"},
					[1366]	= {"Đường Phi Yến", 	1366, 	95, 342, 	1, 	"\\settings\\maps\\江南区\\西山屿\\big_goldboss.txt"},
					[1367]	= {"Từ Đại Nhạc", 	1367,	95, 342,	4, 	"\\settings\\maps\\江南区\\西山屿\\big_goldboss.txt"},
}
---------------------------------------------------------------------------------------------
function QY_MakeBoss_RandInCity(bossid, bosslvl, series, mapid, posx, posy, bossname, str)
	local mapidx = SubWorldID2Idx(mapid)
	if (mapidx < 0) then
		return
	end
	local npcindex = AddNpcEx(bossid, bosslvl, series, mapidx, posx*32, posy*32, 1, bossname, 1)
	if (npcindex > 0) then
		SetNpcDeathScript(npcindex, "\\script\\missions\\boss\\bossdeath.lua");
		WriteLog(date("%H:%M")..","..bossid..","..bosslvl..","..series..","..SubWorldIdx2ID(mapidx)..","..posx..","..posy..","..bossname)
		AddGlobalNews(str)

		local nHour = tonumber(GetLocalDate("%H"));
		if (nHour == 19) then
			-- 黄金BOSS计数
			SetNpcParam(npcindex, 1, 1); -- 是否是19:30的黄金BOSS
			RemoteExecute("\\script\\mission\\boss\\bigboss.lua", "AddGoldBossCount", 0);
		end
	end
	
end

function CallBossDown_Outter(bossid, str)
	local mapid = QY_GOLDBOSS_DPOS_INFO[bossid][4]
	mapidx = SubWorldID2Idx(mapid)
	if (mapidx < 0) then
		return
	end
	local bossname = QY_GOLDBOSS_DPOS_INFO[bossid][1]
	local bosslvl = QY_GOLDBOSS_DPOS_INFO[bossid][3]
	local series = QY_GOLDBOSS_DPOS_INFO[bossid][5]
	local filepos = QY_GOLDBOSS_DPOS_INFO[bossid][6]
	posx, posy = getadata(filepos)
	local npcindex = AddNpcEx(bossid, bosslvl, series, mapidx, posx*32, posy*32, 1, bossname, 1)
	SetNpcDeathScript(npcindex, "\\script\\missions\\boss\\bossdeath.lua");
	AddGlobalNews(str)
	WriteLog(date("%H:%M")..","..bossid..","..bosslvl..","..series..","..SubWorldIdx2ID(mapidx)..","..posx..","..posy..","..bossname)
	local nHour = tonumber(date("%H"));
	if (nHour == 19 and npcindex > 0) then
		-- 黄金BOSS计数
		SetNpcParam(npcindex, 1, 1); -- 是否是19:30的黄金BOSS
		RemoteExecute("\\script\\mission\\boss\\bigboss.lua", "AddGoldBossCount", 0);
	end
end

QY_NEWBOSS_FIXURE_INFO = {
	[1] = {
	--Name					ID,LEVEL,SERVERS,MAPID,X,Y,	NORMALX,NORMALY,SZMSG
		{"Loạn Thế Anh Hào",	1194,95,0,	181,1635*32,3077*32,	1632*32,3065*32,"Cao thủ Thiếu Lâm - Loạn Thế Anh Hào - xuất hiện tại Lưỡng Thủy Động!"},
		{"Truy Mệnh Cư Sỹ",			1195,95,1,	319,1671*32,3761*32,	1666*32,3747*32,"Cao thủ Đường Môn - Truy Mệnh Cư Sỹ - xuất hiện tại Lâm Du Quan!"},
		{"Hồ Điệp Bối Bối",			1198,95,2,	167,1571*32,3107*32,	1559*32,3116*32,"Cao thủ Thúy Yên -Hồ Điệp Bối Bối - xuất hiện tại Điểm Thương Sơn!"},
		{"Ngọc Hải Vọng Ngã",1199,95,3,	123,1621*32,3329*32,	1620*32,3343*32,"Cao thủ Cái Bang - Ngọc Hải Vọng Ngã - xuất hiện tại Lão Hổ Động!"},
		{"Cổ Đạo Phong",				1201,95,4,	 90,1789*32,3391*32,	1789*32,3376*32,"Cao thủ Võ Đang - Cổ Đạo Phong - xuất hiện tại Phục Ngưu Sơn!"},
	},
	[2] = {
		{"Nhã Hỏa Nữ Nhân",		1202,95,4,	 41,2042*32,2911*32,	2037*32,2896*32,"Cao thủ Côn Luân - Nhã Hỏa Nữ Nhân - xuất hiện tại Phục Ngưu Sơn Tây!"},
		{"Hoa Phấn Thanh Hương",1200,95,3,  21,2527*32,4197*32,	2518*32,4205*32,"Cao thủ Thiên Nhẫn - Hoa Phấn Thanh Hương - xuất hiện tại Thanh Thành Sơn!"},
		{"Nga Chiến Huyết",				1197,95,2,	  9,2288*32,5762*32,	2278*32,5747*32,"Cao thủ Nga Mi - Nga Chiến Huyết - xuất hiện tại Trường Giang Nguyên Đầu!"},
		{"Thần Tiên",1196,95,1,	 93,1626*32,3187*32,	1620*32,3181*32,"Cao thủ Ngũ Độc - Thần Tiên - xuất hiện tại Tiến Cúc Động!"},
		{"Thiên Vương Quần Anh",				1193,95,0,	 70,1798*32,3153*32,	1781*32,3153*32,"Cao thủ Thiên Vương - Thiên Vương Quần Anh - xuất hiện tại Võ Di Sơn!"},
	},

}
QY_NORMALBOSS_INFO	=
{
	[1]	= {n_level = 90, 	n_series = 1,	n_npcid = 523,	n_mapid = 25,	tb_coords = {{531,300}, {482,331}},	sz_name = "Liễu Thanh Thanh"},
	[2]	= {n_level = 90, 	n_series = 2, 	n_npcid = 513,	n_mapid = 13,	tb_coords = {{285,302}, {218,312}},	sz_name = "Diệu Như "},
	[3]	= {n_level = 90, 	n_series = 4, 	n_npcid = 511,	n_mapid = 81,	tb_coords = {{219,210}, {232,191}},	sz_name = "Trương Tông Chính"},
	[4]	= {n_level = 90,	n_series = 1, 	n_npcid = 1358, n_mapid = 183,	tb_coords = {{204,214}, {183,167}},	sz_name = "Tây Vương Tà Độc"},
	[5]	= {n_level = 90,	n_series = 2, 	n_npcid = 1360, n_mapid = 154,	tb_coords = {{39,107}, {69,82}}, 	sz_name = "Doãn Thanh Vân"},
	[6]	= {n_level = 90,	n_series = 3, 	n_npcid = 1361, n_mapid = 115,	tb_coords = {{195,205},{180,176}},	sz_name = "Hắc Y Sát Thủ"},
	[7]	= {n_level = 90,	n_series = 0, 	n_npcid = 1356, n_mapid = 59, 	tb_coords = {{188,195},{237,192}}, 	sz_name = "Ngạo Thiên Tướng Quân"},
	[8]	= {n_level = 90,	n_series = 3, 	n_npcid = 1362, n_mapid = 45, 	tb_coords = {{208,202},{199,192}}, 	sz_name = "Thập Phương Câu Diệt"},
	[9]	= {n_level = 90,	n_series = 4, 	n_npcid = 1364,	n_mapid = 131,	tb_coords = {{173,208},{202,190}}, 	sz_name = "Thanh Y Tử"},
	[10]= {n_level = 90,	n_series = 0, 	n_npcid = 1355,	n_mapid = 103,	tb_coords = {{180,220},{199,180}}, 	sz_name = "Tịnh Thông"},
};

function CallBossDown_Fixure()
	for i = 1, getn(QY_NORMALBOSS_INFO) do
		local nlvl, nseries, nid, nmap, tb_coords, szname	= 	QY_NORMALBOSS_INFO[i].n_level, QY_NORMALBOSS_INFO[i].n_series,
																QY_NORMALBOSS_INFO[i].n_npcid, QY_NORMALBOSS_INFO[i].n_mapid,
																QY_NORMALBOSS_INFO[i].tb_coords, QY_NORMALBOSS_INFO[i].sz_name;
		local nworldidx = SubWorldID2Idx(nmap);
		
		if (nworldidx >= 0) then
			local nIdx		= random(getn(tb_coords));
			local nx, ny	= tb_coords[nIdx][1] * 8 * 32, tb_coords[nIdx][2] * 16 * 32;
			
			local npcindex = AddNpcEx(nid, nlvl, nseries, nworldidx, nx, ny, 1, szname, 1);
			SetNpcDeathScript(npcindex, "\\script\\missions\\boss\\smallbossdeath.lua");
			WriteBossLog(format("%s:%s,%d,%d,%d", "BOSS tiểu Hoàng Kim", szname, nmap, nx, ny));
		end
	end
	SubWorld = nOldSubWorld;
end;

function WriteBossLog(szLog)
	WriteLog("[CALLBOSS FIXURE]\t"..GetLocalDate("%Y-%m-%d %H:%M:%S\t")..szLog);
end;

------------ 还是分割线----------------------------------------------
function getadata(file)
	local totalcount = GetTabFileHeight(file) - 1;
	id = random(totalcount);
	x = GetTabFileData(file, id + 1, 1);
	y = GetTabFileData(file, id + 1, 2);
	return x,y
end

function GetIniFileData(mapfile, sect, key)
	if (IniFile_Load(mapfile, mapfile) == 0) then 
		print("Load IniFile Error!"..mapfile)
		return ""
	else
		return IniFile_GetData(mapfile, sect, key)	
	end
end

function GetTabFileHeight(mapfile)
	if (TabFile_Load(mapfile, mapfile) == 0) then
		print("Load TabFileError!"..mapfile);
		return 0
	end
	return TabFile_GetRowCount(mapfile)
end;

function GetTabFileData(mapfile, row, col)
	if (TabFile_Load(mapfile, mapfile) == 0) then
		print("Load TabFile Error!"..mapfile)
		return 0
	else
		return tonumber(TabFile_GetCell(mapfile, row, col))
	end
end
