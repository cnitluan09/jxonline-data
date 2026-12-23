-- description	: 比赛定时器
-- author		: wangbin
-- datetime		: 2005-06-04
Include("\\script\\missions\\yandibaozang\\readymap\\include.lua")
Include("\\script\\missions\\yandibaozang\\include.lua")

-- 炎帝宝藏
-- by 小浪多多
-- 2007.10.24
-- 我..
-- 正在尝试着..
-- 寻找着属于我的天地..

function YDBZ_cancel_match()
	-- Msg2SubWorld(date("[%H:%M:%S]") .. "比赛取消！")
end

-- 开始比赛
function YDBZ_ready_start_match()
	-- 设置为比赛状态
	local oldworld = SubWorld
	SetMissionV(YDBZ_READY_STATE, 3);

	local player_count = GetMSPlayerCount(YDBZ_READY_MISSION);
	local teams_count = GetMissionV(YDBZ_READY_TEAM)
	if (player_count == 0 or teams_count < YDBZ_TEAM_START_LIMIT) then
		-- 取消比赛
		Msg2MSAll(YDBZ_READY_MISSION,"Do vì tổ đội không đủ, không thể mở bảo tàng Viêm Đế")
		YDBZ_cancel_match();
	else
		broadcast("Hoạt động bảo tàng Viêm Đế đã chính thức bắt đầu, các cao thủ đang trong trạng thái thi đấu");
		SubWorld = oldworld
		YDBZ_ready_start_missions(YDBZ_MAP_MAP, SubWorld,YDBZ_MISSION_MATCH,YDBZ_READY_MISSION);	
		
		-- 启动比赛结束定时器
--		YDBZ_start_close_timer();
		
		-- 通告
		SubWorld = oldworld
		

		-- 初始化变量
--		SetMissionV(VARV_NPC_BATCH, 1);	-- 怪的批次
--		SetMissionV(VARV_MISSION_RESULT, 0);
--		SetMissionV(VARV_PLAYER_USE_INDEX, 0);
--		SetMissionV(VARV_NPC_USE_INDEX, 0);
		
--		-- 保存玩家信息
--		save_player_info();
--    	
--		-- 清理地图
		SetMissionV(YDBZ_READY_STATE, 0);
		SetMissionV(YDBZ_READY_TEAM, 0);
		--YDBZ_ready_close_match()
--    	
--		-- 生成第1批怪
--		create_batch_npc(1);
	end
	
	-- 设置玩家数量
	--SetMissionV(VARV_PLAYER_COUNT, player_count);
	YDBZ_ready_close_match_timer()
	YDBZ_ready_close_match()
end
function YDBZ_ready_match()
	broadcast(format("Thời gian báo danh vượt ải bảo tàng viêm đế đã kết thúc, xin mời các võ lâm nhân sỹ hãy chuẩn bị lần cuối, còn %s bắt đầu.",YDBZ_READY_LIMIT_WAIT));
	Msg2MSAll(YDBZ_READY_MISSION,format("Thời gian báo danh bảo tàng Viêm Đế kết thúc, xin mời các vị võ lâm cao thủ chuẩn bị lần cuối. Còn <color=yellow>%s giây<color> bắt đầu tranh đoạt.",YDBZ_READY_LIMIT_WAIT))
	StartMissionTimer(YDBZ_READY_MISSION, YDBZ_READY_TIMER, YDBZ_READY_LIMIT_WAIT * 18);
	SetMissionV(YDBZ_READY_STATE, 2);
end

function YDBZ_ready_broad_talk()
	local broadstate = GetMissionV(YDBZ_READY_BROAD_STATE)
	local nlimittime = floor((YDBZ_READY_LIMIT_SIGNUP - (broadstate * YDBZ_READY_LIMIT_BROAD))/60)
	Msg2MSAll(YDBZ_READY_MISSION,format("Vượt ải bảo tàng viêm đế còn <color=yellow>%s phút<color> kết thúc thời gian báo danh, hãy nhanh nhanh báo danh.",nlimittime))
	SetMissionV(YDBZ_READY_BROAD_STATE,broadstate + 1)
end
-- 关闭比赛定时器
function YDBZ_ready_close_match_timer()
	StopMissionTimer(YDBZ_READY_MISSION, YDBZ_READY_TIMER);
end

function OnTimer()
	local state = GetMissionV(YDBZ_READY_STATE)
	local broadstate = GetMissionV(YDBZ_READY_BROAD_STATE)
	if state == 1 then
		-- 报名结束
		if ( broadstate * YDBZ_READY_LIMIT_BROAD ) >= YDBZ_READY_LIMIT_SIGNUP then
			YDBZ_ready_close_match_timer();
			-- 准备阶段
			YDBZ_ready_match();
			--print("报名结束")
		else
			YDBZ_ready_broad_talk()
		end
	elseif state == 2 then
		--print("准备结束")
		YDBZ_ready_close_match_timer();
		YDBZ_ready_start_match();
	end
--	start_board_timer();
end
