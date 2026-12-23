Include("\\script\\missions\\citywar_city\\head.lua");

function OnTimer()
	timestate = GetMissionV(MS_STATE);
	V = GetMissionV(MS_NEWSVALUE);
	SetMissionV(MS_NEWSVALUE, V+1);
	if (timestate == 2) then --开战了
		ReportBattle(V);
	end;
end;

function ReportBattle(V)
--战斗进行过程中，系统定期通知石碑的情况
	gametime = (floor(GetMSRestTime(MISSIONID,13) / 18));
	RestMin, RestSec = GetMinAndSec(gametime);
	str = "<#26717>"..GetGameCity().."<#26718>"..RestMin.."<#26719>"..RestSec.."<#26720>"..MS_SYMBOLCOUNT.."<#26721>";
	for i = 1, MS_SYMBOLCOUNT do 
		if (GetMissionV(MS_SYMBOLBEGIN + i - 1)  == 1) then
			str = str .. "<#26722>"	;
		else 	
			str = str .. "<#26723>";
		end;
	end;

	--2004.11.5关闭向全球发送广播的功能
	--if (mod(V, 18) == 0) then 
	--	AddGlobalNews(str)
	--else
		Msg2MSAll(str)
	--end;
end;
 