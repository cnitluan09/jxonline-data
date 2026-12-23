Include("\\script\\global\\pgaming\\missions\\bosshoangkim\\bosstieu\\lib\\serverlib.lua")


SMALLBOSS_SERVER_INFO  = 
{ --tên boss,id boss, tỷ lệ rơi đồ,series boss,nLevel
	[1]={	szName = "Liễu Thanh Thanh",		nBossId = 523,	nRate = 322,	nSeries = 1,	nLevel = 90},
	[2]={	szName = "Diệu Như",			nBossId = 513,	nRate = 336,	nSeries = 2,	nLevel = 90},
	[3]={	szName = "Trương Tống Chính",		nBossId = 511,	nRate = 336,	nSeries = 4,	nLevel = 90},
}

SMALLBOSS_FILE_POS = 
{
	"\\settings\\bosshoangkim\\maps\\bigboss\\bienkinh.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\daily.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\duongchau.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\laman.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\phuongtuong.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\tuongduong.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\thanhdo.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\duongtrungdong.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\khoalangdong.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\luongthuydong.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\maccaoquat.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\nhanthachdong.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\phithiendong.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\phonglangdo.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\phudungdong.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\samac1.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\samac2.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\samac3.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\samacdiabieu.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\sonbaodong.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\thanhkhedong.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\truongbachsonbac.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\truongbachsonnam.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\vodanhdong.txt",
	"\\settings\\bosshoangkim\\maps\\bigboss\\vulangdong.txt",
}

SMALLBOSS_AWARD = 
{
	
	[511]= --Võ Đang
	{	---"Trương Tống Chính",511,341
		szName = {"Võ Đang Mật Tịch","Gia bào hoàn","Đại lực hoàn","Phi tốc hoàn","Băng phòng hoàn","Lôi phòng hoàn","Hoả phòng hoàn","Bàn Nhược Tâm Kinh","Trường Mệnh Hoàn","Phi Phong"},
		nProp = {{6,1,24,1,0,0},{6,0,2,1,0,0},{6,0,3,1,0,0},{6,0,4,1,0,0},{6,0,5,1,0,0},{6,0,6,1,0,0},{6,0,7,1,0,0},{6,1,12,1,0,0},{6,0,1,1,0,0},{6,1,15,1,0,0}},
		nCount = 2,
		nRate = 90,
	},
	[513]= ---Nga My.
	{--"Diệu Như",513,322
		szName = {"Nga My Mật Tịch","Gia bào hoàn","Đại lực hoàn","Phi tốc hoàn","Băng phòng hoàn","Lôi phòng hoàn","Hoả phòng hoàn","Bàn Nhược Tâm Kinh","Trường Mệnh Hoàn","Phi Phong"},
		nProp = {{6,1,21,1,0,0},{6,0,2,1,0,0},{6,0,3,1,0,0},{6,0,4,1,0,0},{6,0,5,1,0,0},{6,0,6,1,0,0},{6,0,7,1,0,0},{6,1,12,1,0,0},{6,0,1,1,0,0},{6,1,15,1,0,0}},
		nCount = 2,
		nRate = 90,
	},
	[523]= ---đường môn.
	{ --"Liễu Thanh Thanh",523,336
		szName = {"Đường Môn Mật Tịch","Gia bào hoàn","Đại lực hoàn","Phi tốc hoàn","Băng phòng hoàn","Lôi phòng hoàn","Hoả phòng hoàn","Bàn Nhược Tâm Kinh","Trường Mệnh Hoàn","Phi Phong"},
		nProp = {{6,1,25,1,0,0},{6,0,2,1,0,0},{6,0,3,1,0,0},{6,0,4,1,0,0},{6,0,5,1,0,0},{6,0,6,1,0,0},{6,0,7,1,0,0},{6,1,12,1,0,0},{6,0,1,1,0,0},{6,1,15,1,0,0}},
		nCount = 2,
		nRate = 90,
	},
}


BOSS_DEATH_SCRIPT = "\\script\\global\\pgaming\\missions\\bosshoangkim\\bosstieu\\smallboss_death.lua";
TIME_SMALLBOSS_REMOVE = 60*60*18;
SmallBoss_DataSave = {};

