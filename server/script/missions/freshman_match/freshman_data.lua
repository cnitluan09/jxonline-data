LEVELTOP10 = "\\data\\bestlevel.dat"
MISSIONID_OUTER = 18
MISSIONID_INNER = 19

FRAME2TIME = 18;	--18帧游戏时间相当于1秒钟

TITLETIME = 30 * 24 * 60 * 60 * 18

TRYOUT_TIMER_1 = 20 * FRAME2TIME; --20秒公布一下战况
TRYOUT_TIMER_2 = 3 * 60 * 60 * FRAME2TIME; --Ϊ4Сʱ
TIMERID_SMALL_OUTER = 33
TIMERID_TOTAL_OUTER = 34


MATCH_TIMER_1 = 10 * FRAME2TIME; --5秒公布一下战况
MATCH_TIMER_2 = 15 * 60 * FRAME2TIME; --为10分钟
TIMERID_SMALL_INNER = 35
TIMERID_TOTAL_INNER = 36


CP_ONEDAY_MAXROUND = floor(TRYOUT_TIMER_2  / (MATCH_TIMER_2 + 5 * 60 * FRAME2TIME))

FactionData = {
			{	"\\data\\shaolin_fresh.dat", "ShaoLin_Top5", "Thiếu Lâm"	},
			{	"\\data\\tianwang_fresh.dat", "TianWang_Top5", "Thiên Vương"	},
			{	"\\data\\tangmen_fresh.dat", "TangMen_Top5", "Đường Môn"	},
			{	"\\data\\wudu_fresh.dat", "Wudu_Top5", "Ngũ Độc"	},
			{	"\\data\\emei_fresh.dat", "EMei_Top5", "Nga Mi"	},
			{	"\\data\\cuiyan_fresh.dat", "CuiYan_Top5", "Thúy Yên"	},
			{	"\\data\\gaibang_fresh.dat", "GaiBang_Top5", "Cái Bang"	},
			{	"\\data\\tianren_fresh.dat", "TianRen_Top5", "Thiên Nhẫn"	},
			{	"\\data\\wudang_fresh.dat", "WuDang_Top5", "Võ Đang"	},
			{	"\\data\\kunlun_fresh.dat", "KunLun_Top5", "Côn Lôn"	}
		  }

FactionTitle = {
				"Thiếu Lâm kiệt xuất",
				"Thiên Vương kiệt xuất",
				"Đường Môn  kiệt xuất",
				"Ngũ Độc kiệt xuất",
				"Nga Mi  kiệt xuất",
				"Thúy Yên kiệt xuất",
				"Cái Bang kiệt xuất",
				"Thiên Nhẫn  kiệt xuất",
				"Võ Đang  kiệt xuất",
				"Côn Lôn  kiệt xuất"
				}
				
CP_MAPTAB = {
				{	396, 397, "Thiếu Lâm"	},
				{	398, 399, "Thiên Vương"	},
				{	400, 401, "Đường Môn"	},
			 	{	402, 403, "Ngũ Độc"	},
			 	{	404, 405, "Nga Mi"	},
			 	{	406, 407, "Thúy Yên"	},
			 	{	408, 409, "Cái Bang"	},
			 	{	410, 411, "Thiên Nhẫn"	},
			 	{	412, 413, "Võ Đang"	},
			 	{	414, 415, "Côn Lôn"	}
			 }

CP_TASKID_REGIST = 1095		--1：报过名；9：取消了预选赛资格
CP_TASKID_POINT = 1096		--记录预选赛得分
CP_TASKID_TITLE = 1097		--9：记录已取得决赛圈资格
CP_TASKID_BID = 1098		--
CP_TASKID_ENEMY = 1099		--预赛时对手的阵营号
CP_TASKID_ROUND = 1100		--参赛的次数
CP_TASKID_WIN = 1101		--赢的次数
CP_TASKID_LOSE = 1102		--输的次数；掉线判输，但无法记录
CP_TASKID_TIE = 1103		--平局的次数
CP_TASKID_FLAG = 1104		--正常退出赛场的标记，在下一入场时刷新
CP_TASKID_BACKCONT = 1105	--对于参与投标的玩家根据投标总金额，判断能取几次
CP_TASKID_LOGOUT = 1094		--为 0 时表明正常退出，为 1 时表示非正常退出（如当机、未保存数据、服务器原因）
CP_CASH = 100000
CP_MAXROUND = 40
CP_PLNUM_LIMT = 4
CP_MAPPOS_IN = {1508,3026}
CP_MAPPOS_OUT = {1472,3243}
CP_MAPPOS_PRE = {1596,2977}

CP_AWARD_ITEM = {
					{"Tử Thủy Tinh", {4, 239}, 2},
					{"Lam Thủy Tinh", {4, 238}, 2},
					{"Lục Thủy Tinh", {4, 240}, 2},
					{"Tinh Hồng Bảo Thạch", {4, 353}, 2},
					{"Huyền Tinh Khoáng Thạch cấp 4", {6, 1, 147, 4, 0, 0}, 200},
					{"Huyền Tinh Khoáng Thạch cấp 5", {6, 1, 147, 5, 0, 0}, 50},
					{"Huyền Tinh Khoáng Thạch cấp 6", {6, 1, 147, 6, 0, 0}, 1},
					{"Đại Phúc Duyên Lộ ", {6, 1, 124, 1, 0, 0}, 50},
					{"Trung  Phúc Duyên Lộ ", {6, 1, 123, 1, 0, 0}, 100},
					{"Tiểu Phúc Duyên Lộ ", {6, 1, 122, 1, 0, 0}, 200},
					{"Tiên Thảo Lộ ", {6, 1, 71, 1, 0, 0}, 1500},
					{"Thiên sơn  Bảo Lộ ", {6, 1, 72, 1, 0, 0}, 1991},
					{"Đại Bạch Câu hoàn", {6, 1, 130, 1, 0, 0}, 100},
					{"Hoa hồng", {6, 0, 20, 1, 0, 0}, 2000},
					{"Tâm Tâm Tương ánh phù ", {6, 1, 18, 1, 0, 0}, 2000},
					{"Lệnh bài Phong Lăng Độ", {4, 489}, 100},
					{"Pháo Hoa", {6, 0, 11, 1, 0, 0}, 1700},
				}

