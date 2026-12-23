-- 炎帝宝藏
-- by 小浪多多
-- 2007.10.24
-- 我..
-- 正在尝试着..
-- 寻找着属于我的天地..
Include("\\script\\lib\\gb_modulefuncs.lua")
Include("\\script\\missions\\yandibaozang\\readymap\\include.lua")
Include("\\script\\missions\\yandibaozang\\include.lua")
Include("\\script\\missions\\yandibaozang\\npc\\golditem.lua")
Include("\\script\\missions\\yandibaozang\\npc\\yandituteng.lua")
Include("\\script\\missions\\yandibaozang\\yandiduihuan.lua")
--YDBZ_DATE_START = 13	--	开始时间
--YDBZ_DATE_END = 23		--	结束时间
ID_PRISONMAN = 96; 		-- 判断是否在坐牢的 ID
function main()
--	Say("Chức năng đang được tạm đóng",0)
--	do return end
--	if gb_GetModule("YANDIBAOZANG_TALK") ~= 1 then
--		Say("对不起，此功能暂时关闭，开放时间敬请关注官方公告。",0)
--		return
--	end
	local tbarytalk = {
	"<dec><npc>Cách chơi vượt ải mới, nội dung mới, boss mới, bản đồ mới, vô vàn kỳ trân dị bảo, rất thích hợp các trang bị hoàng kim của môn phái chỉ có tại bảo tàng viêm đế. Các hạ đã chuẩn bị chưa?",
	"Xem xét tình hình đội/YDBZ_view_player",
	"Xem họp thành tình huống đội/YDBZ_golditem",
	"Đồ phổ hoàng kim viên đế/YDBZ_tradeYandiTuTeng",
	"Ta muốn đổi viên đế kỳ lệnh/YDBZ_tradeYandiLingQi",
	--"Ta muốn đổi huyền viên lệnh/YDBZ_tradeXuanYuanLing",
	--"Ta muốn đúc trang bị hoàng kim Viên đế/yandiduihuan_main",
	--"Hiểu rõ đúc trang bị hoàng kim viên đé/yandiduihuan_shuoming",
	"Xuất xứ của Viêm đế bảo tàng/YDBZ_about",
	"Kết thúc đối thoại/NoChoice",
	}
	if YDBZ_check_ready_state() == 1 then
		tinsert(tbarytalk,2,"Báo danh tham gia/YDBZ_want_play")
		tinsert(tbarytalk,3,"Thành viên tham chiến/YDBZ_member_play")
	end
	CreateTaskSay(tbarytalk)
end

function YDBZ_check_ready_state()
	OldSubWorld = SubWorld
	for i = 1, getn(YDBZ_READY_MAP) do 
		sub = SubWorldID2Idx(YDBZ_READY_MAP[i])
		if (sub >= 0) then
			SubWorld = sub
			local state = GetMissionV(YDBZ_READY_STATE)
			if state == 1 then
				SubWorld = OldSubWorld
				return 1
			end
		end
	end
	SubWorld = OldSubWorld
	return 0
end
function YDBZ_member_play()
	if YDBZ_checkLimit2() == 1 then
		return
	end
	YDBZ_dragon_mem_join()
end
function YDBZ_view_player()
	if YDBZ_checkLimit() == 1 then
		return
	end
	Say("Tổ đội của các hạ phù hợp với điều kiện tiến vào bảo tàng viêm đế",0)
end

