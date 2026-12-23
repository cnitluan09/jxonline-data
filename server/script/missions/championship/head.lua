IncludeLib("FILESYS")
IncludeLib("RELAYLADDER")
IncludeLib("TITLE")
IncludeLib("ITEM")

BID_DATA = "\\data\\tongbid.dat"
LEVELTOP10 = "\\data\\bestlevel.dat"
LEADER_MEMBER = "\\data\\leadmember.dat"
BID_LEADER = "\\data\\bidleader.dat"

TITLETIME = 30 * 24 * 60 * 60 * 18
FRAME2TIME = 18
TRYOUT_TIMER_1 = 20 * FRAME2TIME; --20秒公布一下战况
TRYOUT_TIMER_2 = 4 * 60 * 60 * FRAME2TIME; --Ϊ4Сʱ

MATCH_TIMER_1 = 10 * FRAME2TIME; --5秒公布一下战况
MATCH_TIMER_2 = 10 * 60 * FRAME2TIME; --为10分钟

CP_ONEDAY_MAXROUND = floor(TRYOUT_TIMER_2  / (MATCH_TIMER_2 + 5 * 60 * FRAME2TIME))

Faction = {
			{"\\data\\shaolin_top5.dat", "ShaoLin_Top5", "Thiếu Lâm"},
			{"\\data\\tianwang_top5.dat", "TianWang_Top5", "Thiên Vương"},
			{"\\data\\tangmen_top5.dat", "TangMen_Top5", "Đường Môn"},
			{"\\data\\wudu_top5.dat", "Wudu_Top5", "Ngũ Độc"},
			{"\\data\\emei_top5.dat", "EMei_Top5", "Nga Mi"},
			{"\\data\\cuiyan_top5.dat", "CuiYan_Top5", "Thúy Yên"},
			{"\\data\\gaibang_top5.dat", "GaiBang_Top5", "Cái Bang"},
			{"\\data\\tianren_top5.dat", "TianRen_Top5", "Thiên Nhẫn"},
			{"\\data\\wudang_top5.dat", "WuDang_Top5", "Võ Đang"},
			{"\\data\\kunlun_top5.dat", "KunLun_Top5", "Côn Lôn"}
		  }
FactionTitle = {
				"Võ Lâm Đại hội Thiếu Lâm cao thủ ",
				"Võ Lâm Đại hội Thiên Vương cao thủ ",
				"Võ Lâm Đại hội Đường Môn cao thủ ",
				"Võ Lâm Đại hội Ngũ Độc cao thủ ",
				"Võ Lâm Đại hội Nga Mi cao thủ ",
				"Võ Lâm Đại hội Thúy Yên cao thủ ",
				"Võ Lâm Đại hội Cái Bang cao thủ ",
				"Võ Lâm Đại hội Thiên Nhẫn  cao thủ ",
				"Võ Lâm Đại hội Võ Đang cao thủ ",
				"Võ Lâm Đại hội Côn Lôn cao thủ ",
				}
CP_TASKID_REGIST = 1083		--1：报过名；9：取消了预选赛资格
CP_TASKID_POINT = 1084		--记录预选赛得分
CP_TASKID_TITLE = 1085		--9：记录已取得决赛圈资格
CP_TASKID_BID = 1086		--
CP_TASKID_ENEMY = 1087		--预赛时对手的阵营号
CP_TASKID_ROUND = 1088		--参赛的次数
CP_TASKID_WIN = 1089		--赢的次数
CP_TASKID_LOSE = 1090		--输的次数；掉线判输，但无法记录
CP_TASKID_TIE = 1091		--平局的次数
CP_TASKID_FLAG = 1092		--正常退出赛场的标记，在下一入场时刷新
CP_TASKID_BACKCONT = 1093	--对于参与投标的玩家根据投标总金额，判断能取几次
CP_TASKID_LOGOUT = 1094		--为 0 时表明正常退出，为 1 时表示非正常退出（如当机、未保存数据、服务器原因）
CP_CASH = 100000
CP_MAXROUND = 30
CP_PLNUM_LIMT = 10
CP_PLNUM_LIMT_ESPECIAL = 4	--五毒、唐门、昆仑人数限制 至少4人
CP_MAPPOS_IN = {1508,3026}
CP_MAPPOS_OUT = {1472,3243}
CP_MAPPOS_PRE = {1596,2977}
CP_MAPTAB = {
				{396, 397, "Thiếu Lâm"},
				{398, 399, "Thiên Vương"},
				{400, 401, "Đường Môn"},
			 	{402, 403, "Ngũ Độc"},
			 	{404, 405, "Nga Mi"},
			 	{406, 407, "Thúy Yên"},
			 	{408, 409, "Cái Bang"},
			 	{410, 411, "Thiên Nhẫn"},
			 	{412, 413, "Võ Đang"},
			 	{414, 415, "Côn Lôn"}
			 }
			 
