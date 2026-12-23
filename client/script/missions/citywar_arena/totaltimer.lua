Include("\\script\\missions\\citywar_arena\\head.lua");

function OnTimer()

State = GetMissionV(MS_STATE) ;
if (State == 0) then
	return
end;

Rest1 = GetMSPlayerCount(MISSIONID, 1);
Rest2 = GetMSPlayerCount(MISSIONID, 2);

if (Rest1 > Rest2) then 
	Msg2MSAll(MISSIONID, "<#26810>"..GetMissionS(1).."<#26811>");
	str = "<#26812>"..GetMissionS(1).."<#26813>"..GetMissionS(2).."<#26814>";
	WinBonus(1)
elseif (Rest2 > Rest1) then 
	Msg2MSAll(MISSIONID, "<#26815>"..GetMissionS(2).."<#26816>")
	str = "<#26817>"..GetMissionS(2).."<#26818>"..GetMissionS(1).."<#26819>";
	WinBonus(2)
else
	if (GetTotalLevel() == 1) then
		Msg2MSAll(MISSIONID, "<#26820>"..GetMissionS(1).."<#26821>")
		str = "<#26822>"..GetMissionS(1).."<#26823>"..GetMissionS(2).."<#26824>";
		WinBonus(1)
	else
		Msg2MSAll(MISSIONID, "<#26825>"..GetMissionS(2).."<#26826>")
		str = "<#26827>"..GetMissionS(2).."<#26828>"..GetMissionS(1).."<#26829>";
		WinBonus(2)
	end;
end;
AddGlobalNews(str);
SetMissionV(MS_STATE , 3);
CloseMission(MISSIONID);
end;

function GetTotalLevel()
idx = 0;
nTotalLevel1 = 0;
nTotalLevel2 = 0;
	
	for i = 1 , 500 do 
 		idx, pidx = GetNextPlayer(MISSIONID,idx, 1);
 
 		if (idx == 0) then 
 			break
 		end;
 
 		if (pidx > 0) then
   			PlayerIndex = pidx;
   			nTotalLevel1 = nTotalLevel1 + GetLevel();
		end
 	end;
 	
 	idx = 0;
 	for i = 1 , 500 do 
 		idx, pidx = GetNextPlayer(MISSIONID,idx, 2);
 
 		if (idx == 0) then 
 			break
 		end;
 
 		if (pidx > 0) then
   			PlayerIndex = pidx;
   			nTotalLevel2 = nTotalLevel2 + GetLevel();
		end
 	end;

 	if (nTotalLevel1 < nTotalLevel2) then 
 		return 1
 	else 
 		return 0
 	end;
end;