function YDBZ_checkLimit2()
	if GetCamp() == 0 then
			Say("Thành viên trong tổ đội có người chưa gia nhập môn phái, không thể tham gia hoạt động.",0)
			return 1
	end 
	if GetTeamSize() ~= 0 then
		Say("Cần phải trở về ở cửa vào bảo tàng viêm đế của tổ đội, hiện giờ không thể tổ đội được",0)
		return 1
	end
	if (GetLevel() < YDBZ_LIMIT_PLAYER_LEVEL) then
		Say("Cấp bậc không đủ để tham gia hoạt động",0)
		return 1
	end
		
	--检查信物
	local ndg = YDBZ_LIMIT_DOUBEL_ITEM[1][1]									--物品
	local ndd = YDBZ_LIMIT_DOUBEL_ITEM[1][2]
	local ndp = YDBZ_LIMIT_DOUBEL_ITEM[1][3]

	local ndnumzimu = CalcItemCount(3,ndg,ndd,ndp,-1)
	local ndnumbeibao = CalcItemCount(23,ndg,ndd,ndp,-1)	
	
	local g = YDBZ_LIMIT_ITEM[1][1]									--物品
	local d = YDBZ_LIMIT_ITEM[1][2]
	local p = YDBZ_LIMIT_ITEM[1][3]

	local numzimu = CalcItemCount(3,g,d,p,-1)
	local numbeibao = CalcItemCount(23,g,d,p,-1)
	if ( (numzimu+numbeibao) < YDBZ_LIMIT_ITEM[2] and (ndnumzimu+ndnumbeibao) < YDBZ_LIMIT_DOUBEL_ITEM[2] ) then
		Say("Các hạ không đem theo anh hùng thiếp, không thể tham gia tranh đoạt viêm đế.",0)
		return 1
	end
	
	--检测参加上限
	local nweek = tonumber(GetLocalDate("%W"))			--次数
	local nday = tonumber(GetLocalDate("%d"))
	local noldweek = YDBZ_sdl_getTaskByte(YDBZ_PLAY_LIMIT_COUNT,1)
	local ncount = YDBZ_sdl_getTaskByte(YDBZ_PLAY_LIMIT_COUNT,2)
	local noldday = YDBZ_sdl_getTaskByte(YDBZ_PLAY_LIMIT_COUNT,3)
	local ndaycount = YDBZ_sdl_getTaskByte(YDBZ_PLAY_LIMIT_COUNT,4)

	if nweek == noldweek and ncount >= YDBZ_LIMIT_WEEK_COUNT and (ndnumzimu + ndnumbeibao) == 0 then
			Say("Tuần này các hạ đã tham gia đủ số đợt cần thiết.",0)
			return 1
	elseif (nday == noldday and ndaycount >= YDBZ_LIMIT_DAY_COUNT and (ndnumzimu + ndnumbeibao) == 0 )then
			Say("Số lần tham gia trong ngày đã đạt đến mức cao nhất.",0)
			return 1
	end
	if nweek ~= noldweek then
		 YDBZ_sdl_setTaskByte(YDBZ_PLAY_LIMIT_COUNT,1,nweek)
		 YDBZ_sdl_setTaskByte(YDBZ_PLAY_LIMIT_COUNT,2,0)
	end
	if nday ~= noldday then
		YDBZ_sdl_setTaskByte(YDBZ_PLAY_LIMIT_COUNT,3,nday)
		YDBZ_sdl_setTaskByte(YDBZ_PLAY_LIMIT_COUNT,4,0)
	end

	YDBZ_sdl_setTaskByte(YDBZ_ITEM_YANDILING,1,0)
	YDBZ_sdl_setTaskByte(YDBZ_ITEM_YANDILING,2,0)
	
end

