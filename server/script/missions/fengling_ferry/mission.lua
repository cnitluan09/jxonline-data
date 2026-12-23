Include("\\script\\missions\\fengling_ferry\\fld_head.lua")
Include("\\script\\event\\jiefang_jieri\\200904\\taskctrl.lua");
Include("\\script\\activitysys\\g_activity.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
-------------Phần Thưởng Hoạt Động-----------------------
Include("\\script\\global\\pgaming\\configserver\\phanthuonghoatdong.lua")
----------------------------------------------------------
function InitMission()
	for i = 1, 100 do 
		SetMissionV(i , 0);
	end
	worldid= SubWorldIdx2ID(SubWorld)
	ClearMapNpc(worldid)	
	ClearMapTrap(worldid) 
	ClearMapObj(worldid)
	StartMissionTimer(MISSIONID, 29, FLD_TIMER_1)		--20秒计时
	StartMissionTimer(MISSIONID, 28, FLD_TIMER_2)		--全场
end

function RunMission()
	for i=1, 30 do
		posx, posy = fld_getadata(npcthiefpos)
		local npcindex	= AddNpc(724, 95, SubWorld, posx, posy, 0, "Thủy Tặc");
		SetNpcDeathScript(npcindex, "\\script\\missions\\fengling_ferry\\shuizeideath.lua");
	end
	idx = 0
	for i = 1 , 100 do 
 		idx, pidx = GetNextPlayer(MISSIONID,idx, 0);

 		if (pidx > 0) then
   			PlayerIndex = pidx;
 		end
		--此时为GM发布命令
		SetFightState(1)
		PutMessage("Thuyền đi rồi! 30 phút sau sẽ đến bờ Bắc Phong Lăng Độ.")
		if (idx == 0) then 
 			break
 		end 
 	end
 	JiluAttendCount()		-- 数据埋点第一期
end

function JiluAttendCount()
	-- 得到当前报名的人数 
 	local nCount = GetMSPlayerCount(MISSIONID, 0)
	local mapid = SubWorldIdx2ID(SubWorld)
	if (mapid == 337) then
		AddStatData("fld_chuan1canjiarenshu", nCount)
	elseif (mapid == 338) then
		AddStatData("fld_chuan2canjiarenshu", nCount)
	elseif (mapid == 339) then
		AddStatData("fld_chuan3canjiarenshu", nCount)
	end
end

function EndMission()
	StopMissionTimer(MISSIONID, 28)
	StopMissionTimer(MISSIONID ,29)
	Landing()
	for i = 1, 100 do 
		SetMissionV(i , 0);
	end
end

function OnLeave(RoleIndex)
	oldPlayerIndex = PlayerIndex
	PlayerIndex = RoleIndex
	Msg2MSAll(MISSIONID, GetName().." không may tử vong trong lúc đi thuyền.")
	SetCreateTeam(1)
	ForbidEnmity(0);
--	SetTaskTemp(200,0);
	SetDeathScript("")
	SetFightState(0)		
	ForbidChangePK(0)
	SetPKFlag(0)
	PlayerIndex = oldPlayerIndex
end

function Landing()
	Msg2MSAll(MISSIONID, "Đã đến bờ Bắc Phong Lăng Độ.")
	
	local nDate = tonumber(GetLocalDate("%Y%m%d"));		-- by bel 到岸以后发出“消灭水贼”活动的领奖公告
	if (nDate >= jf0904_act_dateS and nDate < jf0904_act_dateE) then
		local szNews = "Quan phủ và các cao thủ đã hoàn tất chiến dịch tiêu diệt Thủy Tặc, hãy nhanh chóng giao [Truy Công Lệnh] cho Thuyền Phu để nhận thưởng!";
		AddGlobalNews(szNews);
	end
	
	local tbPlayer = {}
	idx = 0
	for i = 1 , 100 do 
		idx, pidx = GetNextPlayer(MISSIONID,idx, 0)
		
		if (pidx > 0) then
   			tbPlayer[i] = pidx;
 		end
 		
		if (idx == 0) then 
	 		break
	 	end
	 	
	end
	
	worldid= SubWorldIdx2ID(SubWorld)
	
	G_ACTIVITY:OnMessage("FinishFengLingDu",tbPlayer);
	
 	for i= 1, getn(tbPlayer) do 
	 	PlayerIndex = tbPlayer[i]
		camp = GetCamp()
		SetCurCamp(camp)
		SetCreateTeam(1)
		SetDeathScript("")
--		SetTaskTemp(200, 0)
		ForbidEnmity(0);
--============Phần thưởng khi sử dụng lệnh bài thủy tặc lên thuyền, ở các khung giờ: 10:00, 14:00, 16:00, 18:00, 20:00===================================================================================			
		if (check_new_shuizeitask() == 1) then
		local nRuong = CalcFreeItemCellCount() 
		if nRuong < SoLuongRuongTrongNhanThuong then
			Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
			return 1
		else
			for i = 1,getn(TAB_LBTT) do
			tbAwardTemplet:GiveAwardByList(TAB_LBTT[i], "Phần thưởng Kim Bài Phong Lăng Độ");
			end
		end
		end
--===============================================================================================	
		local nRuong = CalcFreeItemCellCount() 
			if nRuong < SoLuongRuongTrongNhanThuong then
				Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
				return 1
			else
				for i = 1,getn(TAB_LBPLD) do
				tbAwardTemplet:GiveAwardByList(TAB_LBPLD[i], "Phần thưởng Kim Bài Phong Lăng Độ");
				end
			end	
--===============================================================================================		
		local mapid = SubWorldIdx2ID(SubWorld)
		if (mapid == 337) then
			SetLogoutRV(0)
			NewWorld(fld_landingpos(1))
			SetFightState(1)
			DisabledUseTownP(1) -- 限制其进入风陵渡北岸使用回城符
			SetRevPos(175,1)	--设定死亡重生点为西山村
		elseif (mapid == 338) then
			SetLogoutRV(0)
			NewWorld(fld_landingpos(2))
			SetFightState(1)
			DisabledUseTownP(1) -- 限制其进入风陵渡北岸使用回城符
			SetRevPos(175,1)	--设定死亡重生点为西山村
		elseif (mapid == 339) then
			SetLogoutRV(0)
			NewWorld(fld_landingpos(3))
			SetFightState(1)
			DisabledUseTownP(1) -- 限制其进入风陵渡北岸使用回城符
			SetRevPos(175,1)	--设定死亡重生点为西山村
		else
			print("error:i don't know why")
		end
		
	end
	
	ClearMapNpc(worldid)	
	ClearMapTrap(worldid) 
	ClearMapObj(worldid)
end

