--用户选择离线托管时的脚本
--2004.11.24
Include("\\script\\global\\baijuwanhead.lua");
Include("\\script\\global\\judgeoffline_limit.lua");		-- 2006年10月30日加入限制在所有城市车夫旁和天王帮托管的脚本  by peres
Include("\\script\\item\\ib\\zimudai.lua");
Include("\\script\\lib\\player.lua")
Include("\\script\\trip\\define.lua")

arraymap = 
	{
		["1"] = "Phượng Tường",
		["11"] = "Thành Đô",
		["37"] = "Biện Kinh",
		["80"] = "Dương Châu",
		["78"] = "Tương Dương",
		["162"] = "Đại Lý",
		["176"] = "Lâm An",
		["20"] = "Giang Tân Thôn",
		["53"] = "Ba Lăng huyện",
		["54"] = "Nam Nhạc trấn",
		["99"] = "Vĩnh Lạc trấn",
		["100"] = "Chu Tiên trấn",
		["101"] = "Đạo Hương thôn",
		["121"] = "Long Môn trấn",
		["153"] = "Thạch Cổ trấn",
		["174"] = "Long Tuyền thôn",
		["13"] = "Nga Mi",
		["25"] = "Đường Môn",
		["49"] = "Thiên Nhẫn",
--		["59"] = "天王",
		["81"] = "Võ Đang",
		["103"] = "Thiếu Lâm",
		["115"] = "Cái Bang",
		["131"] = "Côn Lôn",
		["154"] = "Thúy Yên",
		["183"] = "Ngũ Độc",
--		["208"]	= "大牢",	--by 子非鱼 2007/11/13 禁止大牢托管
		-- LLG_ALLINONE_TODO_20070802
		["235"] = "Đào Hoa đảo (1) ",
		["236"] = "Đào Hoa đảo (2) ",
		["237"] = "Đào Hoa đảo (3) ",
		["238"] = "Đào Hoa đảo (4) ",
		["239"] = "Đào Hoa đảo (5) ",
		["240"] = "Đào Hoa đảo (6) ",
		["241"] = "Đào Hoa đảo (7) ",
		["835"] = "Vô Danh Cốc (1)",
		["836"] = "Vô Danh Cốc (2)",
		["837"] = "Vô Danh Cốc (3)",
		["838"] = "Vô Danh Cốc (4)",
		["839"] = "Vô Danh Cốc (5)",
		["840"] = "Vô Danh Cốc (6)",
		["586"] = "Khu vực bang hội chung",
		["587"] = "Khu vực bang - Thành Đô",
		["588"] = "Khu vực bang - Đại Lý",
		["589"] = "Khu vực bang - Phượng Tường",
		["590"] = "Khu vực bang - Lâm An",
		["591"] = "Khu vực bang - Tương Dương",
		["593"] = "Khu vực bang - Dương Châu",
		["594"] = "Khu vực bang - Biện Kinh",
		["595"] = "Khu vực bang hội chung",
		["596"] = "Khu vực bang hội chung",
		["597"] = "Khu vực bang hội chung",
	};

function judgeoffline(player_count, offline_count)
		
	-- szHour = date("%H");
	-- nHour = tonumber(szHour);
	
	-- sparetime = GetTask(AEXP_TASKID);	
	-- if (nHour >= AEXP_INVALIDTIMEBEGIN and nHour < AEXP_INVALIDTIMEEND) then 
	-- 		Say("<#>你在<color=red>"..AEXP_INVALIDTIMEBEGIN..":00<color>-<color=red>"..AEXP_INVALIDTIMEEND..":00<color>时间段内选择离线托管，可以继续摆摊交易，但是不会获得经验值，不会自动领取福缘。这个时间段系统不会扣除你的离线托管时间，而你的可进行游戏时间则会继续计算。", 2, "你确定要进入离线托管吗?/judgecontion", "暂时不要了。/donothing");
	-- 		return 5
	-- else
	--     judgecontion();
	-- end 	
	judgecontion();
	
	return 0
end

