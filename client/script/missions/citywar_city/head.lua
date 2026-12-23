--1、入场地点必须在统一的一个地点，可以与拿票的npc统一的一个
--2、票的实现方法？暂时不放了，测完这些再加吧
--
FRAME2TIME = 18;	--18帧游戏时间相当于1秒钟
REPORTTIME 	= 60 * FRAME2TIME; --60秒公布一下战况
GAMETIME 	= 120 * 60  * FRAME2TIME; -- 交战总时间为120分钟
MS_STATE = 1; --任务中记录任务状态的变量ID
--该变量指向的状态值0表示战役为打开，1表示战役报名中，2表示战役战斗进行中，3表示战役刚刚结束了
MS_STORETASKID = 240;
MS_NEWSVALUE = 10; --任务中存放新闻变量的地方
MISSIONID = 6;
MS_SYMBOLCOUNT = 3; --石碑的数量
MS_SYMBOLBEGIN = 15;--记录石碑状态的变量ID第一个序号，从MS_SYMBOLBEIN 到MS_SYMBOLBEGIN + MS_SYMBOLCOUNT分别记录各个石碑的状态值
STONENPCID1 = 528;	--石0碑的Npc模板ID
STONENPCID2 = 530;
STONELEVEL1 = 10; 	--石碑等级守方的石柱
STONELEVEL2 = 20;   --攻方的石柱
STONENAME = "定城石碑";
DOORNPCID =  532;
DOORLEVEL = 60;

MS_STONENPC1 = 25; 
MS_STONENPC2 = 26;
MS_STONENPC3 = 27;

TV_TASKID = 230; 	--记录玩家当前任务ID
TV_TASKVALUE = 231; 	--记录玩家当前任务的值,记录所属方,宋为1，金为2
TV_TASKKEY = 232; 	--记录玩家当前任务的key号
TV_CITYID = 233;

CS_RevId 	= 20
CS_RevData 	= 10;

MS_TSCBEGIN = 50;-- mission中记录投石车是否已有的状态标志
g_nDoorCount = 3; --城门的总数
g_nMaxTscPerDoor = 3; --每个门最大可以出现的投石车数量
MS_GCCBEGIN = MS_TSCBEGIN + g_nDoorCount * g_nMaxTscPerDoor;
g_nMaxGccPerDoor = 1; --攻方每个门最多存在攻城车的数量
--gccbegin = 59
--toolbegin = 62
--doorbegin = 62 + 6 = 68
MS_TOOLBEGIN = MS_GCCBEGIN + g_nMaxGccPerDoor * g_nDoorCount;
g_nMaxToolCount = 6; --守方最大同时存在的雇佣兵人数

MS_DOORBEGIN = MS_TOOLBEGIN + g_nMaxToolCount; --记录城门状态的mission参数index


MAX_CAMP1COUNT = 150;--守城方帮会最大可以参加的人数
MAX_CAMP2COUNT = 200;--攻城方帮会最大可以参加的人数
MAX_CAMP3COUNT = 25;--允许守城方最大可以要求协助的其它帮会人数
MAX_CAMP4COUNT = 50;--允许攻城方最大可以要求协助的其它帮会人数

--攻守双方第一次进场时的坐标
CS_CampPos1 = {221, 1295, 2907};
CS_CampPos2 = {221, 1638, 3274};

StonePos = 
{
{x = 47200, y = 94592, Name = "Định Xuyên Trụ "},
{x = 45312, y = 96768, Name = "Lập Dương Trụ "},
{x = 43392, y = 98880, Name = "Bình Giang Trụ "},
};


DoorPos=
{
{x = 49328, y = 96784, Name="Định Xuyên môn"},
{x = 47290, y = 98778, Name="Lập Dương môn"},
{x = 45248, y = 100800, Name="Bình Giang môn"},
};


