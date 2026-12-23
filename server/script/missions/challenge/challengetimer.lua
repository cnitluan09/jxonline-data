Include("\\script\\missions\\challenge\\challengehead.lua");

function OnTimer()
	timestate = GetMissionV(MS_STATE);
	V = GetMissionV(MS_NEWSVALUE);
	SetMissionV(MS_NEWSVALUE, V+1);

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
		StopMissionTimer(MISSIONID, 10);
		StopMissionTimer(MISSIONID, 11);
	end;
end;

function ReportMemberState(V)
	--在报名期间，系统定期通知玩家当前的报名情况
	if (V == GO_TIME) then
		if (GetMSPlayerCount(MISSIONID,1) == 0 or GetMSPlayerCount(MISSIONID , 2) == 0) then
			Msg2MSAll(MISSIONID, "Đã hết giờ báo danh nhưng số người hai bên vẫn không phù hợp yêu cầu, trận đấu đành hủy bỏ ");
			CloseMission(MISSIONID)
			return
		else
			Msg2MSAll(MSSIONID, "Đã hết giờ báo danh, trận đấu chính thức bắt đầu ");
			RunMission(MISSIONID);
			return
		end
	end;
		RestTime = (GO_TIME - V) * 20;
		RestMin, RestSec = GetMinAndSec(RestTime);
		local str1 = "<#> Khiêu chiến đang trong giai đoạn báo danh, đội khiêu chiến xin nhanh chóng nhập trường đấu"..RestMin.."<#> phút ";
		str1 = "<#> Khiêu chiến đang trong giai đoạn báo danh, các đội khiêu chiến xin nhanh chóng nhập trường đấu! Nhân số 2 bên hiện là:"..GetMSPlayerCount(MISSIONID, 1)..","..GetMSPlayerCount(MISSIONID, 2).."<#>. Thời gian báo danh còn lại:"..RestMin.."<#> phút "..RestSec.."<#> giây ";
		Msg2MSAll(MISSIONID, str1);	
end;

function ReportBattle(V)
--战斗进行过程中，系统定期通知各方的阵亡情况
	if (GetMSPlayerCount(MISSIONID, 1) <= 0 ) then 
		Msg2MSAll(MISSIONID, "Trận đấu đã kết thúc, phe Tím đã giành được thắng lợi chung cuộc ");
		CloseMission(MISSIONID);
		return
	end;
	
	if (GetMSPlayerCount(MISSIONID, 2) <= 0 ) then 
		Msg2MSAll(MISSIONID, "Trận đấu đã kết thúc, phe Vàng đã giành được thắng lợi chung cuộc ");
		CloseMission(MISSIONID);
		return
	end;
		
	s_death = GetMissionV(MS_S_DEATHCOUNT);
	j_death = GetMissionV(MS_J_DEATHCOUNT);
	gametime = (floor(GetMSRestTime(MISSIONID,11)/18));
	RestMin, RestSec = GetMinAndSec(gametime);
	str1 = "<#> Giai đoạn chiến đấu. Tình hình thương vong hiện tại: phe Vàng:"..s_death.."<#> người, phe Tím:"..j_death.."<#> người. Thời gian còn lại"..RestMin.."<#> phút "..RestSec.."<#> giây ";
	Msg2MSAll(MISSIONID, str1);
end;
 