function smallboss_toworld(nNumBoss)
	if not nNumBoss then 
		return 
	end
	

	local nTime = tonumber(GetLocalDate("%H"));
	for k=1,nNumBoss do 
		boss_pak = smallboss_getaboss(k);
		if not boss_pak then 
			_Write2File("Script_Error_SmallBoss",format("[%s] Time %d bug boss pak",nTime,GetLocalDate("%m/%d/%Y_%H:%M:%S")))
			return 
		end
		local nNpcIndex = AddNpcEx(unpack(boss_pak));
		SetNpcParam(nNpcIndex,1,boss_pak[1]); --lưu id boss.
		SetNpcDeathScript(nNpcIndex,BOSS_DEATH_SCRIPT);
		SetNpcTimer(nNpcIndex, TIME_SMALLBOSS_REMOVE);
		local map_name = SmallBoss_DataSave[nTime].record_boss[boss_pak[4] * 1000];
		local szMsg = format("Nghe nói %s đã xuất hiện ở %s gây sóng gió cho võ lâm.",boss_pak[8],map_name);
		---floor((boss_pak[5]/32)/8),floor((boss_pak[6]/32)/16)
		Msg2SubWorld(format("<color=yellow>%s<color> xuất hiện tại <color=green>%s (%d,%d) <color>. Các nhân sỹ hãy nhanh chóng thu thập hắn.",boss_pak[8],map_name,floor((boss_pak[5]/32)/8),floor((boss_pak[6]/32)/16)));
		AddGlobalNews(szMsg)
	end
end

function smallboss_remove()
	for k,v in SmallBoss_DataSave do 
		SmallBoss_DataSave[k] = nil;
	end
end

--create new boss table
function smallboss_newboss(nTime)
	if not SmallBoss_DataSave[nTime] then 
		SmallBoss_DataSave[nTime] = {record_boss = {},new_boss = {}};
	end
end


--tạo 1 table boss.
function smallboss_getaboss(tab_Index)
	local ncount = getn(SMALLBOSS_FILE_POS);
	local m_loop = 0;
	local szFile = "";
	local nTime = tonumber(GetLocalDate("%H"));
	
	local nTimeIndex = smallboss_newboss(nTime);

	if nTimeIndex == 0 then 
		print("BUG CREATE SMALLBOSS_NEWBOSS FUNCTION");
		return 
	end
	
	local item = SmallBoss_DataSave[nTime];
	
	--record_boss = {},new_boss = {}
	--lấy toạ độ map boss, và map name.
	while (1) do 
		m_loop = m_loop + 1;
		if m_loop == 1000 then break end;
		local nRFile = random(1,ncount);
		if not item.record_boss[nRFile*10] then 
			item.record_boss[nRFile*10] = nRFile;
			szFile =  SMALLBOSS_FILE_POS[nRFile];
			break;
		end
	end
	
	local nMapBoss,nXBoss,nYBoss,zMapName = _getadata(szFile);
	m_loop = 0;
	
	--print(nMapBoss,nXBoss,nYBoss,zMapName,SubWorldID2Idx(nMapBoss)*1000,"show info case");
	--lưu map name.
	if not item.record_boss[SubWorldID2Idx(nMapBoss) * 1000]  then 
		item.record_boss[SubWorldID2Idx(nMapBoss) * 1000] = zMapName;
	end
	
	local boss_info = {};
	---lấy boss info id tên ..
	boss_info = SMALLBOSS_SERVER_INFO[tab_Index];
	--	[1]={	szName = "Huyền Giác Đại Sư",		nBossId = 740,	nRate = 322,	nSeries = 0,	nLevel = 95},

	local nBossID,nBossLevel,nBossSeries,szBossName = boss_info.nBossId,boss_info.nLevel,boss_info.nSeries,boss_info.szName;
	return {nBossID,nBossLevel,nBossSeries,SubWorldID2Idx(nMapBoss),nXBoss*32,nYBoss*32,1,szBossName,1};
end

--/**VINA-GAME**/
function _getadata(file)
	local totalcount = _GetTabFileHeight(file) - 1;
	id = random(totalcount);
	w = tonumber(_GetTabFileData(file,id + 1,1));
	x = tonumber(_GetTabFileData(file, id + 1, 2));
	y = tonumber(_GetTabFileData(file, id + 1, 3));
	z = _GetTabFileData(file, id + 1, 4);
	--print(y,z,"get data");
	return w,x,y,z;
end

function _GetIniFileData(mapfile, sect, key)
	if (IniFile_Load(mapfile, mapfile) == 0) then 
		print("Load IniFile Error!"..mapfile)
		return ""
	else
		return IniFile_GetData(mapfile, sect, key)	
	end
end

function _GetTabFileHeight(mapfile)
	if (TabFile_Load(mapfile, mapfile) == 0) then
		print("Load TabFileError!"..mapfile);
		return 0
	end
	return TabFile_GetRowCount(mapfile)
end;

function _GetTabFileData(mapfile, row, col)
	if (TabFile_Load(mapfile, mapfile) == 0) then
		print("Load TabFile Error!"..mapfile)
		return 0
	else
		if type( tonumber(TabFile_GetCell(mapfile, row, col)) ) == "number" then --number
			return tonumber(TabFile_GetCell(mapfile, row, col));
		else --string 
			return TabFile_GetCell(mapfile, row, col);
		end
	end
end