-- Kiểm tra Anh Hùng Thiếp hoặc Viêm Đế Lệnh tham gia tính năng Viêm Đế - Modified - by AnhHH 20110725
function YDBZ_checkLimit()
	local oldplayer = PlayerIndex
	if (IsCaptain() ~= 1) then
		local tbarytalk ={
			"<dec><npc>Tham gia hoạt động vượt ải viêm đế bảo tàng cần phải do đội trưởng báo danh mới vào được.",
			"Biết rồi/NoChoice",
		}
		CreateTaskSay(tbarytalk)
		return 1
	end
	if (GetTeamSize() < YDBZ_TEAM_COUNT_LIMIT or GetTeamSize() > YDBZ_TEAM_COUNT_MAXLIMIT) then
		local tbarytalk ={
			"<dec><npc>Tổ đội tham gia bảo tang viêm đế cần ít nhất <color=red>"..YDBZ_TEAM_COUNT_LIMIT.."<color> người và không thể vượt quá <color=red>"..YDBZ_TEAM_COUNT_MAXLIMIT.."<color>. Trước mắt số người trong tổ đội không phù hợp yêu cầu.",
			"Biết rồi/NoChoice",
		}
		CreateTaskSay(tbarytalk)
		return 1
	end
	local tbplay = {}
	local noplaylv = 0
	local noitem = 0
	local nocount = 0
	local nsignweekday = 0
	local tbstr = {{},{},{},{}}
	local szstr = ""
	local	nAcc = 0
	for i = 1, GetTeamSize() do 
		PlayerIndex = GetTeamMember(i)
		if GetCamp() == 0 then
			PlayerIndex = oldplayer
			Say("Thành viên trong tổ đội có người chưa gia nhập môn phái, không thể tham gia hoạt động.",0)
			return 1
		end 
		--检查等级
		if(GetLevel() < YDBZ_LIMIT_PLAYER_LEVEL) then		--等级
			noplaylv = noplaylv + 1
			tbstr[1][noplaylv] = "<color=yellow>"..GetName().."<color>"
		end
		
		--检查信物
		local ndg = YDBZ_LIMIT_DOUBEL_ITEM[1][1]									--物品
		local ndd = YDBZ_LIMIT_DOUBEL_ITEM[1][2]
		local ndp = YDBZ_LIMIT_DOUBEL_ITEM[1][3]

		local ndnumzimu = CalcItemCount(3,ndg,ndd,ndp,-1)
		local ndnumbeibao = CalcItemCount(23,ndg,ndd,ndp,-1)		
		
		local g = YDBZ_LIMIT_ITEM[1][1]									--物品
		local d = YDBZ_LIMIT_ITEM[1][2]
		local p = YDBZ_LIMIT_ITEM[1][3]

		local numzimu = CalcItemCount(3,g,d,p,-1)
		local numbeibao = CalcItemCount(23,g,d,p,-1)
		--print(ndnumzimu + ndnumbeibao)
