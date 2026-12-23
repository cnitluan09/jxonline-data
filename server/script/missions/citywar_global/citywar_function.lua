IncludeLib("LEAGUE")
IncludeLib("TITLE")
Include("\\script\\lib\\gb_modulefuncs.lua");
TASK_ACTIVE_TITLE = 1122
CW_TITLE_TIME = 7*24*60*60*18;
TB_CITYWAR_ARRANGE = {
				{3,4},--凤翔
				{1,2},--成都
				{2,3},--大理
				{5,6},--汴京
				{4,5},--襄阳
				{0,1},--扬州
				{6,0},--临安
			}
			
-----购买攻城战道具 start
function AskDeal()
	Say("Dụng cụ hỗ trợ công thành chiến cực kỳ hiệu dụng, chỉ có thể dùng Nguyên bảo để mua! Khách quan nếu bỏ lỡ không mua thì thật vô cùng đáng tiếc!", 4, 
	--"浑石裂/DealBuy", 
	"Nghiệt Long Xung Xa (Công thành - Công phá thành)/#DealBuy(1)", 
	"Vân Kỳ Binh phù (Thủ thành - Gọi NPC cầm cờ)/#DealBuy(2)", 
	"Ngoan Cổ Binh phù (Thủ thành - Gọi NPC đánh trống)/#DealBuy(3)", 
	"Không cần đâu/OnCancelBuy");
end;

function DealBuy(ItemID)
	if (ItemID == 0) then
		SetTaskTemp(15, 29);
	elseif (ItemID == 1) then
		SetTaskTemp(15, 30);
	elseif (ItemID == 2) then
		SetTaskTemp(15, 31);
	elseif (ItemID == 3) then
		SetTaskTemp(15, 32);
	else
		return
	end;
	Say("Do quá nhiều người mua! Khách quan chỉ có thể mua một lần mà thôi!Có đồng ý không?", 2, "Muốn/DoBuy", "ta nghĩ lại xem /OnCancelBuy");
end;

function DoBuy()
	TheItem = GetTaskTemp(15);
	if (TheItem >= 29 and TheItem <= 32) then
		if (GetItemCountEx(343) > 0) then
			DelItemEx(343);
			AddItem(6,1,TheItem,1,0,0);
			WriteLog(format("%s dùng kim nguyên bảo 343 để mua 1 đạo cụ công thành >> %s",GetName(),TheItem));
			Say("Khách quan thật biết xem hàng!", 0);
		else
			Say("Khách quan đang trêu chọc tiểu nhân hay thật sự không có Nguyên Bảo?", 0);
		end;
	end;
end;
function OnCancelBuy()
	Say("Chúc nghĩa sĩ kỳ khai đắc thắng, sớm ca khúc khải hoàn!", 0);
end;
-----购买攻城战道具 end

--获得到7天后 20:00分 的时间祯
function getUsedLine()
	local nh = tonumber(GetLocalDate("%H"));
	local nm = tonumber(GetLocalDate("%M"));
	return (CW_TITLE_TIME-((nh-20)*60+nm)*60*18);
end;

--获得当前报名攻城战的城市
--nSel=1,报名；nSel=2,攻城
function getSigningUpCity(nSel)
	local nWeek = tonumber(GetLocalDate("%w"));
	for i = 1, getn(TB_CITYWAR_ARRANGE)do
		if (TB_CITYWAR_ARRANGE[i][nSel] == nWeek) then
			return i;
		end;
	end;
end;

-- 检查领奖条件
function check_award_condition(city_index, show_talk)
	if (city_index == 0) then
		if (show_talk == 1) then
			Talk(1, "", "<#> Chỉ có bang phái chiếm được thành thị mới nhận được phần thưởng, hãy dẫn anh em của mình đi chiếm một thành nào đi!")
		end
		return 0
	end
	
	--local tong_master = GetTongMaster()
	--local player_name = GetName()
	--if (tong_master ~= player_name) then