CP_AWARD_ITEM = {
					{"Tử Thủy Tinh", {4, 239}, 10},
					{"Lam Thủy Tinh", {4, 238}, 10},
					{"Lục Thủy Tinh", {4, 240}, 10},
					{"Tinh Hồng Bảo Thạch", {4, 353}, 10},
					{"Huyền Tinh Khoáng Thạch cấp 4", {6, 1, 147, 4, 0, 0}, 5},
					{"Huyền Tinh Khoáng Thạch cấp 5", {6, 1, 147, 5, 0, 0}, 100},
					{"Huyền Tinh Khoáng Thạch cấp 6", {6, 1, 147, 6, 0, 0}, 300},
					{"Đại Phúc Duyên Lộ ", {6, 1, 124, 1, 0, 0}, 100},
					{"Trung  Phúc Duyên Lộ ", {6, 1, 123, 1, 0, 0}, 200},
					{"Tiểu Phúc Duyên Lộ ", {6, 1, 122, 1, 0, 0}, 400},
					{"Tiên Thảo Lộ ", {6, 1, 71, 1, 0, 0}, 1000},
					{"Thiên sơn  Bảo Lộ ", {6, 1, 72, 1, 0, 0}, 1125},
					{"Đại Bạch Câu hoàn", {6, 1, 130, 1, 0, 0}, 200},
					{"Hoa hồng", {6, 0, 20, 1, 0, 0}, 1700},
					{"Tâm Tâm Tương ánh phù ", {6, 1, 18, 1, 0, 0}, 1700},
					{"Lệnh bài Phong Lăng Độ", {4, 489}, 300},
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
CP_TRAPIN_FILE = "\\script\\missions\\championship\\trap\\trap_linantoplace.lua"
CP_TRAPOUT_FILE = "\\script\\missions\\championship\\trap\\trap_placetolinan.lua"
CP_BEGIN_BID_DATE = 5051200
CP_END_BID_DATE = 5051412
CP_UPTO_TRYOUT = 5051620
CP_END_TRYOUT = 5052224

CP_HELP_TRYOUT = {
					"<color=yellow>Trận dự tuyển Đại hội Võ lâm kiệt xuất<color>, chọn ra <color=yellow>5 hạng đầu<color> trong thập đại môn phái ở mỗi khu vực tham gia trận dự tuyển tuyển thủ của 'Đại hội Võ Lâm toàn khu vực'. Trận dự tuyển bắt đầu từ 16/5 đến 22/5 kết thúc. Mở từ 20:00 đến 24:00 mỗi ngày; thời gian báo danh 5 phút; thời gian thi đấu 10 phút.",
					"Sau khi trận dự tuyển bắt đầu, người chơi nhỏ hơn cấp 90 có thể báo danh thi đấu trong Đầu trường Đại hội Võ lâm.Người chơi mới tham gia thi đấu cần nộp 10 vạn lượng phí báo danh. Mỗi người chơi đã báo danh có thể thi đấu nhiều nhất"..CP_MAXROUND.." trận. Nếu bạn không hài lòng với thành tích của nhân vật này, có thể xóa bỏ tư cách thi đấu của nhân vật, nhưng nhận vật đã bị xóa bỏ tư cách thi đấu không thể tiếp tục báo danh thi đấu nữa.",
					"Trận dự tuyển dựa trên hệ thống điểm tích lũy để chọn ra 5 hạng đầu. Người chơi khi thi đấu "..CP_MAXROUND.."trong đấu trường,  thắng 1 trận được 3 điểm, hòa 1 trận được 1 điểm, bại 1 trận không được điểm. Đến ngày 23/5, hệ thống sẽ chọn ra 5 người chơi có số điểm tích phân cao nhất ở mỗi môn phái, nhận được tư cách tham gia 'Đại hội Võ Lâm toàn khu vực'",
					"Mỗi người chơi tham gia báo danh trong quá trình tham gia nhận được giải thưởng nhất định. Mỗi lần tham gia 1 vòng sẽ đoạt được giải thưởng nhất định, ngoài ra người chơi còn nhận được những vật phẩm như: Pháo hoa, Huyền Tinh Khoáng Thạch, Phúc Duyên lộ, Tiên Thảo Lộ, Thủy Tinh) "
				}
				
CP_HELP_BID = {
				"<color=yellow>Tranh Tổng Lãnh đội đội của khu vực này<color>, nhất thiết là Bang chủ mới có thể đến chỗ của ta tham gia tranh chức lãnh đạo đội nhóm của toàn Server. Tiền đấu giá mỗi lần ít nhất là 100 vạn lượng, mỗi lần lấy đơn vị 100 vạn lượng để tăng thêm. Thời gian đấu giá bắt đầu từ 12/05/2005 đến 12 h ngày 14/05 kết thúc.",
				"Bang chủ tham gia đấu giá xem người có tiền đấu giá cao nhất (Không công bố số tiền cụ thể) và tự biết số tiền đấu giá của mình. Đến 12h ngày 14/5, Bang chủ đưa mức đấu giá cao nhất trở thành Tổng Lãnh đội của khu vực này và nhận được tư cách phán quyết thi đấu với danh hiệu là Tổng Lãnh đội. Cạnh tranh thất bại cần đến chỗ ta nhận lại tiền đấu giá. Mỗi lần lãnh nhiều nhất 50 vạn lượng, đảm bảo người chơi luôn có đủ tiền.",
				"Tổng Lãnh đội có thể phân phát 29 tấm Võ lâm quyết đấu lệnh bài cho người chơi khác tại Quan viên Võ lâm kiệt xuất. Người chơi đã có được tư cách ở vòng chung kết không thể nhận tư cách nữa."
				}

CP_HELP_FINAL = "<color=yellow>Võ Lâm đại hội<color>, do 90 người ở mỗi khu vực làm thành 1 nhóm tham gia Võ lâm đại hội toàn khu vực. Trong đó, 10 người là Thập đại cao thủ của khu vực; 50 người là 5 hạng đầu trong Thập đại môn phái; 30 người còn lại sẽ bầu ra 1 người làm Tổng Lãnh đội. Tổng Lãnh đội có quyền quyết định ai trong số 29 người còn lại có tư cách thi đấu vòng chung kết"

function transtoplace()
Say("Trận dự tuyển Đại hội Võ lâm kiệt xuất đã kết thúc tốt đẹp. Hiện tại có thể đến Quan viên Võ lâm kiệt xuất xem kết quả thi đấu và nhận danh hiệu tương ứng. Vui lòng chờ đợi Võ lâm đại hội bắt đầu.", 0)
do return end
	if (GetLevel() < 90) then
		Say("Bạn phải đạt được cấp 90 trở lên mới có thể xâm nhập đấu trường Võ lâm đại hội, hãy tiếp tục luyện thêm!", 0)
		return
	end
	if (GetLastFactionNumber() == -1) then
		Say("Võ Lâm Minh Chủ có lệnh: Chỉ có người của Thập đại phái được tham gia Đại hội võ lâm, ngươi không môn không phái không thể tham gia. Sau khi gia nhập Thập đại phái mới được tham gia thi đấu!", 0)
		return
	elseif(nt_gettask(CP_TASKID_REGIST) ~= CP_UPTO_TRYOUT) then
		Msg2Player("Bạn chưa báo danh! Hãy đến Quan viên Võ lâm kiệt xuất báo danh tham gia trận dự tuyển!")
		NewWorld(176, 1444, 3256)
	else
		if(GetLastFactionNumber() == 0) then
			NewWorld(CP_MAPTAB[1][1], CP_MAPPOS_IN[1], CP_MAPPOS_IN[2])--少林
		elseif (GetLastFactionNumber() == 1) then
			NewWorld(CP_MAPTAB[2][1], CP_MAPPOS_IN[1], CP_MAPPOS_IN[2])--天王
		elseif (GetLastFactionNumber() == 2) then
			NewWorld(CP_MAPTAB[3][1], CP_MAPPOS_IN[1], CP_MAPPOS_IN[2])--唐门
		elseif (GetLastFactionNumber() == 3) then
			NewWorld(CP_MAPTAB[4][1], CP_MAPPOS_IN[1], CP_MAPPOS_IN[2])--五毒
		elseif (GetLastFactionNumber() == 4) then
			NewWorld(CP_MAPTAB[5][1], CP_MAPPOS_IN[1], CP_MAPPOS_IN[2])--峨嵋
		elseif (GetLastFactionNumber() == 5) then
			NewWorld(CP_MAPTAB[6][1], CP_MAPPOS_IN[1], CP_MAPPOS_IN[2])--翠烟
		elseif (GetLastFactionNumber() == 6) then
			NewWorld(CP_MAPTAB[7][1], CP_MAPPOS_IN[1], CP_MAPPOS_IN[2])--丐帮
		elseif (GetLastFactionNumber() == 7) then
			NewWorld(CP_MAPTAB[8][1], CP_MAPPOS_IN[1], CP_MAPPOS_IN[2])--天忍
		elseif (GetLastFactionNumber() == 8) then
			NewWorld(CP_MAPTAB[9][1], CP_MAPPOS_IN[1], CP_MAPPOS_IN[2])--武当
		elseif (GetLastFactionNumber() == 9) then
			NewWorld(CP_MAPTAB[10][1], CP_MAPPOS_IN[1], CP_MAPPOS_IN[2])--昆仑
		end
		Talk(1, "", "Bạn đã vào đấu trường Võ lâm đại hội, hãy đến viên quan đấu trường (189, 188) , (191, 190) , (185, 187) xin tham gia thi đấu vòng này!")
	end
end

function checkmap(flag)
	local mapid = SubWorldIdx2ID(SubWorld)
	local ladder = 0
	if (mapid == 397 or mapid == 396) then
		mapname = "Thiếu Lâm"
		ladder = 10120
	elseif (mapid == 399 or mapid == 398) then
		mapname = "Thiên Vương"
		ladder = 10121
	elseif (mapid == 401 or mapid == 400) then
		mapname = "Đường Môn"
		ladder = 10122
	elseif (mapid == 403 or mapid == 402) then
		mapname = "Ngũ Độc"
		ladder = 10123
	elseif (mapid == 405 or mapid == 404) then
		mapname = "Nga Mi"
		ladder = 10124
	elseif (mapid == 407 or mapid == 406) then
		mapname = "Thúy Yên"
		ladder = 10125
	elseif (mapid == 409 or mapid == 408) then
		mapname = "Cái Bang"
		ladder = 10126
	elseif (mapid == 411 or mapid == 410) then
		mapname = "Thiên Nhẫn"
		ladder = 10127
	elseif (mapid == 413 or mapid == 412) then
		mapname = "Võ Đang"
		ladder = 10128
	elseif (mapid == 415 or mapid == 414) then
		mapname = "Côn Lôn"
		ladder = 10129
	end
	if (flag == 1) then
		return mapname
	elseif(flag == 2) then
		return ladder
	end
end

function help_bid()
	Talk(1, "help_bid_2", CP_HELP_BID[1])
end

function help_bid_2()
	Talk(2, "", CP_HELP_BID[2], CP_HELP_BID[3])
end
function help_tryout()
	Talk(2, "help_tryout_2", CP_HELP_TRYOUT[1], CP_HELP_TRYOUT[2])
end;

function help_tryout_2()
	Talk(2, "", CP_HELP_TRYOUT[3], CP_HELP_TRYOUT[4])
end

function help_final()
	Talk(1, "", CP_HELP_FINAL)
end

function help_championship()
	Say("Bạn muốn nhận được giúp đỡ của bên nào?", 4, "Tranh chấp Tổng Lĩnh đội của khu vực/help_bid", "trận dự tuyển Đại hội Võ lâm kiệt xuất/help_tryout", "Võ Lâm đại hội/help_final", "Cái này ta hiểu rồi!/OnCancel")
end

function validateDate(startt,endt)
	local now = tonumber(date("%y%m%d%H"))
	if(now >= startt and now < endt) then
		return 1
	end
	return nil
end

function AddAword(level, fac, result)
	local awardpro = {}
	if (level >120) then
		level = 120
	end
	aword = (700 + floor((level * 4 - 350) / 5) * 100) * 60 * fac
	AddOwnExp(aword)
	if( result == 0 )then
		return
	end
	for i = 1, getn(CP_AWARD_ITEM) do
		awardpro[i] = CP_AWARD_ITEM[i][3]
	end
	numth = randByProbability(awardpro)
	if (getn(CP_AWARD_ITEM[numth][2]) == 6 ) then
		AddItem(CP_AWARD_ITEM[numth][2][1], CP_AWARD_ITEM[numth][2][2], CP_AWARD_ITEM[numth][2][3], CP_AWARD_ITEM[numth][2][4], CP_AWARD_ITEM[numth][2][5], CP_AWARD_ITEM[numth][2][6])
	else
		AddEventItem(CP_AWARD_ITEM[numth][2][2])
	end
	Msg2Player("Bạn nhận được một"..CP_AWARD_ITEM[numth][1])
end

function randByProbability(aryProbability)
	local nRandNum;
	local nSum = 0;
	local nArgCount = getn( aryProbability );
	for i = 1, nArgCount do
		nSum = nSum + aryProbability[i];
	end
	nRandNum = mod( random( nSum ) + random( 1009 ), nSum ) + 1;
	for i = nArgCount, 1, -1 do
		nSum = nSum - aryProbability[i];
		if( nRandNum > nSum ) then
			return i;
		end
	end
end

-- 设置任务状态
function nt_settask(nTaskID, nTaskValue)
	SetTask(nTaskID, nTaskValue)
	SyncTaskValue(nTaskID) -- 同步到客户端
end

-- 获取任务状态
function nt_gettask(nTaskID)
	return GetTask(nTaskID)
end


------------------------------------------------------------------------------------------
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
	return TabFile_GetRowCount(mapfile) - 1
end;

function GetTabFileData(mapfile, row, col)
	if (TabFile_Load(mapfile, mapfile) == 0) then
		print("Load TabFile Error!"..mapfile)
		return 0
	else
		return tonumber(TabFile_GetCell(mapfile, row + 1, col))
	end
end
------------------------------------------------------------------------------------
-- 打开一个文件
function biwu_loadfile(filename)
	if (IniFile_Load(filename, filename) == 0) then
		File_Create(filename)
	end
end

--获得文件中的szSection的key的值
function biwu_getdata(filename, szsect, szkey)
	return IniFile_GetData(filename, szsect, szkey)
end

--设置文件中的szSection的key值为szValue
function biwu_setdata(filename, szsect, szkey, szvalue)
	IniFile_SetData(filename, szsect, szkey, szvalue)	
end

function biwu_save(filename)
	IniFile_Save(filename, filename)
end

------------------------------------------------------------------------------------
function Sort_Point(array)
	local orgindex = PlayerIndex
	local point_1 = 0
	local point_2 = 0
	local wincount_1 = 0
	local wincount_2 = 0
	local winrate_1 = 0
	local winrate_2 = 0
	for i = 1, getn(array) do
		for j = getn(array), 2, -1 do
			PlayerIndex = array[j]
			point_1 = nt_gettask(CP_TASKID_ROUND)
			wincount_1 = nt_gettask(CP_TASKID_WIN)
			if (point_1 == 0 or wincount_1 == 0) then
				winrate_1 = 0
			else
				winrate_1 = wincount_1/point_1
			end
			
			PlayerIndex = array[j - 1]
			point_2 = nt_gettask(CP_TASKID_ROUND)
			wincount_2 = nt_gettask(CP_TASKID_WIN)
			if (point_2 == 0 or wincount_2 == 0) then
				winrate_2 = 0
			else
				winrate_2 = wincount_2/point_2
			end
			
			if (winrate_1 > winrate_2) then
				a = array[j]
				array[j] = array[j - 1]
				array[j - 1] = a
			end
		end
	end
	PlayerIndex = orgindex
	return array
end

function OnCancel()
end