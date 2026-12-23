
--zero 20070712 召唤boss

IncludeLib("NPCINFO")
IncludeLib("TASKSYS");
Include("\\script\\global\\forbidmap.lua");


--以下地图禁用
ForbiddenMap = {44, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 326, 327, 328, 329, 330, 331, 334, 335, 337, 338, 339, 344, 345, 346, 347, 348, 349, 350, 351, 352, 353, 354, 355, 356, 357, 358, 359, 360, 361, 362, 363, 364, 365, 366, 367, 368, 369, 370, 371, 372, 373, 374}

--Boss	{ID,Name,Level,Series}
mengjiangBoss ={{562, "Vô Danh Đạo Nhân",95,4},--1 ểủÅặ
	{565, "Vô Danh Lão Nhân",95,3},--2
	{741, "Vô Danh Sát Thủ",95,1},--3
	{744, "Vô Danh Mỹ Nhân",95,2},--4
	{1284, "Kim Quang Tướng Quân",95,-1},--5 ẵðÅặ
	{511, "Trương Tông Chính",95,4},--6 ềứÅặ
	{513, "Diệu Như ",95,2},--7
	{523, "Liễu Thanh Thanh",95,1},--8
	{725,"Thủy tặc đầu lĩnh",85,-1},--9 ÍưÅặ
	{851, "Bộ Hiêu Trần",20,-1},--10 ềễẽÂấầÄắÅặ
	{852, "Kiều Đỉnh Thiên",30,-1},--11
	{853, "Điêu Dịch Đao",40,-1},--12
	{854, "Tây Môn Vô Giới",50,-1},--13
	{855, "Hậu  Khất Kiếm",60,-1},--14
	{856, "ứng  Tiêu Phong",70,-1},--15
	{857, "Viên Niệm Tịch",80,-1},--16
	{858, "Trử Thiên Mẫn",90,-1}--17
}

function CallBoss( lingpai  )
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
	
	if (CheckAllMaps(nMapId) == 1) then
		Msg2Player("Triệu hồi lệnh bài không thể sử dụng tại khu vực đặc thù này.");
		return 1
	end;
	if(lingpai == 1) then -- 木牌
		i = random(10,17);	
		summonBoss(i);
		WriteLog(format("[Triệu hồi mãnh tướng]\t%s\tAccount:%s\tName:%s\t%s sử dụng thành công",
			GetLocalDate("%Y-%m-%d %H:%M:%S"),
			GetAccount(),
			GetName(),
			"Mộc Bài"));
	 elseif(lingpai == 2 ) then--铜牌
		summonBoss(9)
		WriteLog(format("[Triệu hồi mãnh tướng]\t%s\tAccount:%s\tName:%s\t%s sử dụng thành công",
			GetLocalDate("%Y-%m-%d %H:%M:%S"),
			GetAccount(),
			GetName(),
			"Đồng Bài"));
	elseif(lingpai == 3 ) then --银牌
		i= random(6,8);
		summonBoss(i);
		WriteLog(format("[Triệu hồi mãnh tướng]\t%s\tAccount:%s\tName:%s\t%s sử dụng thành công",
			GetLocalDate("%Y-%m-%d %H:%M:%S"),
			GetAccount(),
			GetName(),
			"Ngân Bài"));
	elseif(lingpai == 4) then --金牌
		summonBoss(5);
		WriteLog(format("[Triệu hồi mãnh tướng]\t%s\tAccount:%s\tName:%s\t%s sử dụng thành công",
			GetLocalDate("%Y-%m-%d %H:%M:%S"),
			GetAccount(),
			GetName(),
			"Kim Bài"));
	elseif(lingpai == 5) then --玉牌
		if( CalcFreeItemCellCount() < 10) then
			Say("Hành trang đã đầy! Hãy sắp xếp lại hành trang để có tối thiểu 10 ô trống.",0);
			return 1;
		end
		local equit_index=random(159,167);--随机定国安邦
		--AddGoldItem(0,equit_index);
		for i=1,5 do
			summonBoss(i);
		end
		Msg2SubWorld(format("Người chơi %s tại %s(%d,%d) đã sử dụng %s, làm cho Kim Quang Tướng Quân xuất hiện.",GetName(),SubWorldName(SubWorld),floor(X/8),floor((Y+5)/16),"Ngọc Bài"));
		WriteLog(format("[Triệu hồi mãnh tướng]\t%s\tAccount:%s\tName:%s\t%s sử dụng thành công",
			GetLocalDate("%Y-%m-%d %H:%M:%S"),
			GetAccount(),
			GetName(),
			"Ngọc Bài"));
	end
	return 0;
end
function summonBoss(mengjiang_index)
	local W,X,Y = GetWorldPos();
	BossId = mengjiangBoss[mengjiang_index][1];
	BossName = mengjiangBoss[mengjiang_index][2];
	BossLevel = mengjiangBoss[mengjiang_index][3];
	BossSeries = mengjiangBoss[mengjiang_index][4];
	if(BossSeries == -1) then BossSeries = random(0,4) end;
	AddNpcEx( BossId,BossLevel ,BossSeries, SubWorldID2Idx(W), X * 32, (Y +  5) * 32, 1,BossName, 1 );
	Msg2Player(format("Bạn đã triệu hồi được %s",BossName));
end
