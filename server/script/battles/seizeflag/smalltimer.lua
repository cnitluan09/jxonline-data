IncludeLib("BATTLE");
Include("\\script\\battles\\battlehead.lua")
Include("\\script\\battles\\seizeflag\\head.lua")
Include("\\script\\activitysys\\config\\32\\talkdailytask.lua")

function OnTimer()
	t = GetMissionV(MS_TIMER1_TIME) + 1;--计数器，统计当前定时器触发了多少次了
	SetMissionV(MS_TIMER1_TIME, t)
	
	--Storm 加奖励积分
	local add_time = 60 * FRAME2TIME / TIMER_1
	storm_addm_mspointex(1, MISSIONID, (t - RUNGAME_TIME) / add_time)

	local lsf_level = BT_GetGameData(GAME_LEVEL)
	if (lsf_level == 1) then
		resultstr = "Khu vực Sơ cấp "
	elseif (lsf_level == 2) then
		resultstr = "Khu vực Trung cấp "
	elseif (lsf_level == 3) then
		resultstr = "Khu vực Cao cấp "
	end
	
	if (t == RUNGAME_TIME) then --如果到了正式开战时刻，则停止报名，正式进入战斗阶段
		RunMission(MISSIONID)
		AddGlobalCountNews(resultstr.."Tống Kim- phương thức đoạt cờ- đã kết thúc báo danh! Chính thức khai chiến!", 2);
		Msg2MSAll(MISSIONID, "Tống Kim chính thức khai chiến! Các chiến sĩ! Xông lên!");
		WriteLog("battle is entering fight state. now member count="..GetMSPlayerCount(MISSIONID, 1)..":"..GetMSPlayerCount(MISSIONID, 2))
		-- 日常任务刷新对话NPC
		%tbTalkDailyTask:AddTalkNpc(BT_GetGameData(GAME_MAPID), BT_GetGameData(GAME_MAPID));
	end
	local gamemode = GetMissionV(MS_FLAGMODE)

	if (t < RUNGAME_TIME and mod(t, 18) == 0) then
		RestTime = (RUNGAME_TIME - t) * TIMER_1 / FRAME2TIME
		RestMin, RestSec = GetMinAndSec(RestTime);
		if (RestSec == 0) then
			str1 = resultstr.."<#>Chiến dịch Tống Kim đoạt kỳ, hiện tai đang trong giai đoạn báo danh, những người muốn tham gia hãy nhanh chóng đến Tương Dương hoặc Chu Tiên Trấn để đến Chiến trường, hoặc sử dụng Tống Kim Chiêu Thư để đến điểm báo danh. Thời gian khai chiến còn lại:"..RestMin.."phút. Điều kiện tham gia: đẳng cấp từ 40, phí báo danh 3000 lượng. Sau khi khai chiến, nếu tổng số người chưa đủ vẫn có thể tiếp tục báo danh!";
			str2 ="<#>Cách thời gian khai chiến chỉ còn:"..RestMin.."phút"
		else
			str1 = resultstr.."<#>Chiến dịch Tống Kim đoạt kỳ, hiện tai đang trong giai đoạn báo danh, những người muốn tham gia hãy nhanh chóng đến Tương Dương hoặc Chu Tiên Trấn để đến Chiến trường, hoặc sử dụng Tống Kim Chiêu Thư để đến điểm báo danh. Thời gian khai chiến còn lại:"..RestMin.."phút"..RestSec.."giây. Điều kiện tham gia: đẳng cấp từ 40, phí báo danh 3000 lượng. Sau khi khai chiến, nếu tổng số người chưa đủ vẫn có thể tiếp tục báo danh!";
			str2 = "<#>Cách thời gian khai chiến chỉ còn:"..RestMin.."phút"..RestSec.." giây"
		end
		AddGlobalCountNews(str1, 2);
		Msg2MSAll(MISSIONID,str2);		--通知场内玩家开战剩余时间
	end
	
	if (t >= RUNGAME_TIME) then
		if (t == RUNGAME_TIME) then --正式开战的第一次触发时，产生战斗Npc的生成规则数据
			sf_buildfightnpcdata()
		else
			--每一分钟产生一批Npc，并且通告当前夺旗的数量
			if (t <= VANISHGAME_TIME and mod(t, 3) == 0 ) then
				sf_callnpc(t - RUNGAME_TIME, VANISHGAME_TIME - RUNGAME_TIME)	-- 产生战斗Npc				
			end
			
			bt_pop2signmap()	--将在后营（fight=0）的玩家送回报名点
			
			if (mod(t, 3 ) == 0) then
				msstr = "Công cáo: tỷ lệ đoạt cờ hiện giờ là <color=yellow>"..BT_GetGameData(GAME_CAMP1)..":"..BT_GetGameData(GAME_CAMP2);
				Msg2MSAll(MISSIONID, msstr);
			end
		end

		if (gamemode == 1 and mod(t, 6) == 0) then
			sf_showflagpos()
		end
	end;


	--随机夺旗模式的产生旗规则 。必须在正式战斗状态才能放旗
	if (gamemode == 2) then
		if (GetMissionV(MS_STATE) ~= 2) then
			return
		end;	
		if (mod(t - RUNGAME_TIME, 6) == 0)  then
			sf_createrandomflag()
		end
	end
end;

function sf_showflagpos()
	l_flagx1 , l_flagy1=  sf_getflagposinfo(1)
	l_flagx2,  l_flagy2 = sf_getflagposinfo(2)
	if (l_flagx1 ~= 0 or l_flagy1 ~= 0) then
		flagstr = "<color=0x00FFFF>Thông báo chiến dịch: hiện tại soái kỳ bên Tống tại<color=yellow>"..l_flagx1..","..l_flagy1.."<color>Phụ cận"
		Msg2MSAll(MISSIONID, flagstr)
	end
	if (l_flagx2 ~= 0 or l_flagy2 ~= 0) then
		flagstr = "<color=0x9BFF9B>Thông báo chiến dịch: hiện tại soias kỳ bên Kim tại<color=yellow>"..l_flagx2..","..l_flagy2.."<color>Phụ cận"
		Msg2MSAll(MISSIONID, flagstr)
	end			
end