function judgecontion()
	--nmapsize = getn(arraymap);
	--blnin = 0;
	--for i=1,nmapsize do
		--if(arraymap[i] == mapid) then
			--blnin = 1;
			--break;
		--end
	--end

	--如果到达这一步那么成功开始离线托管
	local tbSpareTime = {};
										--特效大白驹丸	普通大白驹丸	白驹丸
	local tbAexpTask = {AEXP_TIANXING_TIME_TASKID,AEXP_SPECIAL_TIME_TASKID,AEXP_TASKID, AEXP_SMALL_TIME_TASKID,
											--特效技能大白驹丸	技能大白驹丸	技能白驹丸
												AEXP_SPECIAL_SKILL_TASKID, AEXP_SKILL_TIME_TASKID, AEXP_SMALL_SKILL_TASKID};
	local btime = 0;
	for i = 1, getn(tbAexpTask) do
		tbSpareTime[i] = {};
		tbSpareTime[i][1] = GetTask(tbAexpTask[i]);
		tbSpareTime[i][2], tbSpareTime[i][3] = getFrame2MinAndSec(tbSpareTime[i][1]);	--给用户提示显示到分钟
		if (tbSpareTime[i][1] >= FRAME2TIME * 60 and btime ~= 1) then
			btime = 1;
		end;
	end;
	
	
	if (btime == 1 and IsCharged() == 1) then
		local nSkillExpID = GetTask(AEXP_SKILL_ID_TASKID);
		local szSkillExpName = "";
		if (nSkillExpID ~= 0) then
			szSkillExpName = "<color=yellow>"..GetSkillName(nSkillExpID).."<color>";
		else
			szSkillExpName = "<color=blue>Chưa chọn kỹ năng<color>";
		end
		
		local szmsg = format("Thời gian ủy thác rời mạng còn: Thiên tinh bạch câu hoàn <color=red>%d<color>tiếng <color=red>%d<color> phút"..
	"<enter>Đại Bạch Cầu Hoàn Đặc Biệt<color=red>%d<color>giờ<color=red>%d<color>phút"..
	"<enter>Đại Bạch Cầu Hoàn ủy thác<color=red>%d<color>giờ<color=red>%d<color>phút"..
	"<enter>Bạch Cầu Hoàn ủy thác<color=red>%d<color>giờ<color=red>%d<color>phút"..
	"<enter>Độ thuần thục kỹ năng(%s): Đai Bạch Cầu Hoàn kỹ năng đặc hiệu<color=red>%d<color>giờ<color=red>%d<color>phút"..
	"<enter>Đại Bạch Cầu Hoàn Kỹ Năng<color=red>%d<color>giờ<color=red>%d<color>phút"..
	"<enter>Bach Cầu Hoàn Kỹ Năng<color=red>%d<color>giờ<color=red>%d<color>phút"..
	"<enter>Khi ủy thác nếu như có hiệu quả cuả Thiên Tinh Bạch Cầu Hoàn, ưu tiên hiệu quả của loại Bạch cầu Hoàn này và kinh nghiệm và sẽ trừ đi thời gian hiệu quả tương ứng.", 
					tbSpareTime[1][2],tbSpareTime[1][3],
					tbSpareTime[2][2],tbSpareTime[2][3],
					tbSpareTime[3][2],tbSpareTime[3][3],
					tbSpareTime[4][2],tbSpareTime[4][3],
					szSkillExpName, tbSpareTime[5][2],tbSpareTime[5][3],
					tbSpareTime[6][2],tbSpareTime[6][3],
					tbSpareTime[7][2],tbSpareTime[7][3]);
		local szSay =
		{	"Bắt đầu rời mạng vẫn tăng kinh nghiệm/beginoffline",
			"Chọn kỹ năng rời mạng vẫn tăng kinh nghiệm/#selectofflineskill('judgecontion')",
			"Bắt đầu ủy thác trên mạng/begin_onlinecommission",
			"Dừng ủy thác trên mạng/end_onlinecommission",
			"Rời mạng nhận thưởng/offlineaward",
			"Để ta suy nghĩ lại/donothing"
		};
		Describe(szmsg, getn(szSay), szSay[1], szSay[2], szSay[3], szSay[4], szSay[5], szSay[6]);
	else
		if (IsCharged() ~= 1) then
			Talk(1, "", "<#>Vì ngươi không phải là tài khoản nạp thẻ, cho nên không thể sử dụng tính năng rời mạng ủy thác, xin hãy nạp thẻ rồi sau đó sử dụng tính năng này nhé.");
			return
		end;
		--beginoffline();
		--用户剩余的时间
		Say("<#>Thời gian còn lại ủy thác kinh nghiệm Bạch Cầu Hoàn của bạn là<color=red>0<color>phút. Ngươi có thể sử dụng Đại Bạch Cầu Hoàn Đặc Biệt hoặc là Đại Bạch Cầu Hoàn để tăng thời gian ủy thác của mình. <enter>hoặc là chọn<color=yellow> ủy thác rời mạng miễn phí<color>, cái này chỉ có thể nhận được một chút ít kinh nghiệm.",
			3,
			"ủy thác miễn phí/beginoffline",
			"Rời mạng nhận thưởng/offlineaward",
			"Để ta suy nghĩ lại/donothing");
	end
