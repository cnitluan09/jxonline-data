----------------------------------------------------------------
--FileName:	headinfo.lua
--Creater:	firefox
--Date:		2005-08-28
--Comment:	周末活动：卫国战争之烽火连城
--			功能1：活动头文件自定义常量
-----------------------------------------------------------------
IncludeLib("FILESYS");
--IncludeLib("BATTLE");
IncludeLib("TITLE");
IncludeLib("RELAYLADDER")
Include( "\\script\\task\\system\\task_string.lua" );

--print(date("%w"))				--获得当前服务器星期 1--Monday；2--Tuesday；3--Wednesday；4--Thursday；5--Frieday；6--Saturday；0--Sunday
GV_TSK_CD_OPEN = 35
FIRE_OPENDAY_SATURDAY = 6;		--
FIRE_OPENDAY_SUNDAY = 0;		--
CD_LEVEL_LIMIT = 80		--最低参加守城等级
TASKID_FIRE_KEY = 1185;--random(1000000);					--每场次的关键字，由此判断是否为本轮次参加的玩家
TASKID_FIRE_DAY = 1186;--tonumber(date("%m%d"));			--玩家一天只能参加一场卫国战争，记录日期
TASKID_FIRE_ADDR = 1187;--传入的的城市ID
--1189
TSKID_FIRE_SIGNLVL = 1867	--报名时等级
TSKID_FIRE_SIGNEXP = 1868	--报名时经验值
TSKID_FIRE_SUMEXP = 1869	--获得的经验值
TSKID_PLAYER_ZHANGONG = 1879 --获得的战功值
FIRE_JOINUP_FEE = 100000;			--报名费用10w两
PL_TOTALPOINT = 1
--LADDER_ID_TEMP = 10255	--暂存排行榜
--LADDER_ID_FANIEL = 10256--最终排行

MAX_NPC_COUNT = 500--1000--5000;	--限制地图中最多有5000个npc

FIRE_1RSTNPC_COUNT = 13500--15000;
FIRE_2CNDNPC_COUNT = 3000--2000;
FIRE_3RDNPC_COUNT = 1500--1000;
FIRE_4THNPC_COUNT = 120;
FIRE_5THNPC_COUNT = 10;

TNPC_DOCTOR1 = 55;			--宋军医的Npc模板ID号
TNPC_DOCTOR2 = 49;			--金军医的Npc模板ID号
TNPC_DEPOSIT = 625;			--储物箱NPC模板ID
TNPC_CHEFU = 393;
TNPC_SYMBOL1 = 629;
TNPC_SYMBOL2 = 630;
RANK_SKILL = 661;		--称号光环
					--列兵	小队长	副将	大将	元帅 炸弹车
tbTNPC_SOLDIER = {	{1067,	1068,	1069,	1070,	1080, 1337},	--宋
										{1072,	1073,	1074,	1075,	1090, 1337}}	--金
tbSOLDIER_NAME = {	"Tiểu hiệu", "Đội trưởng", "Tiên phong", "Chủ tướng", "Chủ soái", "Công Thành Chiến Xa"	}
tbPlAYERER_NAME 		= {"Binh sĩ ","Hiệu úy ","Thống Lĩnh ","Phó tướng ","Đại tướng "} --ếẵạƯ´ùàẵ³ặẻẵạõằã
tbPlAYERER_ZHANGONG = {     0,   300,   500,  1000,  2000} --大于0为士兵，大于300为校尉....
tbPlAYERER_GUANGHUAN= { {89,   90,   91,   92,   93}, --宋称号ID
												{94,   95,   96,   97,   98}} --金
					--卫兵	将军 守城部分的固定npc
tbTNPC_SOLDIER1 = {	{1067,	1068},	--宋
					{1072,	1073}}	--金
tbSOLDIER_NAME1 = {	"Vệ binh", "Tướng quân"}

tbSOLDIER_LEVEL = {	95, 95, 95, 100, 100 ,95}
tbSOLDIER_LEVEL1 = {	95, 95}--守城官兵的级别
                  --СУ	队长	先锋	主将	主帅 炸弹车 取宝
tbKILLNPC_AWARD = {2,8,10,40,60,30,10}	--杀死npc获得战功
tbKILLNPC_SHAREAWARD = {1,5,5,20,30,15,0}--队友获得战功
tbFILE_NPCDEATH = 
	{
	"\\script\\missions\\newcitydefence\\npcdeath_1.lua",
	"\\script\\missions\\newcitydefence\\npcdeath_2.lua",
	"\\script\\missions\\newcitydefence\\npcdeath_3.lua",
	"\\script\\missions\\newcitydefence\\npcdeath_4.lua",
	"\\script\\missions\\newcitydefence\\npcdeath_5.lua",
	"\\script\\missions\\newcitydefence\\npcdeath_6.lua",	
	};
FILE_SHOUCHENG_DEATH = {
		"\\script\\missions\\newcitydefence\\shouchengnpcdeath1.lua",
		"\\script\\missions\\newcitydefence\\shouchengnpcdeath2.lua",
	}

tbDEFENCE_MAPID = { 580, 581 }	--新宋金地图，by廖志山
tbDEFENCE_SIGNMAP = { 518, 519 }
tbREVIVAL_POS = {
					{1528,3321},
					{1557,3330},
					{1567,3358},
					{1537,3369},
				}
tbSIGNMAP_POS = {
					{ 1582,3174 },
					{ 1588,3160 },
					{ 1604,3147 },
				}


tbDEFENCE_RETURN = {
						[1] = { 1520,3228, "Phượng Tường Phủ ", 2 },	--凤翔
						[11] = { 3018,5089, "Thành Đô Phủ ", 1 },	--成都
						[37] = { 1632,3185, "Biện Kinh Phủ ", 2 },	--汴京
						[78] = { 1439,3214, "Tương Dương Phủ ", 1 },	--襄阳
						[80] = { 1593,3197, "Dương Châu Phủ ", 1 },	--扬州
						[162] = { 1470,3269, "Đại Lý", 1 },	--大理
						[176] = { 1392,3313, "Lâm An Phủ ", 1 },	--临安
					}
					
tbDEFENCE_ANNOUNCE = {
			"Người chơi có thể đến Thành Đô phủ, Tương Dương phủ, Lâm An phủ, Đại Lý phủ, Dương Châu phủ đối thoại với Vệ binh thành môn để tham gia thủ thành phe Tống.",
			"Người chơi có thể đến Phượng Tường phủ, Biện Kinh phủ đối thoại với Vệ binh thành môn để tham gia thủ thành phe Kim."
}

FILE_PLAYERDEATH = 		"\\script\\missions\\newcitydefence\\playerdeath.lua";
FILE_DOCTOR = 			"\\script\\missions\\newcitydefence\\npc\\cd_doctor.lua";
FILE_BOX = 				"\\script\\missions\\newcitydefence\\npc\\cd_box.lua";
FILE_DOCTOR1 = 			"\\script\\missions\\newcitydefence\\npc\\cd_doctor.lua";
FILE_DOCTOR2 = 			"\\script\\missions\\newcitydefence\\npc\\cd_doctor.lua";
FILE_CENTERTRAP1 = 		"\\script\\missions\\newcitydefence\\trap\\hometrap1.lua";
FILE_CENTERTRAP2 = 		"\\script\\missions\\newcitydefence\\trap\\hometrap2.lua";
FILE_CD_TRANSER = 		"\\script\\missions\\newcitydefence\\npc\\cd_transer.lua"
FILE_SYMBOLNPC =		"";

FRAME2TIME = 18;				--18帧游戏时间相当于1秒钟
MISSIONID = 27;					--mission编号
MAX_MEMBERCOUNT = 400;			--攻城地图最大人数限制

