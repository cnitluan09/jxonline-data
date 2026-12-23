Include("\\script\\missions\\sevencity\\war.lua")
Include("\\script\\missions\\citywar_global\\infocenter_head.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\lib\\log.lua")
--VNG_TSK_AWARD_LIMIT_TIME = 2747
--VNG_TSK_EXP_LIMIT_TIME = 2743
tbVngLimitTime = {}

-- Include to call  ITEM_SetExpiredTime - Created by TinhPN - 20110425
IncludeLib("ITEM")
-- 攻城战礼包奖励
AWARD_BOX = {
	Name = "Công Thành Lễ Bao",
	ID = {6, 1, 2815, 1},
	RemoteCall = "Protocol:ReduceBox",
}

-- 混元灵露奖励
AWARD_DEW = {
	Name = "Hỗn Nguyên Linh Lộ",
	ID = {6, 1, 2312, 1},
	RemoteCall = "Protocol:ReduceDew",
}

AWARD_GUARD = {
	Name = "Vệ Trụ Lễ Bao",
	ID = {6, 1, 2814, 1},
	RemoteCall = "Protocol:ReduceGuardAward",
}

-- 查询奖励的状态表
QUERY_TABLE = {}

function main()
if ThatThanhDaiChien ~= 1 then
		return Talk(1, "", "<color=Orange>Công Thành Quan: <color>Thất thành đại chiến tạm đóng, các hạ hãy quay lại sau")	
	end
	Say("Đây là nơi nghị sự công thành chiến, ngươi đến có việc gì?",
		6,
		"Ta đến giao lệnh bài/GiveTiaoZhanLing",
		"Ta muốn xem số lượng khiêu chiến lệnh của bang/ViewTiaoZhanLing",
		"Báo danh tham gia thất thành đại chiến/dlg_signup",
		"Vào chiến trường thất thành đại chiến/dlg_enter",
		"Nhận phần thưởng thất thành đại chiến/dlg_query",
		"Không muốn gì cả /Cancel")
end

function dlg_signup()
	local state = BattleWorld.m_State
	if (state == STATE_INIT) then
		Say("Thất đại chiến vẫn chưa bắt đầu, xin hãy nhẫn nại chờ đợi.")
	elseif (state == STATE_CLOSESIGNUP) then
		Say("Thời gian báo danh thất thành đại chiến đã hết.")
	elseif (state == STATE_PREPARING) then
		Say("Thất thành đại chiến đã bắt đầu giai đoạn chuẩn bị, hiện tại không thể báo danh")
	elseif (state == STATE_STARTWAR) then
		Say("Thất thành đại chiến đã bắt đầu, không thể báo danh được.")
	elseif (state == STATE_CLOSEWAR) then
		Say("Thất thành đại chiến đã kết thúc")
	elseif (state == STATE_STARTSIGNUP) then
		Say("Thất thành đại chiến đang vào giai đoạn báo danh, chư vị bang chủ hãy đại diện bổn bang để báo danh tham gia, phí báo danh <color=red>2000 vạn ngân lượng<color> và<color=red> 2000 khiêu chiến lệnh<color>. \nBang hội chiếm thành không cần báo danh và có thể trực tiếp vào",
			2,
			"Ta muốn báo danh tham gia/action_signup",
			"Để ta suy nghĩ lại/Cancel")
	end
end

function dlg_enter()
	local state = BattleWorld.m_State
	if (state ~= STATE_PREPARING and state ~= STATE_STARTWAR) then
		Say("Hiện tại không thể tiến vào chiến trường, xin hãy đợi thông báo.")
	else
		local srcid = SubWorldIdx2ID(SubWorld)
		local dstid = BATTLE_LIST[srcid]
		if (not dstid) then
			WriteLog("[ERROR SEVENCITY]wrong entrance map: %d", srcid)
			Say("Ngươi đến từ đâu? Muốn đi đâu?")
		else
			Say("Chào mừng tham gia thất thành đại chiến.",
				2,
				format("Tiến vào %s/#action_enter(%d)", MAP_INFO[dstid].Name, dstid),
				"Tạm thời không tham gia/Cancel")
		end
	end
end