end

-- 开始在线托管
function begin_onlinecommission()
	local bRet = check_if_can_offline()
	if bRet then
		return bRet
	end
	
	--判断用户剩余的时间
	local sparetime = getsparetime();
	if (sparetime <= 0) then
		Say("<#>Thời gian ủy thác kinh nghiệm của ngươi còn lại là 0 phút, hoặc chưa lựa chọn rời mạng ủy thác kỹ năng, xin hãy xác nhận lại rồi sử dụng tính năng này nhé.", 0);
		return 3
	end

	if (GetOnlineCommissionStatus() ~= 0) then
		Msg2Player("<#>Hiện tại ngươi đã ủy thác trên mạng rồi")
	else
		Msg2Player("Bạn đã trong trạng thái ủy thác trên mạng")
		SetOnlineCommissionStatus(1)
		WriteLog(format("[OfflineLive]\t%s\tAccount:%s\tName:%s\tbegin_onlinecommission, last online time:%s",
						GetLocalDate("%Y-%m-%d %X"), GetAccount(), GetName(), getBaiJutimeinfo()));
		--EnableClientInput(0)
	end
end

-- 结束在线托管
function end_onlinecommission()
	if (GetOnlineCommissionStatus() == 0) then
		Msg2Player("<#>Hiện tại ngươi không ủy thác trên mạng")
	else
		SetOnlineCommissionStatus(0)
		--EnableClientInput(1)
		Msg2Player("<#>Ngươi đã hủy ủy thác trên mạng")
		WriteLog(format("[OfflineLive]\t%s\tAccount:%s\tName:%s\tend_onlinecommission, last online time:%s",
							GetLocalDate("%Y-%m-%d %X"), GetAccount(), GetName(), getBaiJutimeinfo()));
	end
end

function check_if_can_offline()
	
	local nTripMode = GetTripMode()
	if nTripMode == TRIP_MODE_SERVER then
		Talk(1, "", "Xin đại hiệp lượng thứ không thể sử dụng tình năng ủy thác tại server công cộng")
		return 1
	end
	--首先判断用户所在的区域
	mapid = SubWorldIdx2MapCopy(SubWorld);
	strmapid = ""..mapid.."";
	--没有在当前地图上
	if (arraymap[strmapid] == nil) then
		Say("<#>Ngươi không thể thực hiện tính năng ủy thác tại khu vực này, xin hãy đến một khu vực tương ứng ( bao gồm tất cả các thành thị thôn trấn ) thực hiện ủy thác rời mạng.", 0);
		return 1
	end
	
	-- 判断是否在某些限制区域，比如说车夫、天王帮等
	if offlineCheckPermitRegion()~=1 then
		Say("<#>Để đừng làm cản trở những bước đường giang hồ hành hiệp của các anh hùng hào kiệt, tốt nhất ngươi nên tránh xa những nơi như <color=yellow> Xa Phu, Dược Điếm,Tiệm Tạp Hóa hoặc là những con đường nhỏ <color> để mà rời mạng ủy thác nhé!", 0);
		return 1;
	end;
	
	--判断用户的战斗状态
	if (GetFightState() ~= 0) then 
		Say("<#>Hiện tại ngươi đang trong trạng thái chiến đấu, không thể đi vào trạng thái rời mạng ủy thác được, xin hãy trở lại trạng thái phi chiến đấu sau đó hãy tiến hành rời mạng ủy thác nhé.", 0);
		return 2
	end
	
	--判断用户剩余的时间
