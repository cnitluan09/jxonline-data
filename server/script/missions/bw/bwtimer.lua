Include("\\script\\missions\\bw\\bwhead.lua");

szCaptainName = {};
function OnTimer()
	timestate = GetMissionV(MS_STATE);
	V = GetMissionV(MS_NEWSVALUE) + 1;
	SetMissionV(MS_NEWSVALUE, V);
	
	szCaptainName = bw_getcaptains(); --获取附队队长的符字；

	if (timestate == 1) then 	--报符阶段
		local str1 = ReportMemberState(V);
		bw_noticecaptainkey(str1);
	elseif (timestate == 2) then --开战杆
		ReportBattle(V);
	elseif (timestate == 3) then  --战斗结束杆
		Msg2MSAll(BW_MISSIONID, "战斗结束!");
		StopMissionTimer(BW_MISSIONID, BW_SMALLTIME_ID);
		StopMissionTimer(BW_MISSIONID, BW_TOTALTIME_ID);
	end;
end;

function ReportMemberState(V)
	--泽报符企间，系莩定企莰知萱家当前的报符情况

	if (V == GO_TIME) then
		bw_begin_compete();
	end;
	
	RestMin = floor((GO_TIME - V) / 3);
	RestSec = mod((GO_TIME - V),3) * 20;
	local str1;

	if (RestMin > 0) and (RestSec == 0) then
		str1 = "Thượng lôi đài, thời gian bắt đầu thi đấu<#> còn: <color=yellow>"..RestMin.."<color><#> xin hãy chuẩn bị."
		Msg2MSAll(BW_MISSIONID, str1);
		if ((GO_TIME - V) == 3) then 
			str1 = GetMissionS(CITYID).."Thượng lôi đài, thời gian bắt đầu thi đấu<#> chỉ còn<color=yellow>1<color> xin hãy chuẩn bị sẵn sàng."
			--AddGlobalCountNews(str1)
		end
	elseif (RestMin == 0) then
		str1 = "Thượng lôi đài tranh tài<#> còn: <color=yellow>" ..RestSec.. "<color><#>giây."
		Msg2MSAll(BW_MISSIONID, str1);
	end;
	return str1;
end;

function bw_noticecaptainkey(str1)
	local nCount = GetMissionV(MS_MAXMEMBERCOUNT);
	if (nCount <= 1) then
		return
	end;
	local i;
	local nOldPlayer = PlayerIndex;
	local nOldSubWorld = SubWorld;
	SubWorld = SubWorldID2Idx(BW_COMPETEMAP[1]);
	local masteridx, szName, nKey, str;
	for i = 1, 2 do
		masteridx = SearchPlayer(GetMissionS(i));
		if (masteridx > 0) then
			PlayerIndex = masteridx;
			if (PIdx2MSDIdx(BW_MISSIONID, masteridx) <= 0 and nil ~= str1) then
				Msg2Player(str1);
			end
			szName = GetMissionS(MSS_CAPTAIN[i]);
			nKey = GetMissionV(MS_TEAMKEY[i]);
			nCount = GetMissionV(MS_MAXMEMBERCOUNT);
			str = "Các thành viên<color=yellow> "..GetMissionS(CITYID).."<color> <#>của đội<color=yellow> "..nCount.."<color>thi đấu với<color=yellow> "..nCount.."<color>, <#> vào lôi đài số<color=yellow> ["..nKey.."]<color>.Xin hãy dẫn đội vào lôi đài.";
			Msg2Player(str);
		end
	end;
	SubWorld = nOldSubWorld;
	PlayerIndex = nOldPlayer;
end;

