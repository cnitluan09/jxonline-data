-- 炎帝宝藏
-- by 小浪多多
-- 2007.10.24
-- 我..
-- 正在尝试着..
-- 寻找着属于我的天地..

Include("\\script\\missions\\yandibaozang\\readymap\\include.lua")
Include("\\script\\missions\\yandibaozang\\include.lua")


-- 启动比赛开始定时器
function YDBZ_ready_match_timer()
	-- 5分钟后启动比赛任务
	StartMissionTimer(YDBZ_READY_MISSION, YDBZ_READY_TIMER, YDBZ_READY_LIMIT_BROAD * 18);
	SetMissionV(YDBZ_READY_BROAD_STATE,1)
end

-- 开始报名
function YDBZ_ready_signup()
	-- 设置为报名状态
	SetMissionV(YDBZ_READY_STATE, 1);
	SetMissionV(YDBZ_READY_TEAM, 0);
	SetMissionV(YDBZ_READY_TEAM_MAX,0)
	local nKey = tonumber(GetLocalDate("%y%m%d%H%M"))
	SetMissionV(YDBZ_MISSION_KEY,nKey)
end

function InitMission()
	print("yandibaozang..initmission")
	StopMissionTimer(YDBZ_READY_MISSION,YDBZ_READY_TIMER)
	YDBZ_ready_signup();
	YDBZ_ready_match_timer();
end

function EndMission()
	SetMissionV(YDBZ_READY_STATE, 0);
	SetMissionV(YDBZ_READY_TEAM, 0);
	for i=1,GetMissionV(YDBZ_READY_TEAM_MAX) do
		SetMissionS(i,"")
	end
	SetMissionV(YDBZ_READY_TEAM_MAX,0)
	YDBZ_ready_close_match();
end

function OnLeave(index)
		--print("player leave!!")
		local oldplayindex = PlayerIndex
		PlayerIndex = index
		local oldworld = SubWorld
		local world = GetMissionV(YDBZ_READY_SIGNUP_WORLD);
		local pos_x = GetMissionV(YDBZ_READY_SIGNUP_POSX);
		local pos_y = GetMissionV(YDBZ_READY_SIGNUP_POSY); 
		local pyname = GetName()
		local nteams = GetTask(YDBZ_TEAMS_TASKID)
		local nteamsum = GetMSPlayerCount(YDBZ_READY_MISSION,nteams)
		local idx = 0
		local pidx,nj
		--print(nteamsum)
		local szteamname = GetMissionS(nteams)
		if nteamsum < YDBZ_TEAM_COUNT_LIMIT and GetMissionV(YDBZ_READY_STATE) ~= 3 and GetTaskTemp(200) == 1   then
			local tbplayer = {}
			for nj = 1, 10 do
				idx , pidx = GetNextPlayer(YDBZ_READY_MISSION, idx,nteams );
				if (pidx > 0) then
						tbplayer[getn(tbplayer)+1] = pidx
				end
				
				if (idx == 0) then
					break;
				end;
			end
			for nj = 1 , getn(tbplayer) do
						PlayerIndex = tbplayer[nj]
						YDBZ_restore(PlayerIndex,YDBZ_READY_MISSION,nteams)
						NewWorld(world, pos_x, pos_y);
						Msg2Player(format("Do vì <color=yellow>%s<color> rời khỏi cửa ra vào bảo tàng viêm đế, tổ đội có số người ít hơn %s người, sẽ không thể nào tham gia hoạt động và sẽ đẩy ra khỏi nơi này",pyname,YDBZ_TEAM_COUNT_LIMIT))
			end
			PlayerIndex = index	
			SetMissionV(YDBZ_READY_TEAM,GetMissionV(YDBZ_READY_TEAM)-1)
			Msg2MSAll(YDBZ_READY_MISSION,format("Đội <color=blue>%s<color> rời khỏi cửa vào bảo tàng Viêm Đế",szteamname))

		else
			local szstr = format("Người chơi của tổ đội<color=yellow>%s<color> rời khỏi cửa vào bảo tàng Viêm Đế",GetName())
			Msg2MSGroup(YDBZ_READY_MISSION,szstr,nteams)
			--NewWorld(world, pos_x, pos_y);
			Msg2Player(szstr)
			YDBZ_restore(index,YDBZ_READY_MISSION,nteams)
		end
		PlayerIndex = oldplayindex
		SubWorld = oldworld
end