--前两个是投石车的坐标，后两个是投点的坐标
TscPos=
{
{50592, 97216, 1568*32-80, 2989*32+960},
{49888-120,	97440-120, 1539*32, 3022*32},
{49600,	98208, 1531*32+250, 3051*32+250},

{49024-500,98848+500, 1518*32-550, 3064*32+640},
{48128-380,99744-380, 1476*32, 3085*32},
{47616,100224, 1461*32+300, 3122*32-300},

{46912-370,101024+370, 1449*32-400, 3133*32+480},
{46144-380,101792-380, 1410*32, 3147*32},
{45792,102144, 1405*32+160, 3179*32-110},
};

GccPos = 
{
{49792,97216 },
{47776,99392 },
{45824,101440 },
};

OuterPos = 
{
{222, 1613, 3185},
{223, 1613, 3185},
}

ObstaclePos = 
{
{49280, 96736},
{47242, 98730},
{45200, 100752},
}

function CheckWin()
nResult = 0;--守方石碑的数量
nCount = MS_SYMBOLCOUNT;
for i  = 1, nCount do 
	 if (GetMissionV(MS_SYMBOLBEGIN + i - 1) == 2) then 
	 	nResult = nResult + 1;
	 end;
end
return nResult;
end;
--------------------------------------------------------------------------------------
function GameWin(nWinner)
if (nWinner == 1) then 
	str = "<#26704>"..GetGamerName(1).."<#26705>"..GetGameCity().."<#26706>";
	NotifyWarResult(GetWarOfCity(), 0)
else
	str= "<#26707>"..GetGamerName(2) .. "<#26708>"..GetGameCity().."<#26709>";

	NotifyWarResult(GetWarOfCity(), 1)
end;

WriteLog(date("%m%d-%H:%M")..str)
AddGlobalNews(str); 
CloseMission(MISSIONID);

end;

--------------------------------------------------------------------------------------
-----将秒传换成分与秒，比如62s = 1m2s
function GetMinAndSec(nSec)
nRestMin = floor(nSec / 60);
nRestSec = mod(nSec,60)
return nRestMin, nRestSec;
end;
---------------------------------------------------------------------------
--获取城战的城市
function GetWarOfCity()
	for i = 1,7 do
		if (HaveBeginWar(i) ~= 0) then
			return i;
		end;
	end;
	return 0;
end;
---------------------------------------------------------------------------

function GetGamerName(nWinner)
	CityID = GetWarOfCity();
	Tong1, Tong2=GetCityWarBothSides(CityID);
	if (nWinner == 1) then 
		return Tong2;
	else 
		return Tong1;
	end;
end;
----------------------------------------------------------------------------
function GetGameCity()
	CityID = GetWarOfCity();
	return GetCityAreaName(CityID);
end;
----------------------------------------------------------------------------

function GetNearstPos(X,Y, PosTab)
	PosCount = getn(PosTab);
	PosId = 0;
	MaxDist = 999999999;

	BeyondCount = 0;--超过最大允许距离的数量,如果都超过的话，就返回0

	for i = 1, PosCount do 
		Dist = sqrt( (X-PosTab[i][1]) * (X-PosTab[i][1]) + (Y - PosTab[i][2]) * (Y - PosTab[i][2]))
		if (Dist >= 600) then 
			BeyondCount = BeyondCount + 1;
		end;
		if (i == 1) then 
			PosId = 1
			MaxDist = Dist
		elseif (MaxDist > Dist) then 
			PosId = i
			MaxDist = Dist
		end
	end;

	if (BeyondCount >= PosCount) then
		return 0
	else
		return PosId;
	end;
end;

function CreateObstacle(X,Y)
	for i=-10,3 do 
		AddObstacleObj(359, 221, X + i * 16 ,Y - i * 16)
	end
end;

function ClearObstacle(X,Y)
	for i=-10,3 do 
		ClearObstacleObj(221, X + i * 16 ,Y - i * 16)
	end
end;

function DelNpcSafe(nNpcIndex)
WriteLog(GetLoop().."ÊºDelNpcSafe:"..nNpcIndex);

if (nNpcIndex <= 0 )  then
	return
end

PIdx = NpcIdx2PIdx(nNpcIndex);
if (PIdx > 0) then 
	WriteLog("错误！！！DelNpc想删除某个玩家");
	return
end;

DelNpc(nNpcIndex)

end;

