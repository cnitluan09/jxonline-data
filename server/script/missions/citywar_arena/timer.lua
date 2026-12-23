Include("\\script\\missions\\citywar_arena\\head.lua");

function OnTimer()
	timestate = GetMissionV(MS_STATE);
	V = GetMissionV(MS_NEWSVALUE);
	SetMissionV(MS_NEWSVALUE, V + 1);

	if (V == GO_TIME) then
		RunMission(MISSIONID)
		return
	end

	--报名阶段
	if (timestate == 1) then 
		ReportMemberState(V);
	elseif (timestate == 2) then --开战了
		ReportBattle(V);
	elseif (timestate == 3) then  --战斗结束了
		Msg2MSAll(MISSIONID, "Chiến dịch kết thúc ");
		StopMissionTimer(MISSIONID, 16);
		StopMissionTimer(MISSIONID, 17);
	end;
end;

function ReportMemberState(V)
	--在报名期间，系统定期通知玩家当前的报名情况
	if (V == GO_TIME) then
		Msg2MSAll(MSSIONID, "Số người vào trong đã đủ, cuộc thi đấu chính thức bắt đầu ");
		msgstr = format("Bang hội <color=yellow>%s<color> và <color=yellow>%s<color> đã bắt đầu thi đấu: Số người hai bên hiện tại là: <color=yellow>%d - %d.<color>", GetMissionS(1), GetMissionS(2), GetMSPlayerCount(MISSIONID, 1), GetMSPlayerCount(MISSIONID, 2));
		WriteLog(msgstr)
		RunMission(MISSIONID);
		return
	end;
		RestTime = (GO_TIME - V) * 20;
		RestMin, RestSec = GetMinAndSec(RestTime);
		local str1 = "Thời gian vào đấu trường còn <color=yellow>"..RestMin.." phút<color>, đội khiêu chiến xin lập tức vào đấu trường."
		str1 = "Trận khiêu chiến thành đang trong giai đoạn vào đấu trường, hai bên nhanh chóng vào đấu trường. Số người hai bên <color=yellow>"..GetMSPlayerCount(MISSIONID, 1)..":"..GetMSPlayerCount(MISSIONID, 2).."<color>. Thời gian vào đấu trường còn: <color=yellow>"..RestMin.." phút "..RestSec.." giây ";
		Msg2MSAll(MISSIONID, str1);	
end;

function ReportBattle(V)
--战斗进行过程中，系统定期通知各方的阵亡情况
	if (GetMSPlayerCount(MISSIONID, 1) <= 0 ) then 
		Msg2MSAll(MISSIONID, "Thi đấu kết thúc, <color=yellow>"..GetMissionS(2).."<color> giành được thắng lợi chung cuộc!");
		WinBonus(2)
		CloseMission(MISSIONID);
		return
	end;
	
	if (GetMSPlayerCount(MISSIONID, 2) <= 0 ) then 
		Msg2MSAll(MISSIONID, "Thi đấu kết thúc, <color=yellow>"..GetMissionS(1).."<color> giành được thắng lợi chung cuộc!");
		WinBonus(1)
		CloseMission(MISSIONID);
		return
	end;

	gametime = (floor(GetMSRestTime(MISSIONID,17)/18));
	RestMin, RestSec = GetMinAndSec(gametime);
	str1 = "Giai đoạn thi đấu : Số người hai bên hiện tại: phe Vàng <color=yellow>"..GetMSPlayerCount(MISSIONID, 1).."<color>, bên màu Tím <color=yellow>"..GetMSPlayerCount(MISSIONID, 2).."<color>. Thời gian còn dư  <color=yellow>"..RestMin.." phút "..RestSec.." giây<color> ";
	Msg2MSAll(MISSIONID, str1);
end;
