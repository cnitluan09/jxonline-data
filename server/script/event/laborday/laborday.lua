--5.1劳动节活动脚本
--By LiuKuo 2005.4.20
IncludeLib("NPCINFO")

BOSSLASTDATE = tonumber(date("%d")) --上一次黄金Boss被召唤的日期 只记录天
BOSSMAXCOUNT = 3	--每天单服可以召出的黄金Boss的最大数，每台gameserver的上限，共24个
BOSSNOWCOUNT = 0 --当前召唤的黄金Boss数

--以下地图禁用
ForbiddenMap = {44, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 326, 327, 328, 329, 330, 331, 334, 335, 337, 338, 339, 344, 345, 346, 347, 348, 349, 350, 351, 352, 353, 354, 355, 356, 357, 358, 359, 360, 361, 362, 363, 364, 365, 366, 367, 368, 369, 370, 371, 372, 373, 374}

--黄金Boss	{ID,Name,Series}
GoldenBoss = {{562, "Đạo Thanh Chân Nhân", 4},
			  {563, "Gia Luật Tị Ly", 3},
			  {564, "Hoàn Nhan Tuyết Y", 3},
			  {565, "Đoan Mộc Duệ ", 3},
			  {566, "Cổ Bách", 0},
			  {567, "Chung Linh Tú ", 2},
			  {568, "Hà Linh Phiêu", 2},
			  {582, "Lam Y Y", 1},
			  {583, "Mạnh Thương Lương", 3},
			  {739, "Vương Tá ", 0},
			  {740, "Huyền Giác Đại Sư ", 0},
			  {741, "Đường Bất Nhiễm", 1},
			  {742, "Bạch Doanh Doanh", 1},
			  {743, "Thanh Hiểu Sư Thái ", 2},
			  {744, "Yên Hiểu Trái", 2},
			  {745, "Hà Nhân Ngã ", 3},
			  {746, "Đơn Tư Nam", 4},
			  {747, "Tuyền Cơ Tử ", 4},
			  {748, "Hàn Mông", 1},
			  {751, "Đại Mã Hổ ", 0}}

--大马虎Boss {ID,Name,Series}
DamahuBoss = {{751, "Đại Mã Hổ ", 0},
			  {752, "Đại Mã Hổ ", 0},
			  {753, "Đại Mã Hổ ", 1},
			  {754, "Đại Mã Hổ ", 1},
			  {755, "Đại Mã Hổ ", 2},
			  {756, "Đại Mã Hổ ", 2},
			  {757, "Đại Mã Hổ ", 3},
			  {758, "Đại Mã Hổ ", 3},
			  {759, "Đại Mã Hổ ", 4},
			  {760, "Đại Mã Hổ ", 4}}
			  
--СBoss	{ID,Name}
NormalBoss = {{511, "Trương Tông Chính"},
			  {513, "Diệu Như "},
			  {523, "Liễu Thanh Thanh"},
			  {725, "Thủy tặc đầu lĩnh"}}
			  
--杀手任务Boss	{ID,Name,面具编号}
MiniBoss = {{851, "Bộ Hiêu Trần", 79},
			{852, "Kiều Đỉnh Thiên", 80},
			{853, "Điêu Dịch Đao", 81},
			{854, "Tây Môn Vô Giới", 82},
			{855, "Hậu  Khất Kiếm", 83},
			{856, "ứng  Tiêu Phong", 84},
			{857, "Viên Niệm Tịch", 85},
			{858, "Trử Thiên Mẫn", 86}}

--蓝怪npc	{ID,Name}	同一行不同的id对应不同等级蓝怪的droprate
GoldenNpc = {{859, 859, 859, 859, 860, 861, 862, 863, "Bạch hổ "},
			 {864, 864, 864, 864, 865, 866, 867, 868, "Hắc Diệp Hầu "},
			 {869, 869, 869, 869, 870, 871, 872, 873, "Sơn Tặc "},
			 {874, 874, 874, 874, 875, 876, 877, 878, "Thủy Tặc "},
			 {879, 879, 879, 879, 880, 881, 882, 883, "Phi Sa "},
			 {884, 884, 884, 884, 885, 886, 887, 888, "Lãnh Thương"},
			 {889, 889, 889, 889, 890, 891, 892, 893, "Ngân Nha "},
			 {894, 894, 894, 894, 895, 896, 897, 898, "Thừa Phong"},
			 {899, 899, 899, 899, 900, 901, 902, 903, "Mông Cổ Võ sĩ "},
			 {904, 904, 904, 904, 905, 906, 907, 908, "Sương Đao"}}
			 
--普通npc	{ID,Name}
NormalNpc = {{2, "Bạch hổ "},
			 {37, "Hắc Diệp Hầu "},
			 {169, "Sơn Tặc "},
			 {674, "Thủy Tặc "},
			 {703, "Phi Sa "},
			 {708, "Lãnh Thương"},
			 {589, "Ngân Nha "},
			 {713, "Thừa Phong"},
			 {673, "Mông Cổ Võ sĩ "},
			 {598, "Sương Đao"}}