SMALLTIMERID = 52;				--计时器编号
TOTALTIMERID = 53;				--计时器编号

SMALL_TIME = 20 * FRAME2TIME;				--每20秒计时一次
TOTAL_TIME = 150 * 60 * FRAME2TIME;			--150分钟计时一次，活动结束
RUNGAME_TIME = 30 * 60 * FRAME2TIME / SMALL_TIME; --报名30分钟之后，启动
LASTREPORT_TIME = 145 * 60 * FRAME2TIME / SMALL_TIME;	--守城最后5分钟没分钟，提示一次时间
CALLBOSS_ZHUSHUAI = 120 * 60 * FRAME2TIME / SMALL_TIME;	--主帅出现时间

NHOMEDEFENCE = 24 --城防初始值
NHOMEDEFENCE_DAMAGE = 1  --城防伤害值，攻城车对城防

MS_STATE = 1;				--任务中记录任务状态的变量ID
MS_RANDKEY = 2;				--记录当前任务下的key，随机数
MS_OPENDAY = 3;				--记录当前任务开始的月，日
MS_CITYCAMP = 4;			--记录本张地图的阵营，宋-1；金-2
MS_SMALL_TIME = 5;			--记录smalltimer计时器的次数
MS_BOSS4_DOWN = 6;			--为1已产生小boss，0还未
MS_BOSS5_DOWN	=	7;		--为1已产生大boss，0还未
MS_TLCOUNT_COMMON = 8;		--杀死的普通怪的总数
MS_CITYDEFENCE = 9;			--为0表示到时间没有完成任务，为1表示任务完成
MS_MISSIONID = 10;			--存入当前mission的ID

MS_MAXCOUNTNPC_1 = 11;		--小校剩余数量
MS_MAXCOUNTNPC_2 = 12;		--队长剩余数量
MS_MAXCOUNTNPC_3 = 13;			--先锋剩余数量
MS_MAXCOUNTNPC_4 = 14;			--主将剩余数量
MS_MAXCOUNTNPC_5 = 15;			--主帅剩余数量

MS_RESTCOUNTNPC_1 = 16;		--记录一共杀死的白怪数量
MS_RESTCOUNTNPC_2 = 17;		--记录一共杀死的兰怪数量
MS_RESTCOUNTNPC_3 = 18;		--记录一共杀死的杀手级怪数量
MS_RESTCOUNTNPC_4 = 19;		--记录一共杀死的小BOSS数量
MS_RESTCOUNTNPC_5 = 20;		--记录一共杀死的大BOSS数量

MS_HOMEOUT_X1 = 21;			--野外往大营的传送坐标X，第一类Trap
MS_HOMEOUT_Y1 = 22;
MS_HOMEOUT_X2 = 23;			--野外往大营的传送坐标X，第二类Trap
MS_HOMEOUT_Y2 = 24;

MS_CENTER_X1 = 27;			--大营往野外的传送坐标X，第一类Trap
MS_CENTER_Y1 = 28;
MS_CENTER_X2 = 29;			--大营往野外的传送坐标X，第一类Trap
MS_CENTER_Y2 = 30;

MS_SHOUCHENGWEIBING = 33
MS_SHOUCHENGJIANGJUN = 34

MS_HOMEDEFENCE = 35	--城防

MS_S_GUAI1 = 1;			--记录第一个刷怪点
MS_S_GUAI2 = 2;			--记录第二个刷怪点
MS_S_GUAI3 = 3;			--记录第三个刷怪点
MS_S_CD_NAME = 4;			--当前守城战役的名字

CD_BASE_VALUE = 1000000

