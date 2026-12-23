Include("\\script\\missions\\citywar_city\\head.lua");

function OnTimer()
	WriteLog(GetLoop().."比赛时间到。");
	timestate = GetMissionV(MS_STATE);
	str = GetGameCity().."<#26724>"..MS_SYMBOLCOUNT.."<#26725>";
	for i = 1, MS_SYMBOLCOUNT do 
		if (GetMissionV(MS_SYMBOLBEGIN + i - 1)  == 1) then
			str = str .. "<#26726>"	;
		else 	
			str = str .. "<#26727>";
		end;
	end;
	
	if (timestate == 2) then --开战中
		nCount = CheckWin();
		if (nCount > MS_SYMBOLCOUNT / 2) then 
			str = str .. "<#26728>"..GetGamerName(2) .. "<#26729>"..GetGameCity().."<#26730>";
			AddGlobalNews(str);
			GameWin(2)
			return
		else
			str = str .. "<#26731>"..GetGamerName(1).."<#26732>"..GetGameCity().."<#26733>";
			AddGlobalNews(str);
			GameWin(1)
			return
		end;
	end;

	CloseMission(MISSIONID);
end;