--		if ( (numzimu+numbeibao) < YDBZ_LIMIT_ITEM[2] and (ndnumzimu+ndnumbeibao) < YDBZ_LIMIT_DOUBEL_ITEM[2] ) then
--			noitem = noitem + 1
--			tbstr[2][noitem] = "<color=yellow>"..GetName().."<color>"
--		end
		
		--检测参加上限
		local nweek = tonumber(GetLocalDate("%W"))			--次数
		local nday = tonumber(GetLocalDate("%d"))
		local noldweek = YDBZ_sdl_getTaskByte(YDBZ_PLAY_LIMIT_COUNT,1)
		local ncount = YDBZ_sdl_getTaskByte(YDBZ_PLAY_LIMIT_COUNT,2)
		local noldday = YDBZ_sdl_getTaskByte(YDBZ_PLAY_LIMIT_COUNT,3)
		local ndaycount = YDBZ_sdl_getTaskByte(YDBZ_PLAY_LIMIT_COUNT,4)

		if nweek == noldweek and ncount >= YDBZ_LIMIT_WEEK_COUNT and (ndnumzimu + ndnumbeibao) == 0 then
				nocount = nocount + 1
				tbstr[3][nocount] = "<color=yellow>"..GetName().."<color>"
				nsignweekday = 1
		elseif (nday == noldday and ndaycount >= YDBZ_LIMIT_DAY_COUNT and (ndnumzimu + ndnumbeibao) == 0 )then
				nocount = nocount + 1
				tbstr[3][nocount] = "<color=yellow>"..GetName().."<color>"
				nsignweekday = 2
		end
		if nweek ~= noldweek then
			 YDBZ_sdl_setTaskByte(YDBZ_PLAY_LIMIT_COUNT,1,nweek)
			 YDBZ_sdl_setTaskByte(YDBZ_PLAY_LIMIT_COUNT,2,0)
		end
		if nday ~= noldday then
			YDBZ_sdl_setTaskByte(YDBZ_PLAY_LIMIT_COUNT,3,nday)
			YDBZ_sdl_setTaskByte(YDBZ_PLAY_LIMIT_COUNT,4,0)
		end

		YDBZ_sdl_setTaskByte(YDBZ_ITEM_YANDILING,1,0)
		YDBZ_sdl_setTaskByte(YDBZ_ITEM_YANDILING,2,0)
		
		if (YDBZ_sdl_getTaskByte(YDBZ_PLAY_LIMIT_COUNT,4) == 0) then
		--Thay đổi cách báo danh viêm đế, lần đầu tiên có thể dùng anh hùng thiếp hoặc viêm đế lệnh - Modified By DinhHQ - 20120206
			if ((numzimu+numbeibao) < YDBZ_LIMIT_ITEM[2] and (ndnumzimu+ndnumbeibao) < YDBZ_LIMIT_DOUBEL_ITEM[2]) then
				noitem = noitem + 1
				tbstr[2][noitem] = "<color=yellow>"..GetName().."<color>"
			end
		elseif (YDBZ_sdl_getTaskByte(YDBZ_PLAY_LIMIT_COUNT,4) >= 1 and YDBZ_sdl_getTaskByte(YDBZ_PLAY_LIMIT_COUNT,4) <= 3) then
			if ((ndnumzimu+ndnumbeibao) < YDBZ_LIMIT_DOUBEL_ITEM[2])then
				nAcc = nAcc + 1
				tbstr[4][nAcc] = "<color=yellow>"..GetName().."<color>"
			end
		end
	end
	
	PlayerIndex = oldplayer
	if noplaylv > 0 then
		local szstr1 = tbstr[1][1]
		for i=2,noplaylv do 
			szstr1 = szstr1 .. ", " .. tbstr[1][i]
		end
		szstr = szstr .. format("Người chơi %s trong đội vẫn chưa đạt cấp %s.",szstr1,YDBZ_LIMIT_PLAYER_LEVEL)
	end
	if noitem > 0 then
		local szstr1 = tbstr[2][1]
		for i=2,noitem do 
			szstr1 = szstr1 .. ", " .. tbstr[2][i]
		end
		szstr = szstr .. format("Người chơi %s không mang theo %s.",szstr1,YDBZ_LIMIT_ITEM[3])
	end
	if nocount > 0 then
		local szstr1 = tbstr[3][1]
		for i=2,nocount do 
			szstr1 = szstr1 .. ", " .. tbstr[3][i]
		end
		if nsignweekday == 1 then
			szstr = szstr .. format("Người chơi %s trong tuần này có số lần tham gia đã đạt đến <color=yellow>%s lần<color>, không thể tham gia hoạt động vượt ải",szstr1,YDBZ_LIMIT_WEEK_COUNT)	
		elseif nsignweekday == 2 then
			szstr = szstr .. format("Người chơi %s trong ngày có số lần tham gia đã đạt đến <color=yellow>%s lần<color>, không thể tham gia hoạt động lần này.",szstr1,YDBZ_LIMIT_DAY_COUNT)	
		end
	end
	if (nAcc > 0) then
		local szstr1 = tbstr[4][1]
		for i = 2, nAcc do 
			szstr1 = szstr1 .. ", " .. tbstr[4][i]
		end
		szstr = szstr .. format("Người chơi %s không mang theo %s.",szstr1,YDBZ_LIMIT_DOUBEL_ITEM[3])
	end
	
	if noplaylv + noitem + nAcc +nocount > 0 then
		Msg2Team(szstr);
		Say(szstr,0)
		return 1 	
	end
	return 0