function CallBoss( Level, Series )
	local W,X,Y = GetWorldPos();
	local nMapId = W;
	if ( GetFightState() == 0 ) then	--非战斗区禁用
		Msg2Player("Không ở trong trạng thái chiến đấu thì không thể sử dụng");
		return 1
	end
	for i = 249, 318 do	--洗髓岛山洞
		if ( i == nMapId ) then
			Msg2Player("Nơi đây không thể sử dụng vật phẩm này ");
			return 1
		end
	end	
	for i = 375, 415 do	--新增宋金战场地图 送信任务地图 比武大会地图
		if ( i == nMapId ) then
			Msg2Player("Nơi đây không thể sử dụng vật phẩm này ");
			return 1
		end
	end	
	for i = 1, getn( ForbiddenMap ) do		--特殊地图禁用
		if( ForbiddenMap[i] == nMapId ) then
			Msg2Player("Nơi đây không thể sử dụng vật phẩm này ");
			return 1
		end
	end
	local nNowDate = tonumber(date("%d"));
	
	if ( nNowDate == BOSSLASTDATE ) then	--如果上次召唤日期是当天的话
		if ( BOSSNOWCOUNT >= BOSSMAXCOUNT ) then	--大于召唤最大数则不能再召唤黄金Boss
			print("Số Boss Hoàng Kim bạn gọi đã quá giới hạn.")
			nBossRate =  random( 101, 10000);
		else
			nBossRate = random( 1, 10000);
		end
	else	--如果上次召唤日期与当前不是同一天
		BOSSLASTDATE = nNowDate;	--更新最近的日期
		BOSSNOWCOUNT = 0;	--当前召唤数置0
		nBossRate = random( 1, 10000);
	end
	
	if( Level < 90 ) then
		nBossRate =  random( 101, 10000);
	end
	
	if( nBossRate <= 100 ) then		--召唤黄金Boss
		local i = random( 1, getn(GoldenBoss));
		local GoldenBossId = GoldenBoss[i][1];
		local GoldenBossName = GoldenBoss[i][2];
		local GoldenBossSeries = GoldenBoss[i][3];
		if( GoldenBossId == 748 ) then	--韩蒙五行随机
			GoldenBossSeries = random( 0, 4);
		end
		if( GoldenBossId == 751 ) then	--随机大马虎
			i = random( 1, getn(DamahuBoss));
			GoldenBossId = DamahuBoss[i][1];
			GoldenBossName = DamahuBoss[i][2];
			GoldenBossSeries = DamahuBoss[i][3];
		end
		AddNpcEx( GoldenBossId, 95, GoldenBossSeries, SubWorldID2Idx(W), X * 32, (Y +  5)* 32, 1, GoldenBossName, 1 );
		BOSSNOWCOUNT = BOSSNOWCOUNT + 1;	--当前召唤的黄金Boss数加1
		WriteLog(date("%Y-%m-%d %H:%M:%S").." "..GetAccount()..", ["..GetName().."] gọi Boss Hoàng Kim:"..GoldenBossName);
		Msg2Player("Bạn gọi Boss Hoàng Kim:"..GoldenBossName);
	elseif ( nBossRate > 100 and nBossRate <= 300 ) then	--召唤小Boss
		local i = random( 1, getn(NormalBoss));
		local NormalBossId = NormalBoss[i][1];
		local NormalBossName = NormalBoss[i][2];
		AddNpcEx( NormalBossId, 95, Series, SubWorldID2Idx(W), X * 32, (Y +  5) * 32, 1, NormalBossName, 1 );
		WriteLog(date("%Y-%m-%d %H:%M:%S").." "..GetAccount()..", ["..GetName().."] Gọi một tiểu boss:"..NormalBossName);
		Msg2Player("Bạn gọi một tiểu Boss:"..NormalBossName);
	elseif ( nBossRate > 300 and nBossRate <= 3000 ) then	--召唤杀手Boss
		local i = floor( Level - 20 ) / 10 + 1;	--根据杀手锏的等级选择召唤的杀手Boss
		local MiniBossId = MiniBoss[i][1];
		local MiniBossName = MiniBoss[i][2];
		local MaskId = MiniBoss[i][3];
	 	AddNpcEx( MiniBossId, Level + 5, Series, SubWorldID2Idx(W), X * 32, (Y +  5) * 32, 1, MiniBossName, 1 );
	 	Msg2Player("Bạn gọi một Boss sát thủ:"..MiniBossName);
	 	AddItem( 0, 11, MaskId, 1, 0, 0 );	--根据召出的Boss给玩家一个面具
	 	Msg2Player("Bạn nhận được một Mặt nạ ");
	elseif ( nBossRate > 3000 and nBossRate <= 6000 ) then	--召唤蓝怪
		local i =  random( 1, getn(GoldenNpc));		--随机选一个蓝怪npc
		local j =  floor( Level - 20 ) / 10 + 1;	--根据杀手锏的等级取对应droprate的蓝怪
		local GoldenNpcId = GoldenNpc[i][j];
		local GoldenNpcName = GoldenNpc[i][9];
		NPCINFO_AddBlueNpc( Series, GoldenNpcId, Level, SubWorldID2Idx(W), X * 32, (Y +  5) * 32, 1, GoldenNpcName, 15 );	--增加蓝怪的脚本，最后一个数是蓝怪模版
		Msg2Player("Bạn gọi một boss xanh:"..GoldenNpcName);
	else	--召唤普通怪
		local i = random( 1, getn(NormalNpc));
		local NormalNpcId = NormalNpc[i][1];
		local NormalNpcName = NormalNpc[i][2];
		AddNpcEx( NormalNpcId, Level + 5, Series, SubWorldID2Idx(W), X* 32, (Y +  5) * 32, 1, NormalNpcName, 0 );
		AddNpcEx( NormalNpcId, Level + 5, Series, SubWorldID2Idx(W), X * 32, (Y -  5) * 32, 1, NormalNpcName, 0 );
		Msg2Player("Bạn chỉ có thể gọi một số quái thông thường ");
	end
	return 0	
end