function dlg_query()
	--Change request 14/06/2011 - Modified by DinhHQ
	local nWeekDay = tonumber(GetLocalDate("%w"))
	local nHour = tonumber(GetLocalDate("%H%M"))
	if nWeekDay ~= 5  or nHour < 2145 or nHour > 2350 then
		Talk(1, "", "Thứ <color=red>6<color>, từ <color=red>21h45<color> đến <color=red>23h50<color> mới là thời gian nhận thưởng, xin đại hiệp hãy quay lại sau.")
		return
	end
	
	--Avoid dupe exp award - Modified by DinhHQ - 20110428
	local nTime = GetCurServerTime();
	local name = GetName()
	if tbVngLimitTime[name] then
		local nLastAwardTime = tbVngLimitTime[name]
		local nRestTime =(nTime - nLastAwardTime)
		if nRestTime < 60*2  then
			Talk(1, "", format("Mỗi lần nhận thưởng phải cách nhau <color=red>2<color> phút. Vị Đại hiệp này <color=red>%d<color> giây nữa hãy thử lại.", (60*2 - nRestTime)))
			return
		end	
	end	
	tbVngLimitTime[name] = nTime
	
	local state = BattleWorld.m_State
	if (state == STATE_PREPARING or state == STATE_STARTWAR) then
		Say("Xin hãy coi trọng việc chiến sự trước rồi mới nghĩ đến việc nhận phần thưởng")
	else
		-- 防止重复领奖
		if (QUERY_TABLE[name] ~= nil) then
			return
		end
		QUERY_TABLE[name] = PlayerIndex
		local buff = ObjBuffer:New()
		buff:Push(name)
		RemoteExecute(
			REMOTE_SCRIPT,
			"Protocol:QueryAward",
			buff.m_Handle,
			"process_award")
		buff:Destroy()
	end
end

function action_signup()
	local player = Player:New(PlayerIndex)
	local err = {}
	if (BattleWorld:Signup(player, err) == 0) then
		player:Say(err.Msg)
	end
	tbLog:PlayerActionLog("TinhNangKey","BaoDanhThatThanhDaiChien")
end

function action_enter(mapid)
	local player = Player:New(PlayerIndex)
	local err = {}
	if (BattleWorld:CheckPermission(mapid, player, err) == 0) then
		player:Say(err.Msg)
	else
		local field = BattleWorld:FindField(mapid)
		if (not field) then
			player:Say("Chưa từng nghe qua có nơi này")
			BattleWorld:Log(format("[ERROR SEVENCITY]field(%d) not found", mapid))
		elseif (field:Login(player) == 0) then
			BattleWorld:Log(format("[ERROR SEVENCITY]failed to login field(%d)", mapid))
		end
	end
end

function process_award(param, result)
	local buff = ObjBuffer:New(result)
	local name = buff:Pop()
	local info = buff:Pop()
	buff:Destroy()
	local nPlayerIndex = QUERY_TABLE[name]
	QUERY_TABLE[name] = nil
	if (nPlayerIndex ~= PlayerIndex) then
		return
	end
	local index = SearchPlayer(name)
	if (index <= 0) then
		return
	end
	local player = Player:New(index)
	if (not info or GetName() ~= name) then
		player:Say("Ngươi vẫn chưa có phần thưởng thất thành đại chiến")
		return
	end
	if (info.BoxCount == 0 and info.GuardAwardCount == 0 and info.ExpAward == 0) then
		player:Say("Ngươi đã nhận qua phần thưởng này rồi.")
		return
	end
	local caption = format("Ngươi còn có<color=red>%d<color> Công Thành Lễ Bao, <color=red>%d<color> Vệ Trụ Lễ Bao và <color=red>%d<color> phần thưởng kinh nghiệm chưa nhận.",
						info.BoxCount,
						info.GuardAwardCount,
						info.ExpAward)
	local options = {}
	if (info.BoxCount > 0) and (GetName() == GetTongMaster())  then
		tinsert(options, format("Ta muốn nhận Công Thành Lễ Bao/#action_awardbox(%d)", info.BoxCount))
	end
	if (info.GuardAwardCount > 0) then
		tinsert(options, format("Ta muốn nhận Vệ Trụ Lễ Bao/#action_guardaward(%d)", info.GuardAwardCount))
	end
	if (info.ExpAward > 0) then
		tinsert(options, format("Ta muốn nhận phần thưởng kinh nghiệm/#action_expaward(%d)", info.ExpAward))
	end
	tinsert(options, "Lúc khác nhận/Cancel")
	Say(caption, getn(options), options)
end