TB_CD_AWARDEXP = {600, 700, 800, 900, 1000}
TB_CD_AWARDITEM = {
			--{ itemname, itemvalue, itemlist},
				{"Tiên Thảo Lộ ",0.719012,{ 6,1,71,0,1,1,1 }},
				{"Bách Quả Lộ ",0.02,{ 6,1,73,0,1,1,1 }},
				{"Thiên sơn  Bảo Lộ ",0.02,{ 6,1,72,0,1,1,1 }},
				{"Huyền Tinh cấp 4",0.02,{ 6,1,147,0,4,1,1 }},
				{"Huyền Tinh cấp 5",0.003,{ 6,1,147,0,5,1,1 }},
				{"Huyền Tinh cấp 6",0.001,{ 6,1,147,0,6,1,1 }},
				{"Huyền Tinh cấp 7",0.0003,{ 6,1,147,0,7,1,1 }},
				{"Huyền Tinh cấp 8",0.0001,{ 6,1,147,0,8,1,1 }},
				{"Đại Lực hoàn",0.02,{ 6,0,3,0,1,1,1 }},
				{"Phi Tốc hoàn",0.02,{ 6,0,6,0,1,1,1 }},
				{"Độc Phòng hoàn",0.02,{ 6,0,10,0,1,1,1 }},
				{"Băng Phòng hoàn",0.02,{ 6,0,7,0,1,1,1 }},
				{"Hỏa Phòng hoàn",0.02,{ 6,0,9,0,1,1,1 }},
				{"Lôi Phòng hoàn",0.02,{ 6,0,8,0,1,1,1 }},
				{"Cao Trung hoàn",0.02,{ 6,0,5,0,1,1,1 }},
				{"Gia Bào hoàn",0.02,{ 6,0,2,0,1,1,1 }},
				{"Cao Thiểm hoàn",0.02,{ 6,0,4,0,1,1,1 }},
				{"Trường Mệnh hoàn",0.02,{ 6,0,1,0,1,1,1 }},
				{"Bàn Nhược Tâm Kinh",0.0005,{ 6,1,12,0,1,1,1 }},
				{"Lam Thủy Tinh",0.001,{ 238 }},
				{"Lục Thủy Tinh",0.001,{ 240 }},
				{"Tử Thủy Tinh",0.001,{ 239 }},
				{"Võ Lâm Mật Tịch",0.0001,{ 6,1,26,0,1,1,1 }},
				{"Tẩy Tủy Kinh",0.0001,{ 6,1,22,0,1,1,1 }},
				{"Mảnh Hiệp Cốt Thiết Huyết Sam (1/4) /4)",0.0001,{ 903 }},
				{"Mảnh Hiệp Cốt Thiết Huyết Sam (2/4) /4)",0.0001,{ 904 }},
				{"Mảnh Hiệp Cốt Thiết Huyết Sam (3/4) /4)",0.0001,{ 905 }},
				{"Mảnh Hiệp Cốt Thiết Huyết Sam (4/4) /4)",0.0001,{ 906 }},
				{"Mảnh Hiệp Cốt Đa Tình Hoàn (1/4) /4)",0.0002,{ 907 }},
				{"Mảnh Hiệp Cốt Đa Tình Hoàn (2/4) /4)",0.0002,{ 908 }},
				{"Mảnh Hiệp Cốt Đa Tình Hoàn (3/4) /4)",0.0002,{ 909 }},
				{"Mảnh Hiệp Cốt Đa Tình Hoàn (4/4) /4)",0.0002,{ 910 }},
				{"Mảnh Hiệp Cốt Đan Tam Giới (1/4) /4)",0.0002,{ 911 }},
				{"Mảnh Hiệp Cốt Đan Tam Giới (2/4) /4)",0.0002,{ 912 }},
				{"Mảnh Hiệp Cốt Đan Tam Giới (3/4) /4)",0.0002,{ 913 }},
				{"Mảnh Hiệp Cốt Đan Tam Giới (4/4) /4)",0.0002,{ 914 }},
				{"Mảnh Hiệp Cốt Tình ý Kết (1/6) /6)",0.00002,{ 771 }},
				{"Mảnh Hiệp Cốt Tình ý Kết (2/6) /6)",0.00002,{ 772 }},
				{"Mảnh Hiệp Cốt Tình ý Kết (3/6) /6)",0.00002,{ 773 }},
				{"Mảnh Hiệp Cốt Tình ý Kết (4/6) /6)",0.00002,{ 774 }},
				{"Mảnh Hiệp Cốt Tình ý Kết (5/6) /6)",0.00002,{ 775 }},
				{"Mảnh Hiệp Cốt Tình ý Kết (6/6) /6)",0.00002,{ 776 }},
				{"Mảnh Cân Quốc Nghê Thường (1/6) /6)",0.00001,{ 777 }},
				{"Mảnh Cân Quốc Nghê Thường (2/6) /6)",0.00001,{ 778 }},
				{"Mảnh Cân Quốc Nghê Thường (3/6) /6)",0.00001,{ 779 }},
				{"Mảnh Cân Quốc Nghê Thường (4/6) /6)",0.00001,{ 780 }},
				{"Mảnh Cân Quốc Nghê Thường (5/6) /6)",0.00001,{ 781 }},
				{"Mảnh Cân Quốc Nghê Thường (6/6) /6)",0.00001,{ 782 }},
				{"Mảnh Nhu Tình Thục Nữ Hạng Liên (1/4) /4)",0.0002,{ 915 }},
				{"Mảnh Nhu Tình Thục Nữ Hạng Liên (2/4) /4)",0.0002,{ 916 }},
				{"Mảnh Nhu Tình Thục Nữ Hạng Liên (3/4) /4)",0.0002,{ 917 }},
				{"Mảnh Nhu Tình Thục Nữ Hạng Liên (4/4) /4)",0.0002,{ 918 }},
				{"Mảnh Nhu Tình  Phụng Nghi Giới Chỉ (1/4) /4)",0.0002,{ 919 }},
				{"Mảnh Nhu Tình  Phụng Nghi Giới Chỉ (2/4) /4)",0.0002,{ 920 }},
				{"Mảnh Nhu Tình  Phụng Nghi Giới Chỉ (3/4) /4)",0.0002,{ 921 }},
				{"Mảnh Nhu Tình  Phụng Nghi Giới Chỉ (4/4) /4)",0.0002,{ 922 }},
				{"Mảnh Nhu Tình  Tuệ Tâm Ngọc Bội (1/4) /4)",0.00002,{ 923 }},
				{"Mảnh Nhu Tình  Tuệ Tâm Ngọc Bội (2/4) /4)",0.00002,{ 924 }},
				{"Mảnh Nhu Tình  Tuệ Tâm Ngọc Bội (3/4) /4)",0.00002,{ 925 }},
				{"Mảnh Nhu Tình  Tuệ Tâm Ngọc Bội (4/4) /4)",0.00002,{ 926 }},
				{"Mảnh Định Quốc Thanh Sa Trường Sam (1/4) /4)",0.0001,{ 927 }},
				{"Mảnh Định Quốc Thanh Sa Trường Sam (2/4) /4)",0.0001,{ 928 }},
				{"Mảnh Định Quốc Thanh Sa Trường Sam (3/4) /4)",0.0001,{ 929 }},
				{"Mảnh Định Quốc Thanh Sa Trường Sam (4/4) /4)",0.0001,{ 930 }},
				{"Mảnh Định Quốc Xích Quyên Nhuyễn Ngoa (1/4) /4)",0.0002,{ 931 }},
				{"Mảnh Định Quốc Xích Quyên Nhuyễn Ngoa (2/4) /4)",0.0002,{ 932 }},
				{"Mảnh Định Quốc Xích Quyên Nhuyễn Ngoa (3/4) /4)",0.0002,{ 933 }},
				{"Mảnh Định Quốc Xích Quyên Nhuyễn Ngoa (4/4) /4)",0.0002,{ 934 }},
				{"Mảnh Định Quốc Tử Đằng Hộ uyển (1/4) /4)",0.0002,{ 935 }},
				{"Mảnh Định Quốc Tử Đằng Hộ uyển (2/4) /4)",0.0002,{ 936 }},
				{"Mảnh Định Quốc Tử Đằng Hộ uyển (3/4) /4)",0.0002,{ 937 }},
				{"Mảnh Định Quốc Tử Đằng Hộ uyển (4/4) /4)",0.0002,{ 938 }},
				{"Mảnh Định Quốc Ngân Tàm Yêu đái (1/4) /4)",0.0002,{ 939 }},
				{"Mảnh Định Quốc Ngân Tàm Yêu đái (2/4) /4)",0.0002,{ 940 }},
				{"Mảnh Định Quốc Ngân Tàm Yêu đái (3/4) /4)",0.0002,{ 941 }},
				{"Mảnh Định Quốc Ngân Tàm Yêu đái (4/4) /4)",0.0002,{ 942 }},
				{"Mảnh Trích Tinh Hoàn (1/6) /6)",0.00005,{ 711 }},
				{"Mảnh Trích Tinh Hoàn (2/6) /6)",0.00005,{ 712 }},
				{"Mảnh Trích Tinh Hoàn (3/6) /6)",0.00005,{ 713 }},
				{"Mảnh Trích Tinh Hoàn (4/6) /6)",0.00005,{ 714 }},
				{"Mảnh Trích Tinh Hoàn (5/6) /6)",0.00005,{ 715 }},
				{"Mảnh Trích Tinh Hoàn (6/6) /6)",0.00005,{ 716 }},
				{"Mảnh Đường Nghê Giáp (1/6) /6)",0.00005,{ 717 }},
				{"Mảnh Đường Nghê Giáp (2/6) /6)",0.00005,{ 718 }},
				{"Mảnh Đường Nghê Giáp (3/6) /6)",0.00005,{ 719 }},
				{"Mảnh Đường Nghê Giáp (4/6) /6)",0.00005,{ 720 }},
				{"Mảnh Đường Nghê Giáp (5/6) /6)",0.00005,{ 721 }},
				{"Mảnh Đường Nghê Giáp (6/6) /6)",0.00005,{ 722 }},
				{"Mảnh Lục Phỉ Thúy Hộ Thân Phù (1/6) /6)",0.000005,{ 723 }},
				{"Mảnh Lục Phỉ Thúy Hộ Thân Phù (2/6) /6)",0.000005,{ 724 }},
				{"Mảnh Lục Phỉ Thúy Hộ Thân Phù (3/6) /6)",0.000005,{ 725 }},
				{"Mảnh Lục Phỉ Thúy Hộ Thân Phù (4/6) /6)",0.000005,{ 726 }},
				{"Mảnh Lục Phỉ Thúy Hộ Thân Phù (5/6) /6)",0.000005,{ 727 }},
				{"Mảnh Lục Phỉ Thúy Hộ Thân Phù (6/6) /6)",0.000005,{ 728 }},
				{"Mảnh Bạch Kim Yêu đái (1/6) /6)",0.00001,{ 729 }},
				{"Mảnh Bạch Kim Yêu đái (2/6) /6)",0.00001,{ 730 }},
				{"Mảnh Bạch Kim Yêu đái (3/6) /6)",0.00001,{ 731 }},
				{"Mảnh Bạch Kim Yêu đái (4/6) /6)",0.00001,{ 732 }},
				{"Mảnh Bạch Kim Yêu đái (5/6) /6)",0.00001,{ 733 }},
				{"Mảnh Bạch Kim Yêu đái (6/6) /6)",0.00001,{ 734 }},
				{"Mảnh Thiên Tàm Hộ Uyển (1/6) /6)",0.00001,{ 735 }},
				{"Mảnh Thiên Tàm Hộ Uyển (1/6) /6)",0.00001,{ 736 }},
				{"Mảnh Thiên Tàm Hộ Uyển (1/6) /6)",0.00001,{ 737 }},
				{"Mảnh Thiên Tàm Hộ Uyển (1/6) /6)",0.00001,{ 738 }},
				{"Mảnh Thiên Tàm Hộ Uyển (1/6) /6)",0.00001,{ 739 }},
				{"Mảnh Thiên Tàm Hộ Uyển (1/6) /6)",0.00001,{ 740 }},
				{"Mảnh Thiên Tàm Ngoa (1/6) /6)",0.00001,{ 741 }},
				{"Mảnh Thiên Tàm Ngoa (2/6) /6)",0.00001,{ 742 }},
				{"Mảnh Thiên Tàm Ngoa (3/6) /6)",0.00001,{ 743 }},
				{"Mảnh Thiên Tàm Ngoa (4/6) /6)",0.00001,{ 744 }},
				{"Mảnh Thiên Tàm Ngoa (5/6) /6)",0.00001,{ 745 }},
				{"Mảnh Thiên Tàm Ngoa (6/6) /6)",0.00001,{ 746 }},
				{"Mảnh Băng Tinh Thạch Hạng Liên (1/6) /6)",0.0001,{ 747 }},
				{"Mảnh Băng Tinh Thạch Hạng Liên (2/6) /6)",0.0001,{ 748 }},
				{"Mảnh Băng Tinh Thạch Hạng Liên (3/6) /6)",0.0001,{ 749 }},
				{"Mảnh Băng Tinh Thạch Hạng Liên (4/6) /6)",0.0001,{ 750 }},
				{"Mảnh Băng Tinh Thạch Hạng Liên (5/6) /6)",0.0001,{ 751 }},
				{"Mảnh Băng Tinh Thạch Hạng Liên (6/6) /6)",0.0001,{ 752 }},
				{"Mảnh Cúc Hoa Thạch Chỉ Hoàn (1/6) /6)",0.0001,{ 753 }},
				{"Mảnh Cúc Hoa Thạch Chỉ Hoàn (2/6) /6)",0.0001,{ 754 }},
				{"Mảnh Cúc Hoa Thạch Chỉ Hoàn (3/6) /6)",0.0001,{ 755 }},
				{"Mảnh Cúc Hoa Thạch Chỉ Hoàn (4/6) /6)",0.0001,{ 756 }},
				{"Mảnh Cúc Hoa Thạch Chỉ Hoàn (5/6) /6)",0.0001,{ 757 }},
				{"Mảnh Cúc Hoa Thạch Chỉ Hoàn (6/6) /6)",0.0001,{ 758 }},
				{"Mảnh Điền Hoàng Thạch Ngọc Bội (1/6) /6)",0.0001,{ 759 }},
				{"Mảnh Điền Hoàng Thạch Ngọc Bội (2/6) /6)",0.0001,{ 760 }},
				{"Mảnh Điền Hoàng Thạch Ngọc Bội (3/6) /6)",0.0001,{ 761 }},
				{"Mảnh Điền Hoàng Thạch Ngọc Bội (4/6) /6)",0.0001,{ 762 }},
				{"Mảnh Điền Hoàng Thạch Ngọc Bội (5/6) /6)",0.0001,{ 763 }},
				{"Mảnh Điền Hoàng Thạch Ngọc Bội (6/6) /6)",0.0001,{ 764 }},
				{"Mảnh Kê Huyết Thạch Giới Chỉ (1/6) /6)",0.0001,{ 765 }},
				{"Mảnh Kê Huyết Thạch Giới Chỉ (2/6) /6)",0.0001,{ 766 }},
				{"Mảnh Kê Huyết Thạch Giới Chỉ (3/6) /6)",0.0001,{ 767 }},
				{"Mảnh Kê Huyết Thạch Giới Chỉ (4/6) /6)",0.0001,{ 768 }},
				{"Mảnh Kê Huyết Thạch Giới Chỉ (5/6) /6)",0.0001,{ 769 }},
				{"Mảnh Kê Huyết Thạch Giới Chỉ (6/6) /6)",0.0001,{ 770 }},
				{"Mảnh Hiệp Cốt Tình ý Kết (1/6) /6)",0.0001,{ 783 }},
				{"Mảnh Hiệp Cốt Tình ý Kết (2/6) /6)",0.0001,{ 784 }},
				{"Mảnh Hiệp Cốt Tình ý Kết (3/6) /6)",0.0001,{ 785 }},
				{"Mảnh Hiệp Cốt Tình ý Kết (4/6) /6)",0.0001,{ 786 }},
				{"Mảnh Hiệp Cốt Tình ý Kết (5/6) /6)",0.0001,{ 787 }},
				{"Mảnh Hiệp Cốt Tình ý Kết (6/6) /6)",0.0001,{ 788 }},
				{"Mảnh Kim Ti Chính Hồng Cà Sa (1/6) /6)",0.00001,{ 789 }},
				{"Mảnh Kim Ti Chính Hồng Cà Sa (2/6) /6)",0.00001,{ 790 }},
				{"Mảnh Kim Ti Chính Hồng Cà Sa (3/6) /6)",0.00001,{ 791 }},
				{"Mảnh Kim Ti Chính Hồng Cà Sa (4/6) /6)",0.00001,{ 792 }},
				{"Mảnh Kim Ti Chính Hồng Cà Sa (5/6) /6)",0.00001,{ 793 }},
				{"Mảnh Kim Ti Chính Hồng Cà Sa (6/6) /6)",0.00001,{ 794 }},
				{"Mảnh Huyền Vũ Hoàng Kim Khải (1/6) /6)",0.00001,{ 795 }},
				{"Mảnh Huyền Vũ Hoàng Kim Khải (2/6) /6)",0.00001,{ 796 }},
				{"Mảnh Huyền Vũ Hoàng Kim Khải (3/6) /6)",0.00001,{ 797 }},
				{"Mảnh Huyền Vũ Hoàng Kim Khải (4/6) /6)",0.00001,{ 798 }},
				{"Mảnh Huyền Vũ Hoàng Kim Khải (5/6) /6)",0.00001,{ 799 }},
				{"Mảnh Huyền Vũ Hoàng Kim Khải (6/6) /6)",0.00001,{ 800 }},
				{"Mảnh Tẩy Tượng Ngọc Khấu (1/6) /6)",0.00001,{ 801 }},
				{"Mảnh Tẩy Tượng Ngọc Khấu (2/6) /6)",0.00001,{ 802 }},
				{"Mảnh Tẩy Tượng Ngọc Khấu (3/6) /6)",0.00001,{ 803 }},
				{"Mảnh Tẩy Tượng Ngọc Khấu (4/6) /6)",0.00001,{ 804 }},
				{"Mảnh Tẩy Tượng Ngọc Khấu (5/6) /6)",0.00001,{ 805 }},
				{"Mảnh Tẩy Tượng Ngọc Khấu (6/6) /6)",0.00001,{ 806 }},
				{"Mảnh Hồng Truy Nhuyễn Tháp Hài (1/6) /6)",0.00001,{ 807 }},
				{"Mảnh Hồng Truy Nhuyễn Tháp Hài (2/6) /6)",0.00001,{ 808 }},
				{"Mảnh Hồng Truy Nhuyễn Tháp Hài (3/6) /6)",0.00001,{ 809 }},
				{"Mảnh Hồng Truy Nhuyễn Tháp Hài (4/6) /6)",0.00001,{ 810 }},
				{"Mảnh Hồng Truy Nhuyễn Tháp Hài (5/6) /6)",0.00001,{ 811 }},
				{"Mảnh Hồng Truy Nhuyễn Tháp Hài (6/6) /6)",0.00001,{ 812 }},
				{"Mảnh Thanh Tâm Hướng Thiện Châu (1/6) /6)",0.00001,{ 813 }},
				{"Mảnh Thanh Tâm Hướng Thiện Châu (2/6) /6)",0.00001,{ 814 }},
				{"Mảnh Thanh Tâm Hướng Thiện Châu (3/6) /6)",0.00001,{ 815 }},
				{"Mảnh Thanh Tâm Hướng Thiện Châu (4/6) /6)",0.00001,{ 816 }},
				{"Mảnh Thanh Tâm Hướng Thiện Châu (5/6) /6)",0.00001,{ 817 }},
				{"Mảnh Thanh Tâm Hướng Thiện Châu (6/6) /6)",0.00001,{ 818 }},
				{"Mảnh Bích Hải Hồng Linh Ba (1/6) /6)",0.00001,{ 819 }},
				{"Mảnh Bích Hải Hồng Linh Ba (2/6) /6)",0.00001,{ 820 }},
				{"Mảnh Bích Hải Hồng Linh Ba (3/6) /6)",0.00001,{ 821 }},
				{"Mảnh Bích Hải Hồng Linh Ba (4/6) /6)",0.00001,{ 822 }},
				{"Mảnh Bích Hải Hồng Linh Ba (5/6) /6)",0.00001,{ 823 }},
				{"Mảnh Bích Hải Hồng Linh Ba (6/6) /6)",0.00001,{ 824 }},
				{"Mảnh U Lung Kim Xà Phát Đái (1/6) /6)",0.00001,{ 825 }},
				{"Mảnh U Lung Kim Xà Phát Đái (2/6) /6)",0.00001,{ 826 }},
				{"Mảnh U Lung Kim Xà Phát Đái (3/6) /6)",0.00001,{ 827 }},
				{"Mảnh U Lung Kim Xà Phát Đái (4/6) /6)",0.00001,{ 828 }},
				{"Mảnh U Lung Kim Xà Phát Đái (5/6) /6)",0.00001,{ 829 }},
				{"Mảnh U Lung Kim Xà Phát Đái (6/6) /6)",0.00001,{ 830 }},
				{"Mảnh U Lung Mặc Thù Nhuyễn Lý (1/6) /6)",0.00001,{ 831 }},
				{"Mảnh U Lung Mặc Thù Nhuyễn Lý (2/6) /6)",0.00001,{ 832 }},
				{"Mảnh U Lung Mặc Thù Nhuyễn Lý (3/6) /6)",0.00001,{ 833 }},
				{"Mảnh U Lung Mặc Thù Nhuyễn Lý (4/6) /6)",0.00001,{ 834 }},
				{"Mảnh U Lung Mặc Thù Nhuyễn Lý (5/6) /6)",0.00001,{ 835 }},
				{"Mảnh U Lung Mặc Thù Nhuyễn Lý (6/6) /6)",0.00001,{ 836 }},
				{"Mảnh Chú Phược Diệt Lôi Cảnh Phù (1/6) /6)",0.00001,{ 837 }},
				{"Mảnh Chú Phược Diệt Lôi Cảnh Phù (2/6) /6)",0.00001,{ 838 }},
				{"Mảnh Chú Phược Diệt Lôi Cảnh Phù (3/6) /6)",0.00001,{ 839 }},
				{"Mảnh Chú Phược Diệt Lôi Cảnh Phù (4/6) /6)",0.00001,{ 840 }},
				{"Mảnh Chú Phược Diệt Lôi Cảnh Phù (5/6) /6)",0.00001,{ 841 }},
				{"Mảnh Chú Phược Diệt Lôi Cảnh Phù (6/6) /6)",0.00001,{ 842 }},
				{"Mảnh Địa Phách Hắc Diệm Xung Thiên Liên (1/6) /6)",0.00001,{ 843 }},
				{"Mảnh Địa Phách Hắc Diệm Xung Thiên Liên (2/6) /6)",0.00001,{ 844 }},
				{"Mảnh Địa Phách Hắc Diệm Xung Thiên Liên (3/6) /6)",0.00001,{ 845 }},
				{"Mảnh Địa Phách Hắc Diệm Xung Thiên Liên (4/6) /6)",0.00001,{ 846 }},
				{"Mảnh Địa Phách Hắc Diệm Xung Thiên Liên (5/6) /6)",0.00001,{ 847 }},
				{"Mảnh Địa Phách Hắc Diệm Xung Thiên Liên (6/6) /6)",0.00001,{ 848 }},
				{"Mảnh Đồng Cừu Giáng Long Cái Y (1/6) /6)",0.00001,{ 849 }},
				{"Mảnh Đồng Cừu Giáng Long Cái Y (2/6) /6)",0.00001,{ 850 }},
				{"Mảnh Đồng Cừu Giáng Long Cái Y (3/6) /6)",0.00001,{ 851 }},
				{"Mảnh Đồng Cừu Giáng Long Cái Y (4/6) /6)",0.00001,{ 852 }},
				{"Mảnh Đồng Cừu Giáng Long Cái Y (5/6) /6)",0.00001,{ 853 }},
				{"Mảnh Đồng Cừu Giáng Long Cái Y (6/6) /6)",0.00001,{ 854 }},
				{"Mảnh Đồng Cừu Kháng Long Hộ Uyển (1/6) /6)",0.00001,{ 855 }},
				{"Mảnh Đồng Cừu Kháng Long Hộ Uyển (2/6) /6)",0.00001,{ 856 }},
				{"Mảnh Đồng Cừu Kháng Long Hộ Uyển (3/6) /6)",0.00001,{ 857 }},
				{"Mảnh Đồng Cừu Kháng Long Hộ Uyển (4/6) /6)",0.00001,{ 858 }},
				{"Mảnh Đồng Cừu Kháng Long Hộ Uyển (5/6) /6)",0.00001,{ 859 }},
				{"Mảnh Đồng Cừu Kháng Long Hộ Uyển (6/6) /6)",0.00001,{ 860 }},
				{"Mảnh Ma Hoàng Kim Giáp Khôi (1/6) /6)",0.00001,{ 861 }},
				{"Mảnh Ma Hoàng Kim Giáp Khôi (2/6) /6)",0.00001,{ 862 }},
				{"Mảnh Ma Hoàng Kim Giáp Khôi (3/6) /6)",0.00001,{ 863 }},
				{"Mảnh Ma Hoàng Kim Giáp Khôi (4/6) /6)",0.00001,{ 864 }},
				{"Mảnh Ma Hoàng Kim Giáp Khôi (5/6) /6)",0.00001,{ 865 }},
				{"Mảnh Ma Hoàng Kim Giáp Khôi (6/6) /6)",0.00001,{ 866 }},
				{"Mảnh Ma Hoàng án Xuất Hổ Hạng Khuyên (1/6) /6)",0.00001,{ 867 }},
				{"Mảnh Ma Hoàng án Xuất Hổ Hạng Khuyên (2/6) /6)",0.00001,{ 868 }},
				{"Mảnh Ma Hoàng án Xuất Hổ Hạng Khuyên (3/6) /6)",0.00001,{ 869 }},
				{"Mảnh Ma Hoàng án Xuất Hổ Hạng Khuyên (4/6) /6)",0.00001,{ 870 }},
				{"Mảnh Ma Hoàng án Xuất Hổ Hạng Khuyên (5/6) /6)",0.00001,{ 871 }},
				{"Mảnh Ma Hoàng án Xuất Hổ Hạng Khuyên (6/6) /6)",0.00001,{ 872 }},
				{"Mảnh Ma Thị Sơn Hải Phi Hồng Lý (1/6) /6)",0.00001,{ 873 }},
				{"Mảnh Ma Thị Sơn Hải Phi Hồng Lý (1/6) /6)",0.00001,{ 874 }},
				{"Mảnh Ma Thị Sơn Hải Phi Hồng Lý (1/6) /6)",0.00001,{ 875 }},
				{"Mảnh Ma Thị Sơn Hải Phi Hồng Lý (1/6) /6)",0.00001,{ 876 }},
				{"Mảnh Ma Thị Sơn Hải Phi Hồng Lý (1/6) /6)",0.00001,{ 877 }},
				{"Mảnh Ma Thị Sơn Hải Phi Hồng Lý (1/6) /6)",0.00001,{ 878 }},
				{"Mảnh Lăng Nhạc Vô Cực Huyền Ngọc Bội (1/6) /6)",0.00001,{ 879 }},
				{"Mảnh Lăng Nhạc Vô Cực Huyền Ngọc Bội (2/6) /6)",0.00001,{ 880 }},
				{"Mảnh Lăng Nhạc Vô Cực Huyền Ngọc Bội (3/6) /6)",0.00001,{ 881 }},
				{"Mảnh Lăng Nhạc Vô Cực Huyền Ngọc Bội (4/6) /6)",0.00001,{ 882 }},
				{"Mảnh Lăng Nhạc Vô Cực Huyền Ngọc Bội (5/6) /6)",0.00001,{ 883 }},
				{"Mảnh Lăng Nhạc Vô Cực Huyền Ngọc Bội (6/6) /6)",0.00001,{ 884 }},
				{"Mảnh Cập Phong Tam Thanh Phù (1/6) /6)",0.00001,{ 885 }},
				{"Mảnh Cập Phong Tam Thanh Phù (2/6) /6)",0.00001,{ 886 }},
				{"Mảnh Cập Phong Tam Thanh Phù (3/6) /6)",0.00001,{ 887 }},
				{"Mảnh Cập Phong Tam Thanh Phù (4/6) /6)",0.00001,{ 888 }},
				{"Mảnh Cập Phong Tam Thanh Phù (5/6) /6)",0.00001,{ 889 }},
				{"Mảnh Cập Phong Tam Thanh Phù (6/6) /6)",0.00001,{ 890 }},
				{"Mảnh Lôi Khung Thiên Địa Hộ phù (1/6) /6)",0.00001,{ 891 }},
				{"Mảnh Lôi Khung Thiên Địa Hộ phù (2/6) /6)",0.00001,{ 892 }},
				{"Mảnh Lôi Khung Thiên Địa Hộ phù (3/6) /6)",0.00001,{ 893 }},
				{"Mảnh Lôi Khung Thiên Địa Hộ phù (4/6) /6)",0.00001,{ 894 }},
				{"Mảnh Lôi Khung Thiên Địa Hộ phù (5/6) /6)",0.00001,{ 895 }},
				{"Mảnh Lôi Khung Thiên Địa Hộ phù (6/6) /6)",0.00001,{ 896 }},
				{"Mảnh Vụ ảo Bắc Minh Đạo Quán (1/6) /6)",0.00001,{ 897 }},
				{"Mảnh Vụ ảo Bắc Minh Đạo Quán (2/6) /6)",0.00001,{ 898 }},
				{"Mảnh Vụ ảo Bắc Minh Đạo Quán (3/6) /6)",0.00001,{ 899 }},
				{"Mảnh Vụ ảo Bắc Minh Đạo Quán (4/6) /6)",0.00001,{ 900 }},
				{"Mảnh Vụ ảo Bắc Minh Đạo Quán (5/6) /6)",0.00001,{ 901 }},
				{"Mảnh Vụ ảo Bắc Minh Đạo Quán (6/6) /6)",0.00001,{ 902 }},
				{"Mảnh trang bị Bắc Kinh chi Mộng (1/9) /9)",0.000002,{ 540 }},
				{"Mảnh trang bị Bắc Kinh chi Mộng (2/9) /9)",0.000002,{ 541 }},
				{"Mảnh trang bị Bắc Kinh chi Mộng (3/9) /9)",0.000002,{ 542 }},
				{"Mảnh trang bị Bắc Kinh chi Mộng (4/9) /9)",0.000002,{ 543 }},
				{"Mảnh trang bị Bắc Kinh chi Mộng (5/9) /9)",0.000002,{ 544 }},
				{"Mảnh trang bị Bắc Kinh chi Mộng (6/9) /9)",0.000002,{ 545 }},
				{"Mảnh trang bị Bắc Kinh chi Mộng (7/9) /9)",0.000002,{ 546 }},
				{"Mảnh trang bị Bắc Kinh chi Mộng (8/9) /9)",0.000002,{ 547 }},
				{"Mảnh trang bị Bắc Kinh chi Mộng (9/9) /9)",0.000002,{ 548 }},
				{"Mảnh Ngũ Sắc Ngọc Bội (1/9) /9)",0.000002,{ 549 }},
				{"Mảnh Ngũ Sắc Ngọc Bội (2/9) /9)",0.000002,{ 550 }},
				{"Mảnh Ngũ Sắc Ngọc Bội (3/9) /9)",0.000002,{ 551 }},
				{"Mảnh Ngũ Sắc Ngọc Bội (4/9) /9)",0.000002,{ 552 }},
				{"Mảnh Ngũ Sắc Ngọc Bội (5/9) /9)",0.000002,{ 553 }},
				{"Mảnh Ngũ Sắc Ngọc Bội (6/9) /9)",0.000002,{ 554 }},
				{"Mảnh Ngũ Sắc Ngọc Bội (7/9) /9)",0.000002,{ 555 }},
				{"Mảnh Ngũ Sắc Ngọc Bội (8/9) /9)",0.000002,{ 556 }},
				{"Mảnh Ngũ Sắc Ngọc Bội (9/9) /9)",0.000002,{ 557 }},
				{"Mảnh Nhã Điển Chi Hồn (1/9) /9)",0.000002,{ 558 }},
				{"Mảnh Nhã Điển Chi Hồn (2/9) /9)",0.000002,{ 559 }},
				{"Mảnh Nhã Điển Chi Hồn (3/9) /9)",0.000002,{ 560 }},
				{"Mảnh Nhã Điển Chi Hồn (4/9) /9)",0.000002,{ 561 }},
				{"Mảnh Nhã Điển Chi Hồn (5/9) /9)",0.000002,{ 562 }},
				{"Mảnh Nhã Điển Chi Hồn (6/9) /9)",0.000002,{ 563 }},
				{"Mảnh Nhã Điển Chi Hồn (7/9) /9)",0.000002,{ 564 }},
				{"Mảnh Nhã Điển Chi Hồn (8/9) /9)",0.000002,{ 565 }},
				{"Mảnh Nhã Điển Chi Hồn (9/9) /9)",0.000002,{ 566 }},
				{"Mảnh Bôn Lôi Toàn Long thương (1/9) /9)",0.000004,{ 567 }},
				{"Mảnh Bôn Lôi Toàn Long thương (2/9) /9)",0.000004,{ 568 }},
				{"Mảnh Bôn Lôi Toàn Long thương (3/9) /9)",0.000004,{ 569 }},
				{"Mảnh Bôn Lôi Toàn Long thương (4/9) /9)",0.000004,{ 570 }},
				{"Mảnh Bôn Lôi Toàn Long thương (5/9) /9)",0.000004,{ 571 }},
				{"Mảnh Bôn Lôi Toàn Long thương (6/9) /9)",0.000004,{ 572 }},
				{"Mảnh Bôn Lôi Toàn Long thương (7/9) /9)",0.000004,{ 573 }},
				{"Mảnh Bôn Lôi Toàn Long thương (8/9) /9)",0.000004,{ 574 }},
				{"Mảnh Bôn Lôi Toàn Long thương (9/9) /9)",0.000004,{ 575 }},
				{"Mảnh Phục Ma Tử Kim Côn (1/9) /9)",0.00001,{ 576 }},
				{"Mảnh Phục Ma Tử Kim Côn (2/9) /9)",0.00001,{ 577 }},
				{"Mảnh Phục Ma Tử Kim Côn (3/9) /9)",0.00001,{ 578 }},
				{"Mảnh Phục Ma Tử Kim Côn (4/9) /9)",0.00001,{ 579 }},
				{"Mảnh Phục Ma Tử Kim Côn (5/9) /9)",0.00001,{ 580 }},
				{"Mảnh Phục Ma Tử Kim Côn (6/9) /9)",0.00001,{ 581 }},
				{"Mảnh Phục Ma Tử Kim Côn (7/9) /9)",0.00001,{ 582 }},
				{"Mảnh Phục Ma Tử Kim Côn (8/9) /9)",0.00001,{ 583 }},
				{"Mảnh Phục Ma Tử Kim Côn (9/9) /9)",0.00001,{ 584 }},
				{"Mảnh Tứ Không Giáng Ma Giới đao (1/9) /9)",0.00001,{ 585 }},
				{"Mảnh Tứ Không Giáng Ma Giới đao (2/9) /9)",0.00001,{ 586 }},
				{"Mảnh Tứ Không Giáng Ma Giới đao (3/9) /9)",0.00001,{ 587 }},
				{"Mảnh Tứ Không Giáng Ma Giới đao (4/9) /9)",0.00001,{ 588 }},
				{"Mảnh Tứ Không Giáng Ma Giới đao (5/9) /9)",0.00001,{ 589 }},
				{"Mảnh Tứ Không Giáng Ma Giới đao (6/9) /9)",0.00001,{ 590 }},
				{"Mảnh Tứ Không Giáng Ma Giới đao (7/9) /9)",0.00001,{ 591 }},
				{"Mảnh Tứ Không Giáng Ma Giới đao (8/9) /9)",0.00001,{ 592 }},
				{"Mảnh Tứ Không Giáng Ma Giới đao (9/9) /9)",0.00001,{ 593 }},
				{"Mảnh Đại Nhãn Thần Chùy (1/9) /9)",0.000004,{ 594 }},
				{"Mảnh Đại Nhãn Thần Chùy (2/9) /9)",0.000004,{ 595 }},
				{"Mảnh Đại Nhãn Thần Chùy (3/9) /9)",0.000004,{ 596 }},
				{"Mảnh Đại Nhãn Thần Chùy (4/9) /9)",0.000004,{ 597 }},
				{"Mảnh Đại Nhãn Thần Chùy (5/9) /9)",0.000004,{ 598 }},
				{"Mảnh Đại Nhãn Thần Chùy (6/9) /9)",0.000004,{ 599 }},
				{"Mảnh Đại Nhãn Thần Chùy (7/9) /9)",0.000004,{ 600 }},
				{"Mảnh Đại Nhãn Thần Chùy (8/9) /9)",0.000004,{ 601 }},
				{"Mảnh Đại Nhãn Thần Chùy (9/9) /9)",0.000004,{ 602 }},
				{"Mảnh Bôn Lôi Toàn Long Thương (1/9) /9)",0.000004,{ 603 }},
				{"Mảnh Bôn Lôi Toàn Long Thương (2/9) /9)",0.000004,{ 604 }},
				{"Mảnh Bôn Lôi Toàn Long Thương (3/9) /9)",0.000004,{ 605 }},
				{"Mảnh Bôn Lôi Toàn Long Thương (4/9) /9)",0.000004,{ 606 }},
				{"Mảnh Bôn Lôi Toàn Long Thương (5/9) /9)",0.000004,{ 607 }},
				{"Mảnh Bôn Lôi Toàn Long Thương (6/9) /9)",0.000004,{ 608 }},
				{"Mảnh Bôn Lôi Toàn Long Thương (7/9) /9)",0.000004,{ 609 }},
				{"Mảnh Bôn Lôi Toàn Long Thương (8/9) /9)",0.000004,{ 610 }},
				{"Mảnh Bôn Lôi Toàn Long Thương (9/9) /9)",0.000004,{ 611 }},
				{"Mảnh Lượng Ngân Bảo Đao (1/9) /9)",0.00001,{ 612 }},
				{"Mảnh Lượng Ngân Bảo Đao (2/9) /9)",0.00001,{ 613 }},
				{"Mảnh Lượng Ngân Bảo Đao (3/9) /9)",0.00001,{ 614 }},
				{"Mảnh Lượng Ngân Bảo Đao (4/9) /9)",0.00001,{ 615 }},
				{"Mảnh Lượng Ngân Bảo Đao (5/9) /9)",0.00001,{ 616 }},
				{"Mảnh Lượng Ngân Bảo Đao (6/9) /9)",0.00001,{ 617 }},
				{"Mảnh Lượng Ngân Bảo Đao (7/9) /9)",0.00001,{ 618 }},
				{"Mảnh Lượng Ngân Bảo Đao (8/9) /9)",0.00001,{ 619 }},
				{"Mảnh Lượng Ngân Bảo Đao (9/9) /9)",0.00001,{ 620 }},
				{"Mảnh Vô Gian ỷ Thiên Kiếm (1/9) /9)",0.00001,{ 621 }},
				{"Mảnh Vô Gian ỷ Thiên Kiếm (2/9) /9)",0.00001,{ 622 }},
				{"Mảnh Vô Gian ỷ Thiên Kiếm (3/9) /9)",0.00001,{ 623 }},
				{"Mảnh Vô Gian ỷ Thiên Kiếm (4/9) /9)",0.00001,{ 624 }},
				{"Mảnh Vô Gian ỷ Thiên Kiếm (5/9) /9)",0.00001,{ 625 }},
				{"Mảnh Vô Gian ỷ Thiên Kiếm (6/9) /9)",0.00001,{ 626 }},
				{"Mảnh Vô Gian ỷ Thiên Kiếm (7/9) /9)",0.00001,{ 627 }},
				{"Mảnh Vô Gian ỷ Thiên Kiếm (8/9) /9)",0.00001,{ 628 }},
				{"Mảnh Vô Gian ỷ Thiên Kiếm (9/9) /9)",0.00001,{ 629 }},
				{"Mảnh Tê Hoàng Phụng Nghĩa Đao (1/9) /9)",0.00001,{ 630 }},
				{"Mảnh Tê Hoàng Phụng Nghĩa Đao (2/9) /9)",0.00001,{ 631 }},
				{"Mảnh Tê Hoàng Phụng Nghĩa Đao (3/9) /9)",0.00001,{ 632 }},
				{"Mảnh Tê Hoàng Phụng Nghĩa Đao (4/9) /9)",0.00001,{ 633 }},
				{"Mảnh Tê Hoàng Phụng Nghĩa Đao (5/9) /9)",0.00001,{ 634 }},
				{"Mảnh Tê Hoàng Phụng Nghĩa Đao (6/9) /9)",0.00001,{ 635 }},
				{"Mảnh Tê Hoàng Phụng Nghĩa Đao (7/9) /9)",0.00001,{ 636 }},
				{"Mảnh Tê Hoàng Phụng Nghĩa Đao (8/9) /9)",0.00001,{ 637 }},
				{"Mảnh Tê Hoàng Phụng Nghĩa Đao (9/9) /9)",0.00001,{ 638 }},
				{"Mảnh Bích Hải Uyên Ương Liên Hoàn đao (1/9) /9)",0.00001,{ 639 }},
				{"Mảnh Bích Hải Uyên Ương Liên Hoàn đao (2/9) /9)",0.00001,{ 640 }},
				{"Mảnh Bích Hải Uyên Ương Liên Hoàn đao (3/9) /9)",0.00001,{ 641 }},
				{"Mảnh Bích Hải Uyên Ương Liên Hoàn đao (4/9) /9)",0.00001,{ 642 }},
				{"Mảnh Bích Hải Uyên Ương Liên Hoàn đao (5/9) /9)",0.00001,{ 643 }},
				{"Mảnh Bích Hải Uyên Ương Liên Hoàn đao (6/9) /9)",0.00001,{ 644 }},
				{"Mảnh Bích Hải Uyên Ương Liên Hoàn đao (7/9) /9)",0.00001,{ 645 }},
				{"Mảnh Bích Hải Uyên Ương Liên Hoàn đao (8/9) /9)",0.00001,{ 646 }},
				{"Mảnh Bích Hải Uyên Ương Liên Hoàn đao (9/9) /9)",0.00001,{ 647 }},
				{"Mảnh Minh ảo Tà Sát Độc Nhận (1/9) /9)",0.00001,{ 648 }},
				{"Mảnh Minh ảo Tà Sát Độc Nhận (2/9) /9)",0.00001,{ 649 }},
				{"Mảnh Minh ảo Tà Sát Độc Nhận (3/9) /9)",0.00001,{ 650 }},
				{"Mảnh Minh ảo Tà Sát Độc Nhận (4/9) /9)",0.00001,{ 651 }},
				{"Mảnh Minh ảo Tà Sát Độc Nhận (5/9) /9)",0.00001,{ 652 }},
				{"Mảnh Minh ảo Tà Sát Độc Nhận (6/9) /9)",0.00001,{ 653 }},
				{"Mảnh Minh ảo Tà Sát Độc Nhận (7/9) /9)",0.00001,{ 654 }},
				{"Mảnh Minh ảo Tà Sát Độc Nhận (8/9) /9)",0.00001,{ 655 }},
				{"Mảnh Minh ảo Tà Sát Độc Nhận (9/9) /9)",0.00001,{ 656 }},
				{"Mảnh Hoa Vũ Mạn Thiên (1/9) /9)",0.00001,{ 657 }},
				{"Mảnh Hoa Vũ Mạn Thiên (2/9) /9)",0.00001,{ 658 }},
				{"Mảnh Hoa Vũ Mạn Thiên (3/9) /9)",0.00001,{ 659 }},
				{"Mảnh Hoa Vũ Mạn Thiên (4/9) /9)",0.00001,{ 660 }},
				{"Mảnh Hoa Vũ Mạn Thiên (5/9) /9)",0.00001,{ 661 }},
				{"Mảnh Hoa Vũ Mạn Thiên (6/9) /9)",0.00001,{ 662 }},
				{"Mảnh Hoa Vũ Mạn Thiên (7/9) /9)",0.00001,{ 663 }},
				{"Mảnh Hoa Vũ Mạn Thiên (8/9) /9)",0.00001,{ 664 }},
				{"Mảnh Hoa Vũ Mạn Thiên (9/9) /9)",0.00001,{ 665 }},
				{"Mảnh Phi Tinh Đoạt Hồn (1/9) /9)",0.00001,{ 666 }},
				{"Mảnh Phi Tinh Đoạt Hồn (2/9) /9)",0.00001,{ 667 }},
				{"Mảnh Phi Tinh Đoạt Hồn (3/9) /9)",0.00001,{ 668 }},
				{"Mảnh Phi Tinh Đoạt Hồn (4/9) /9)",0.00001,{ 669 }},
				{"Mảnh Phi Tinh Đoạt Hồn (5/9) /9)",0.00001,{ 670 }},
				{"Mảnh Phi Tinh Đoạt Hồn (6/9) /9)",0.00001,{ 671 }},
				{"Mảnh Phi Tinh Đoạt Hồn (7/9) /9)",0.00001,{ 672 }},
				{"Mảnh Phi Tinh Đoạt Hồn (8/9) /9)",0.00001,{ 673 }},
				{"Mảnh Phi Tinh Đoạt Hồn (9/9) /9)",0.00001,{ 674 }},
				{"Mảnh Lục Ngọc Trượng (1/9) /9)",0.00001,{ 675 }},
				{"Mảnh Lục Ngọc Trượng (2/9) /9)",0.00001,{ 676 }},
				{"Mảnh Lục Ngọc Trượng (3/9) /9)",0.00001,{ 677 }},
				{"Mảnh Lục Ngọc Trượng (4/9) /9)",0.00001,{ 678 }},
				{"Mảnh Lục Ngọc Trượng (5/9) /9)",0.00001,{ 679 }},
				{"Mảnh Lục Ngọc Trượng (6/9) /9)",0.00001,{ 680 }},
				{"Mảnh Lục Ngọc Trượng (7/9) /9)",0.00001,{ 681 }},
				{"Mảnh Lục Ngọc Trượng (8/9) /9)",0.00001,{ 682 }},
				{"Mảnh Lục Ngọc Trượng (9/9) /9)",0.00001,{ 683 }},
				{"Mảnh U Minh Thương (1/9) /9)",0.00001,{ 684 }},
				{"Mảnh U Minh Thương (2/9) /9)",0.00001,{ 685 }},
				{"Mảnh U Minh Thương (3/9) /9)",0.00001,{ 686 }},
				{"Mảnh U Minh Thương (4/9) /9)",0.00001,{ 687 }},
				{"Mảnh U Minh Thương (5/9) /9)",0.00001,{ 688 }},
				{"Mảnh U Minh Thương (6/9) /9)",0.00001,{ 689 }},
				{"Mảnh U Minh Thương (7/9) /9)",0.00001,{ 690 }},
				{"Mảnh U Minh Thương (8/9) /9)",0.00001,{ 691 }},
				{"Mảnh U Minh Thương (9/9) /9)",0.00001,{ 692 }},
				{"Mảnh Chân Vũ Kiếm (1/9) /9)",0.000004,{ 693 }},
				{"Mảnh Chân Vũ Kiếm (2/9) /9)",0.000004,{ 694 }},
				{"Mảnh Chân Vũ Kiếm (3/9) /9)",0.000004,{ 695 }},
				{"Mảnh Chân Vũ Kiếm (4/9) /9)",0.000004,{ 696 }},
				{"Mảnh Chân Vũ Kiếm (5/9) /9)",0.000004,{ 697 }},
				{"Mảnh Chân Vũ Kiếm (6/9) /9)",0.000004,{ 698 }},
				{"Mảnh Chân Vũ Kiếm (7/9) /9)",0.000004,{ 699 }},
				{"Mảnh Chân Vũ Kiếm (8/9) /9)",0.000004,{ 700 }},
				{"Mảnh Chân Vũ Kiếm (9/9) /9)",0.000004,{ 701 }},
				{"Mảnh Thiên Niên Hàn Thiết (1/9) /9)",0.00001,{ 702 }},
				{"Mảnh Thiên Niên Hàn Thiết (2/9) /9)",0.00001,{ 703 }},
				{"Mảnh Thiên Niên Hàn Thiết (3/9) /9)",0.00001,{ 704 }},
				{"Mảnh Thiên Niên Hàn Thiết (4/9) /9)",0.00001,{ 705 }},
				{"Mảnh Thiên Niên Hàn Thiết (5/9) /9)",0.00001,{ 706 }},
				{"Mảnh Thiên Niên Hàn Thiết (6/9) /9)",0.00001,{ 707 }},
				{"Mảnh Thiên Niên Hàn Thiết (7/9) /9)",0.00001,{ 708 }},
				{"Mảnh Thiên Niên Hàn Thiết (8/9) /9)",0.00001,{ 709 }},
				{"Mảnh Thiên Niên Hàn Thiết (9/9) /9)",0.00001,{ 710 }},
	}