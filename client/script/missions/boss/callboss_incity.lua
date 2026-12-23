QY_GOLDBOSS_DPOS_INFO = {
					[739]={"Vương Tá ", 739, 95, 341, 0, "\\settings\\maps\\ảô±±ầứ\\Äđ±±²íễư\\wangzuoboss.txt"},
					[740]={"Huyền Giác Đại Sư ", 740, 95, 322, 0, "\\settings\\maps\\ảô±±ầứ\\³Ô°ìẫẵÂ´\\xuanjuedashiboss.txt"},
					[741]={"Đường Bất Nhiễm", 741, 95, 340, 1, "\\settings\\maps\\ẻữ±±±±ầứ\\Äêáò¿ò\\tangburanboss.txt"},
					[742]={"Bạch Doanh Doanh", 742, 95, 336, 1, "\\settings\\maps\\ệéễư±±ầứ\\ãỗÁờảẫ±±°ả\\baiyingyingboss.txt"},
					[743]={"Thanh Tuyệt Sư Thái", 743, 95, 341, 2, "\\settings\\maps\\ảô±±ầứ\\Äđ±±²íễư\\qingxiaoshitaiboss.txt"},
					[744]={"Yên Hiểu Trái", 744, 95, 336, 2, "\\settings\\maps\\ệéễư±±ầứ\\ãỗÁờảẫ±±°ả\\yanxiaoqianboss.txt"},
					--ÃằểéãỗÁờảẫàỉÍẳÊơễíấ±ềễố¯ỗỏìểèổằằ--[745]={"Hà Nhân Ngã ", 745, 95, 336, 3, "\\settings\\maps\\ệéễư±±ầứ\\ãỗÁờảẫÄẽ°ả\\herenwoboss.txt"},
					[745]={"Hà Nhân Ngã ", 745, 95, 321, 3, "\\settings\\maps\\ảô±±ầứ\\³Ô°ìẫẵÂ´\\xuanjiziboss.txt"},
					[746]={"Đơn Tư Nam", 746, 95, 341, 4, "\\settings\\maps\\ảô±±ầứ\\Äđ±±²íễư\\shansinanboss.txt"},
					[747]={"Tuyền Cơ Tử ", 747, 95, 321, 4, "\\settings\\maps\\ảô±±ầứ\\³Ô°ìẫẵÂ´\\xuanjiziboss.txt"},
					[748]={"Hàn Mông", 748, 95, 342, 1, "\\settings\\maps\\ẵưÄẽầứ\\ẻữẫẵểỡ\\hanmengboss.txt"},
}
---------------------------------------------------------------------------------------------
function QY_MakeBoss_RandInCity(bossid, bosslvl, series, mapid, posx, posy, bossname, str)
	local mapidx = SubWorldID2Idx(mapid)
	if (mapidx < 0) then
		return
	end
	AddNpcEx(bossid, bosslvl, series, mapidx, posx*32, posy*32, 1, bossname, 1)
	WriteLog(date("%H:%M")..","..bossid..","..bosslvl..","..series..","..SubWorldIdx2ID(mapidx)..","..posx..","..posy..","..bossname)
	AddGlobalNews(str)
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
	AddNpcEx(bossid, bosslvl, series, mapidx, posx*32, posy*32, 1, bossname, 1)
	AddGlobalNews(str)
	WriteLog(date("%H:%M")..","..bossid..","..bosslvl..","..series..","..SubWorldIdx2ID(mapidx)..","..posx..","..posy..","..bossname)
end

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