--		if (show_talk == 1) then
	--		Talk(1, "", "<#>只有帮主才能领取帮会奖励，叫你们帮主来吧")
		--end
		--return 0
	--end
	
	local wday = tonumber(GetLocalDate("%w"))	-- 今天是星期几？
	local hour = tonumber(GetLocalDate("%H"))
	if (wday ~= 1 or hour < 9 or hour >= 20) then
		if (show_talk == 1) then
			Talk(1, "", "<#> Mỗi tuần từ 9:00~20:00 là thời gian lãnh thưởng, đến giờ đó tới đi")
		end
		return 0
	end

	local ndate = tonumber(GetLocalDate("%Y%m%d"))
	if (ndate == get_citybonus_task(city_index, CITYINFO_LEAGUETASK_BONUS)) then
		if (get_city_orecount(city_index) <= get_citybonus_task(city_index, CITYINFO_LEAGUETASK_COUNT)) then
			if (show_talk == 1) then
				Talk(1, "", "<#>Phần thưởng tuần này đã nhận hết, tuần sau hãy đến nhé.")
			end
			return 0
		end;
	else
		set_citybonus_task(city_index, CITYINFO_LEAGUETASK_BONUS, ndate);
		set_citybonus_task(city_index, CITYINFO_LEAGUETASK_COUNT, 0);
	end

	return 1
end

TSK_CITYTONG_DATE = 2518
-- 领取占城帮会奖励
function talk_citytong_award()
	local city_index = gettongownercity()
	-- if (check_award_condition(city_index, 1) == 1) then
		-- Say("<#>Phần thưởng bang chiếm thành. Thành viên bang chiếm thành có thể đi tìm Võ lâm truyền nhân để nhận phần thưởng huyền tinh cấp 5, mỗi người có thể nhận 1 viên. Giới hạn: Đô Thành (Lâm An và Biện Kinh) nhận 300 viên cấp 5, Thành Thị (những thành thị khác) nhận 200 viên huyền tinh cấp 5. Nếu sau 18h00 vẫn chưa nhận hết thì bang chủ trước 20h00 có thể nhận số còn lại.",
			-- 3,
			-- "<#>Ta muốn nhận huyền tinh khoáng thạch/#take_tong_award(1)",
			-- "<#>Ta là bang chủ, đến để nhận phần thưởng còn lại/take_tong_resaward",
			-- "<#> Tạm thời ta không lãnh đâu/nothing")
	-- end
end

-- 领取红包
function take_tong_award(count)
	-- 一个红包占一个格子
	if (CalcFreeItemCellCount() < count) then
		Talk(1, "", "<#> Hành trang của ngươi đã đầy, chỉnh lý lại xong mới đến lãnh thưởng.")
		return
	end
	
	local city_index = gettongownercity()
	if (check_award_condition(city_index, 0) == 0) then
		return
	end
	
	local nH = tonumber(GetLocalDate("%H"));
	if (nH >= 18) then
		Talk(1, "", "<#>Thời gian nhận thưởng của mỗi bang hội từ 9h00 đến 18h00, hãy đến đúng giờ này để nhận thưởng. Đối với phần thưởng chưa được nhận, hãy thông báo cho bang chủ đến nhận trước 20h00.");
		return 0;
	end;
	local today = tonumber(GetLocalDate("%Y%m%d"));
	local nMydate = GetTask(TSK_CITYTONG_DATE);
	-- if (nMydate ~= today) then
		-- AddItem(6,1,147,5,1,1);
		-- SetTask(TSK_CITYTONG_DATE, today);
		-- add_citybonus_task(city_index, CITYINFO_LEAGUETASK_COUNT, 1);
	-- local msg =	format("%s %s (%s) nhận %s huyền tinh cấp 5 từ Kim sơn chưởng môn nhân",GetLocalDate("[%y-%m-%d %H:%M] "),GetAccount(),GetName(),count)
		-- WriteLog(msg);
		-- Talk(1, "", "<#>Đây là phần thưởng của ngươi, hãy nhận lấy.")
	-- else
		-- Talk(1, "", "<#>Ngươi đã nhận phần thưởng tuần này rồi, đợi tuần sau nhé?");
	-- end
end