end
function YDBZ_want_play()
	OldSubWorld = SubWorld
	OldPlayer = PlayerIndex
	local totalboat = 0
	local freeboat = 0
	local startboat = 0
	--if YDBZ_checkLimit2() == 1 then
		--return		
	--end
	if YDBZ_checkLimit() == 1  then
		return
	end
	PlayerIndex = OldPlayer
	for i = 1, getn(YDBZ_READY_MAP) do 
		sub = SubWorldID2Idx(YDBZ_READY_MAP[i])
		if (sub >= 0) then
			--print("have "..map_map[i])
			totalboat = totalboat + 1
			SubWorld = sub
			--print(sub)
			local state = GetMissionV(YDBZ_READY_STATE)
			--print(state)
			if (state > 0) then
				startboat = 1
			end
			if ( state == 1) then
				if GetMissionV(YDBZ_READY_TEAM) < YDBZ_LIMIT_TEAMS_COUNT and GetMissionV(YDBZ_READY_TEAM_MAX) < 100 then
					freeboat = freeboat + 1
				end
			end
			--if (state > 1) then
				--Say("姑娘：本城区炎帝宝藏已经开始，要想参加请留意下次开始时间。",0)
				--return
			--end
		end
	end
	--print("total"..totalboat.."free"..freeboat)
	local	strlevel = "Vượt ải bảo tàng viêm đế"
	if (startboat == 1) then
		if (freeboat == 0) then
			local tbarytalk ={
			"<dec><npc>Khu vực thành này"..strlevel.." đã  bắt đầu, không còn vị trí trống nào.",
			"Biết rồi/NoChoice",
		}
		CreateTaskSay(tbarytalk)
			return
		else
			local tbarytalk ={
			-- Thay đổi hiển thị dòng thông báo - Modified - by AnhHH 20110725
			"<dec><npc>Khu vực thành này"..strlevel.." tiến vào giai đoan báo danh, Lần đầu mỗi thành viên cần phải nộp <color=red>"..YDBZ_LIMIT_ITEM[2].." cái "..YDBZ_LIMIT_ITEM[3].."<color>. Từ lần thứ 2 mỗi thành viên cần phải nộp  <color=red>"..YDBZ_LIMIT_DOUBEL_ITEM[2].." cái "..YDBZ_LIMIT_DOUBEL_ITEM[3].."<color>, đại hiệp có muốn tham gia?",
			"Phải! Ta muốn dẫn dắt đội của ta tham gia./YDBZ_dragon_join",
			"Không cần/NoChoice",
		}
		CreateTaskSay(tbarytalk)
			return
		end
	else
		local tbarytalk ={
			"<dec><npc>Xin lỗi, khu vực thành này"..strlevel.."Hiện tại không có nhiệm vụ bảo tàng viêm đế nào có thể tham gia. Bắt đầu từ <color=red>14:00 đến 24:00<color>, xin hãy chú ý thông báo và đến trước 5 phút để báo danh.",
			"Biết rồi/NoChoice",
		}
		CreateTaskSay(tbarytalk)
		return
	end

end

function YDBZ_dragon_join()
	if YDBZ_checkLimit() == 1  then
		return
	end	
		
	OldSubWorld = SubWorld
	
	for i = 1, getn(YDBZ_READY_MAP) do 
		sub = SubWorldID2Idx(YDBZ_READY_MAP[i])
		if (sub >= 0) then
			SubWorld = sub
			local state = GetMissionV(YDBZ_READY_STATE)
			 
			if ( state == 1 and GetMissionV(YDBZ_READY_TEAM) < YDBZ_LIMIT_TEAMS_COUNT ) then
					
				local tabplayer = {}
				for i = 1, GetTeamSize() do 
					tabplayer[i] = GetTeamMember(i)
					--print("plal"..tabplayer[i])
				end

				PlayerIndex = tabplayer[1]
				w,x,y = GetWorldPos()
				SetMissionV(YDBZ_READY_SIGNUP_WORLD, w)
				SetMissionV(YDBZ_READY_SIGNUP_POSX, x)
				SetMissionV(YDBZ_READY_SIGNUP_POSY, y)
				local nteammax = GetMissionV(YDBZ_READY_TEAM_MAX)
				--print(nteammax)
				SetMissionV(YDBZ_READY_TEAM,GetMissionV(YDBZ_READY_TEAM) + 1)
				SetMissionV(YDBZ_READY_TEAM_MAX,(nteammax + 1))
				local szteamname = GetName()
				SetMissionS((nteammax + 1),szteamname)
				
							
				for i = 1 , getn(tabplayer) do 
					PlayerIndex = tabplayer[i]
					--print("player"..PlayerIndex)
					
					-- 在这里判断是否有越狱企图
					w,x,y = GetWorldPos();
					if GetTask(ID_PRISONMAN)>100 or w==208 then
						SetPK(10);
						Msg2Player("<color=red>Ngươi vì có ý đồ vượt ngục và bị tăng khung hình phạt nặng thêm, <color><color=yellow>PK biến thành 10!<color>");
						for i=1, 3 do
							Msg2SubWorld("<color=yellow>Người chơi: <color><color=green>"..GetName().."<color><color=yellow> có ý đồ vượt ngục, bị nha dịch bắt ngay tại hiện trường, đồng thời tăng mức hình phạt! Thông báo cho toàn thiên hạ biết tin<color>!");
						end;
					else
						SetTask(YDBZ_TEAMS_TASKID,(nteammax+1))
						YDBZ_ready_joinmap(PlayerIndex)				
					end;
				end
				BuildATeam(1,0,tabplayer)
				SubWorld = sub
				Msg2MSAll(YDBZ_READY_MISSION,format("<color=blue>Đội %s <color> tiến vào cổng bảo tàng viêm đế",szteamname))
				return
			end
		end
	end
	SubWorld = OldSubWorld
	PlayerIndex = OldPlayer
	local	strlevel = "Vượt ải bảo tàng viêm đế"
	Say(format("Hiện tại <color=red>%s<color> không còn vị trí trống nào. Hãy đợi đợt sau", strlevel),0);