function bw_begin_compete()
	local nGroup1PlayerCount = GetMSPlayerCount(BW_MISSIONID, 1);
	local nGroup2PlayerCount = GetMSPlayerCount(BW_MISSIONID, 2);
	if (nGroup1PlayerCount <= 0  and nGroup2PlayerCount <= 0 ) then 
		str1 = GetMissionS(CITYID).."<#> Lôi đài tranh tài đã đến giờ, đội<color=yellow>"..szCaptainName[1].."<#> <color> cùng đội<color=yellow>"..szCaptainName[2].."<#> <color>đã không vào lôi đài đúng giờ, hủy bỏ thi đấu";
		Msg2MSAll(BW_MISSIONID,str1)
		--AddGlobalCountNews(str1);
		SetMissionV(MS_STATE,3);
		CloseMission(BW_MISSIONID);
		return
	end;

	if (nGroup1PlayerCount <= 0 ) then 
		str1 = GetMissionS(CITYID).."<#>Lôi đài tranh tài đã đến giờ, đội<color=yellow>"..szCaptainName[1].."<#> <color>vào lôi đài không đúng giờ, đội<color=yellow>"..szCaptainName[2].."<#> <color>được xem là chiến thắng!"
		Msg2MSAll(BW_MISSIONID, str1);
		--AddGlobalCountNews(str1);
		bw_branchtask_win(2);
		CloseMission(BW_MISSIONID);
		return
	end;

	if (nGroup2PlayerCount <= 0 ) then 
		str1 = GetMissionS(CITYID).."<#>Lôi đài tranh tài đã đến giờ, đội<color=yellow>"..szCaptainName[2].."<#> <color>vào lôi đài không đúng giờ, đội<color=yellow>"..szCaptainName[1].."<#> <color>được xem là chiến thắngỷ!";
		Msg2MSAll(BW_MISSIONID, str1);
		--AddGlobalCountNews(str1);
		bw_branchtask_win(1);
		CloseMission(BW_MISSIONID);
		return
	end;
		
	Msg2MSAll(BW_MISSIONID, "Đã vào lôi đài, tranh tài chính thức bắt đâu!");
	str = GetMissionS(CITYID).."Lôi đài<#> <color=yellow>"..szCaptainName[1].."<color> <#>cùng<color=yellow>"..szCaptainName[2].."<color> <#>Đã vào lôi đài, tranh tài chính thức bắt đâu!";
	--AddGlobalCountNews(str);
	RunMission(BW_MISSIONID);
	return
end;

function ReportBattle(V)
	bw_checkwinner();	--战斗进行过程中，系莩定企莰知各方的阵蓥情况
	gametime = (floor(GetMSRestTime(BW_MISSIONID,BW_TOTALTIME_ID)/18));
	RestMin = floor(gametime / 60);
	RestSec = mod(gametime,60);
	if (RestMin == 0) then
		Msg2MSAll(BW_MISSIONID, "Thời gian lôi đài<#>: Thời gian còn<color=yellow>"..RestSec.."<color><#> giây.");
	elseif (RestSec == 0) then
		Msg2MSAll(BW_MISSIONID, "Thời gian lôi đài<#>:Thời gian còn<color=yellow>"..RestMin.."<color><#> phút.");
	else
		Msg2MSAll(BW_MISSIONID, "Thời gian lôi đài<#>:Thời gian còn<color=yellow>"..RestMin.."<color><#> phút<color=yellow>"..RestSec.."<color><#> giây.");
	end;
end;

function bw_checkwinner()
	local nGroup1PlayerCount = GetMSPlayerCount(BW_MISSIONID, 1);
	local nGroup2PlayerCount = GetMSPlayerCount(BW_MISSIONID, 2);
	if (nGroup1PlayerCount <= 0 ) and (nGroup2PlayerCount <= 0 ) then 
		str1 = GetMissionS(CITYID).."Hai bên đồng thời rời lôi đài<#>, đội <color=yellow>"..szCaptainName[1].."<color> <#> cùng<color=yellow>"..szCaptainName[2].."<color> <#> ´ngang tài ngang sức";
		bw_all_gone(str1)
		return
	end;

	if (nGroup1PlayerCount <= 0 ) then 
		str1 = GetMissionS(CITYID).."Kết quả lôi đài<#>, đội <color=yellow>"..szCaptainName[2].."<color> <#> đánh bại đội<color=yellow>"..szCaptainName[1].."<color> <#>, giành được thắng lợi cuối cùng!"
		bw_all_gone(str1)
		return
	end;
	
	if (nGroup2PlayerCount <= 0 ) then 
		str1 = GetMissionS(CITYID).."Kết quả lôi đài<#>, đội <color=yellow>"..szCaptainName[1].."<color> <#> đánh bại đội<color=yellow>"..szCaptainName[2].."<color> <#>, giành được thắng lợi cuối cùng!"
		bw_all_gone(str1)
		return
	end;
end;

function bw_noticecaptainnews(str1)
	local nCount = GetMissionV(MS_MAXMEMBERCOUNT);
	if (nCount <= 1) then
		return
	end;
	local i;
	local nOldPlayer = PlayerIndex;
	local nOldSubWorld = SubWorld;
	SubWorld = SubWorldID2Idx(BW_COMPETEMAP[1]);
	for i = 1, 2 do
		masteridx = SearchPlayer(GetMissionS(i));
		if (masteridx > 0) then
			PlayerIndex = masteridx;
			if (PIdx2MSDIdx(BW_MISSIONID, masteridx) <= 0 and nil ~= str1) then
				Msg2Player(str1);
			end
		end
	end;
	SubWorld = nOldSubWorld;
	PlayerIndex = nOldPlayer;
end;

function bw_all_gone(str1)
	Msg2MSAll(BW_MISSIONID, str1);
	--AddGlobalCountNews(str1);
	SetMissionV(MS_STATE,3);
	bw_noticecaptainnews(str1);
	CloseMission(BW_MISSIONID);
end;