function take_tong_resaward()
	local city_index = gettongownercity()
	if (check_award_condition(city_index, 0) == 0) then
		return
	end
	
	local nH = tonumber(GetLocalDate("%H"));
	if (nH < 18 or nH >= 20) then
		Talk(1, "", "<#>Bang chủ vào mỗi thứ hai có thể đến nhận phần thưởng còn lại trước 18h00 đến 20h00, hãy đến đúng giờ để nhận.");
		return 0;
	end;
	
	if (GetName() ~= GetTongMaster()) then
		Talk(1, "", "<#>Chỉ có bang chủ mới có thể nhận phần thưởng bang hội còn lại. Hãy thông báo cho bang chủ quí bang đến đây nhận trước 20h00.");
		return 0;
	end;
	
	local nFreecell = CalcFreeItemCellCount();
	if (nFreecell < 20) then
		Talk(1, "", "<#>Hành trang không đủ chỗ trống, hãy sắp xếp lại hành trang.")
		return 0;
	end;
	
	local nCount = get_city_orecount(city_index) - get_citybonus_task(city_index, CITYINFO_LEAGUETASK_COUNT);
	
	-- for i = 1, nCount do
		-- AddItem(6,1,147,5,1,1);
	-- end;
	-- add_citybonus_task(city_index, CITYINFO_LEAGUETASK_COUNT, nCount);
	-- local msg =	format("%s %s (%s) nhận %s huyền tinh cấp 5 từ Kim sơn chưởng môn nhân",GetLocalDate("[%y-%m-%d %H:%M] "),GetAccount(),GetName(),count)
	-- WriteLog(msg);
	-- Say(format("Đây là phần thưởng của quí bang, %s viên huyền tinh còn lại!",nCount), 0);
end;

function get_city_orecount(cityid)
	if (cityid == 4 or cityid == 7) then
		return 300;
	else
		return 200;
	end;
end;
--------------------------------------------------------------------------------
--得到一个玩家所在帮会占领的城市,返回索引值
function gettongownercity()
	--得到玩家帮会名称
	local strTongName = GetTongName()
	if (strTongName == nil or strTongName == "") then
		return 0
	end

	--分别得到七大城市的帮会名称与玩家帮会名称对比
	local strCityTongName

	for nCityID=1, 7 do
		strCityTongName = GetCityOwner(nCityID)
		if (strCityTongName ~= "" and strCityTongName == strTongName) then 
			return nCityID
		end
	end
	
	--表示玩家所在的帮会没有占领城市
	return 0
end

--如果为nil或0，返回1，否则返回0
function FALSE(nValue)
	if (nValue == nil or nValue == 0 or nValue == "") then
		return 1
	else
		return nil
	end
end

LEAGUETYPE_CITYWAR_SIGN = 508;
LEAGUETYPE_CITYWAR_FIRST = 509;
function checkCityWarLeague()
	for i = 1, 7 do
		local szLg = cityid_to_lgname(i);
		local nlid = LG_GetLeagueObj(LEAGUETYPE_CITYWAR_SIGN, szLg);
		if (FALSE(nlid)) then
			local nNewLeagueID = LG_CreateLeagueObj()	--生成社团数据对象(返回对象ID)
			LG_SetLeagueInfo(nNewLeagueID, LEAGUETYPE_CITYWAR_SIGN, szLg)	--设置社团信息(类型、名称)
			local ret = LG_ApplyAddLeague(nNewLeagueID, "", "");
			LG_FreeLeagueObj(nNewLeagueID);
		end;
		
		nlid = LG_GetLeagueObj(LEAGUETYPE_CITYWAR_FIRST, szLg);
		if (FALSE(nlid)) then
			local nNewLeagueID = LG_CreateLeagueObj()	--生成社团数据对象(返回对象ID)
			LG_SetLeagueInfo(nNewLeagueID, LEAGUETYPE_CITYWAR_FIRST, szLg)	--设置社团信息(类型、名称)
			local ret = LG_ApplyAddLeague(nNewLeagueID, "", "");
			LG_FreeLeagueObj(nNewLeagueID);
		end;
	end;
end;

function cityid_to_lgname(nCityID)
	return GetCityAreaName(nCityID);
end;

--仅在一台服务器上执行即可
--所以，判断有华山的地图

--Relay执行设置 攻城方
function citywar_appointchallenger(szCityName, szTongName)
	if (SubWorldID2Idx(2) >= 0 and not FALSE(szCityName) and not FALSE(szTongName)) then
		AppointChallenger(szCityName, szTongName)
	end;
end;

--Relay执行设置 城主
function citywar_appointviceroy(szCityName, szTongName)
	if (SubWorldID2Idx(2) >= 0 and not FALSE(szCityName) and not FALSE(szTongName)) then
		AppointViceroy(szCityName, szTongName)
	end;
end;