end


function YDBZ_dragon_mem_join()
	if YDBZ_checkLimit2() == 1  then
		return
	end	
		
	OldSubWorld = SubWorld
	
	for i = 1, getn(YDBZ_READY_MAP) do 
		sub = SubWorldID2Idx(YDBZ_READY_MAP[i])
		if (sub >= 0) then
			SubWorld = sub
			local state = GetMissionV(YDBZ_READY_STATE)
			if ( state == 1 ) then
				if GetTask(YDBZ_MISSIOM_PLAYER_KEY) ~=  GetMissionV(YDBZ_MISSION_KEY) then
					Say("Tổ đội của đại hiệp không ở tại đợt vượt ải lần này.",0)
					return
				end
				local ngroup = GetTask(YDBZ_TEAMS_TASKID)
				--SetTask(YDBZ_TEAMS_TASKID,(nteammax+1))
				if GetMSPlayerCount(YDBZ_READY_MISSION,ngroup) == 0 then
					Say("Cổng vào bảo tàng viêm đế không có tổ đội của đại hiệp, hãy tổ đội lại báo danh tham gia",0)
					return
				end
				YDBZ_ready_joinmap(PlayerIndex)
				SubWorld = sub
				local idx = 0;
				local ncapter = 0;
				local pidx;
				local tbplayer = {}
				for nj = 1, 10 do
					idx , pidx = GetNextPlayer(YDBZ_READY_MISSION, idx, ngroup);
					if (pidx > 0) then
							tbplayer[nj] = pidx
							PlayerIndex = pidx
							if GetName() == GetMissionS(ngroup) then
									ncapter = nj
							end
					end;
					if (idx <= 0) then
						break;
					end;
				end
				if ncapter > 0 then
					tbplayer[1],tbplayer[ncapter] = tbplayer[ncapter],tbplayer[1]
				end
				BuildATeam(1,0,tbplayer)
				return
			end
		end
	end
	SubWorld = OldSubWorld
	PlayerIndex = OldPlayer
	local	strlevel = "Vượt ải bảo tàng viêm đế"
	Say(format("Hiện tại <color=red>%s<color> không còn vị trí trống nào. Hãy đợi đợt sau", strlevel),0);
	
end

function YDBZ_about()
	-- Thay đổi thông báo báo danh tham gia  tính năng Viêm Đế -Modifiled by AnhHH - 20110802
	Say(format("Cách chơi vượt ải mới, nội dung mới, boss mới, bản đồ mới, vô vàn kỳ trân dị bảo, rất thích hợp các trang bị hoàng kim của môn phái chỉ có tại bảo tàng viêm đế! <enter>Mỗi ngày %s, hãy đến trước 5 phút để báo danh ở Bình Bình cô nương.", "14:25, 16:25, 18:25, 20:25, 22:25"),0)

	
end