function action_expaward(exp)
	--Change request 14/06/2011 - Modified by DinhHQ
	local nWeekDay = tonumber(GetLocalDate("%w"))
	local nHour = tonumber(GetLocalDate("%H%M"))
	if nWeekDay ~= 5  or nHour < 2145 or nHour > 2350 then
		Talk(1, "", "Thứ <color=red>6<color>, từ <color=red>21h45<color> đến <color=red>23h50<color> mới là thời gian nhận thưởng, xin đại hiệp hãy quay lại sau.")
		return
	end
	StackExp(exp)
	local buff = ObjBuffer:New()
	buff:Push(GetName())
	RemoteExecute(REMOTE_SCRIPT, "Protocol:ClearExpAward", buff.m_Handle)
	buff:Destroy()
	tbLog:PlayerActionLog("SEVENCITY", "PhanThuongExp", exp)
end

function action_guardaward(count)
	action_awarditem(count, AWARD_GUARD)
end

function action_awardbox(count)
	if GetName() ~= GetTongMaster() then
		Talk(1, "", "Chỉ có bang chủ mới có quyền nhận thưởng")
		return
	end	
	action_awarditem(count, AWARD_BOX, 50)
end

function action_awarddew(count)
	action_awarditem(count, AWARD_DEW)
end

function action_awarditem(count, award, max_count)
--[DinhHQ]
--20110318:Fix bug nhận công thành chiến lễ bao	
	local nWeekDay = tonumber(GetLocalDate("%w"))
	local nHour = tonumber(GetLocalDate("%H%M"))
	if nWeekDay ~= 5  or nHour < 2145 or nHour > 2350 then
		Talk(1, "", "Thứ <color=red>6<color>, từ <color=red>21h45<color> đến <color=red>23h50<color> mới là thời gian nhận thưởng, xin đại hiệp hãy quay lại sau.")
		return
	end
	if (CalcFreeItemCellCount() < 60) then
		Say("Hành trang ít nhất phải có <color=red>60<color> ô trống mới nhận được phần thưởng.")
		return
	end
	local actual_count = 0
	for i = 1, count do
		-- add expired time to city and guard award item - Created by TinhPN - 20110421
		--if (AddItemIntoEquipmentBox(award.ID[1], award.ID[2], award.ID[3], award.ID[4], 0, 0) > 0) then
		local nItemIndex = AddItemIntoEquipmentBox(award.ID[1], award.ID[2], award.ID[3], award.ID[4], 0, 0)
		if (nItemIndex > 0) then
			-- add expired time to city and guard award item - Created by TinhPN - 20110421
			if (award.ID[3] == 2815 or award.ID[3] == 2814) then
				ITEM_SetExpiredTime(nItemIndex, 43200)
				SyncItem(nItemIndex)
			end	
			
			actual_count = actual_count + 1
		else
			break
		end
		-- 每次受奖帮主只能受到最多50【攻城礼包】
		if (max_count ~= nil and actual_count >= max_count) then
			break
		end
	end
	local buff = ObjBuffer:New()
	buff:Push(GetName())
	buff:Push(actual_count)
	RemoteExecute(REMOTE_SCRIPT, award.RemoteCall, buff.m_Handle)
	buff:Destroy()
	if (actual_count == count) then
		Say(format("Đây là <color=red>%d<color> <color=red>%s<color>, xin hãy nhận lấy.", count, award.Name))
	else
		Say(format("Đã nhận <color=red>%d<color> <color=red>%s<color>, xin hãy dọn dẹp hành lý để nhận số còn lại <color=red>%d<color> %s.",
			actual_count,
			award.Name,
			count - actual_count,
			award.Name))
	end
	--WriteLog(format("[SEVENCITY]%s take award: %s(%d)", GetName(), "Ten Bang: "..strTongName, "ID Bang: "..nTongID,award.Name, actual_count))
	tbLog:PlayerActionLog("SEVENCITY", "PhanThuongItem", award.Name, actual_count)
end

function add_dew(name, count)
	add_award("Protocol:AddDew", name, count)
end

function add_box(name, count)
	add_award("Protocol:AddBox", name, count)
end

function add_award(call, name, count)
	local buff = ObjBuffer:New()
	buff:Push(name)
	buff:Push(count)
	RemoteExecute(REMOTE_SCRIPT, call, buff.m_Handle)
	buff:Destroy()
end