CP_FORBID_ITEM = {
					{	"Công Tốc hoàn", {6, 1, 218, 1, 0, 0}, 511	},
					{	"Bào Tốc hoàn", {6, 1, 219, 1, 0, 0}, 512	},
					{	"Phổ Phòng hoàn", {6, 1, 220, 1, 0, 0}, 513	},
					{	"Độc Phòng hoàn", {6, 1, 221, 1, 0, 0}, 514	},
					{	"Băng Phòng hoàn", {6, 1, 222, 1, 0, 0}, 515	},
					{	"Hỏa Phòng hoàn", {6, 1, 223, 1, 0, 0}, 516	},
					{	"Lôi Phòng hoàn", {6, 1, 224, 1, 0, 0}, 517	},
					{	"Giảm Thương hoàn", {6, 1, 225, 1, 0, 0}, 518	},
					{	"Giảm Hôn hoàn", {6, 1, 226, 1, 0, 0}, 519	},
					{	"Giảm Độc hoàn", {6, 1, 227, 1, 0, 0}, 520	},
					{	"Giảm Băng hoàn", {6, 1, 228, 1, 0, 0}, 521	},
					{	"Phổ Công hoàn", {6, 1, 229, 1, 0, 0}, 522	},
					{	"Độc Công hoàn", {6, 1, 230, 1, 0, 0}, 523	},
					{	"Băng Công hoàn", {6, 1, 231, 1, 0, 0}, 524	},
					{	"Hỏa Công hoàn", {6, 1, 232, 1, 0, 0}, 525	},
					{	"Lôi Công hoàn", {6, 1, 233, 1, 0, 0}, 526	},
					{	"Trường Mệnh hoàn", {6, 1, 234, 1, 0, 0}, 527	},
					{	"Trường Nội hoàn", {6, 1, 235, 1, 0, 0}, 528	},
					{	"Yên Hồng đan", {6, 1, 115, 1, 0, 0}, 450	},
					{	"Xá Lam đan", {6, 1, 116, 1, 0, 0}, 451	},
					{	"Nội Phổ hoàn", {6, 1, 117, 1, 0, 0}, 453	},
					{	"Nội Độc hoàn", {6, 1, 118, 1, 0, 0}, 454	},
					{	"Nội Băng hoàn", {6, 1, 119, 1, 0, 0}, 455	},
					{	"Nội Hỏa hoàn", {6, 1, 120, 1, 0, 0}, 456	},
					{	"Nội Lôi hoàn", {6, 1, 121, 1, 0, 0}, 457	},
					{	"Trường Mệnh hoàn", {6, 0, 1, 1, 0, 0}, 256	},
					{	"Gia Bào hoàn", {6, 0, 2, 1, 0, 0}, 257	},
					{	"Đại Lực hoàn", {6, 0, 3, 1, 0, 0}, 258	},
					{	"Cao Thiểm hoàn", {6, 0, 4, 1, 0, 0}, 259	},
					{	"Cao Trung hoàn", {6, 0, 5, 1, 0, 0}, 260	},
					{	"Phi Tốc hoàn", {6, 0, 6, 1, 0, 0}, 261	},
					{	"Băng Phòng hoàn", {6, 0, 7, 1, 0, 0}, 262	},
					{	"Lôi Phòng hoàn", {6, 0, 8, 1, 0, 0}, 263	},
					{	"Hỏa Phòng hoàn", {6, 0, 9, 1, 0, 0}, 264	},
					{	"Độc Phòng hoàn", {6, 0, 10, 1, 0, 0}, 265	},
					{	"Bánh chưng Hạt dẻ ", {6, 0, 60, 1, 0, 0}, 401	},
					{	"Bánh chưng Thịt heo", {6, 0, 61, 1, 0, 0}, 402	},
					{	"Bánh chưng Thịt bò ", {6, 0, 62, 1, 0, 0}, 403	},
					{	"Bách Quả Lộ ", {6, 1, 73, 1, 0, 0}, 442	},
					{	"Cát tường hồng bao", {6, 1, 19, 1, 0, 0}, 442	},
					{"Hoàng Kim Bảo rương",	{6,	1,	69,	1,	0,	0},	442}
				}

CP_TRAPIN = "\\settings\\maps\\championship\\linantoplace_trap.txt"
CP_TRAPOUT = ""
CP_MATCH_POS = "\\settings\\maps\\championship\\champion_gmpos.txt"
CP_TRAPIN_FILE = "\\script\\missions\\freshman_match\\trap\\trap_linantoplace.lua"
CP_TRAPOUT_FILE = "\\script\\missions\\freshman_match\\trap\\trap_placetolinan.lua"


CP_UPTO_TRYOUT = 5060120
CP_END_TRYOUT = 5061023