--	local sparetime = getsparetime();
--	if (sparetime <= 0) then
--		Say("<#>你剩余的离线托管经验时间为0分钟，或者并未选择离线托管的技能，请重新确认后再使用该功能。", 0);
--		return 3
--	end
	
	-- 当一台服务器的人数超过800人，则不允许玩家在这台服务器内进行离线托管
	player_count = GetPlayerCount();
	local nmax_count_limit = AEXP_OFFLINE_PLAYERCOUNT_LIMIT;
	if (mapid >= 835 and mapid <= 840) then
		nmax_count_limit = AEXP_OFFLINE_PLAYERCOUNT_SPECIAL;--750
	end;
	if (player_count > nmax_count_limit) then
		Say("<#>Hiện tại chỗ này người thật là đông đúc, hay là ngươi đến chỗ khác như các thôn trấn hay các môn phái rồi tiến hành ủy thác nhé.",0);
		return 4
	end
	
	
end

function beginoffline()	
	local bRet = check_if_can_offline()
	if bRet then
		return bRet
	end
	-- 判断是否在在线托管
	if (GetOnlineCommissionStatus() ~= 0) then
		Say("<#>Xin hãy tạm ngưng ủy thác trên mạng rồi sau đó tiến hành ủy thác rời mạng.", 0)
		return 1
	end
	-- 开始离线挂机
	OfflineLive(PlayerIndex);
end

--什么都不做的函数，可能多个地方调用到，修改得时候请注意
function donothing()
	
end

TASKID_OFFLINELIVE_EXP = {
	AEXP_SMALL_TIME_TASKID,
	AEXP_TASKID,
	AEXP_SPECIAL_TIME_TASKID,
	AEXP_TIANXING_TIME_TASKID
}

TASKID_OFFLINELIVE_SKILL = {
	AEXP_SMALL_SKILL_TASKID,
	AEXP_SKILL_TIME_TASKID,
	AEXP_SPECIAL_SKILL_TASKID
}

function getsparetime()
	--判断用户剩余的时间
	local nLeftTime = 0
	for i = 1, getn(TASKID_OFFLINELIVE_EXP) do
		nLeftTime = nLeftTime + GetTask(TASKID_OFFLINELIVE_EXP[i])
	end
	if (GetTask(AEXP_SKILL_ID_TASKID) ~= 0) then
		local nTime = 0
		for i = 1, getn(TASKID_OFFLINELIVE_SKILL) do
			nTime = nTime + GetTask(TASKID_OFFLINELIVE_SKILL[i])
		end
		if (nLeftTime < nTime) then
			nLeftTime = nTime
		end
	end
	return nLeftTime
end

-- 选择离线托管技能
function selectofflineskill()
	local aryExpSkill = getexpskill();
	local nExpSkillCount = getn(aryExpSkill);
	local aryszExpSkill = {};
	local szSayCmd = "Xin lựa chọn chức năng ủy thác:";
	for i = 1, nExpSkillCount do
		aryszExpSkill[i] = format("%s/#onSetUpgradeSkill(%d)",aryExpSkill[i][2],aryExpSkill[i][1]);
	end
	tinsert(aryszExpSkill, "Trở lại/judgecontion")
	Say(szSayCmd, getn(aryszExpSkill), aryszExpSkill);
end

-- 设置离线托管技能
function onSetUpgradeSkill(nUpgradeSkillID)
	SetTask(AEXP_SKILL_ID_TASKID, nUpgradeSkillID);
	judgecontion();
end

function offlineaward()
	local player = Player:New(PlayerIndex)
	DynamicExecute(
		"\\script\\global\\offlineaward.lua",
		"dlg_offlineaward",
		player)
end
