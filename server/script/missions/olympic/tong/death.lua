Include("\\script\\missions\\olympic\\tong\\head.lua");

function OnDeath(Launcher) 
curcamp = GetCurCamp(); 
DelMSPlayer(MISSIONID,curcamp); 

PlayerIndex1 = NpcIdx2PIdx(Launcher); -- script viet hoa By http://tranhba.com  murder hung thủ 
OrgPlayer = PlayerIndex; -- script viet hoa By http://tranhba.com  người chết 
DeathName = GetName(); 

SetFightState(0) 
if (PlayerIndex1 > 0) then 
PlayerIndex = PlayerIndex1; 
LaunName = GetName(); 

		pkcount = GetTaskTemp(MS_TOTALPK) + 1; -- script viet hoa By http://tranhba.com 计算当前的pk人数
		SetTask(MS_TOTALPK, GetTask(MS_TOTALPK) + 1); -- script viet hoa By http://tranhba.com 统计总共的pk人数
SetTaskTemp(MS_TOTALPK, pkcount); 

if (curcamp == 3) then 
str = GetMissionS(2).."<#> dưới trướng "..LaunName.."<#> bị thương nặng ["..DeathName.."<#>] , PK nhân số tăng vì "..pkcount; 
-- script viet hoa By http://tranhba.com 			SetMissionV(MS_TONG2VALUE, GetMissionV(MS_TONG2VALUE) + 1);
elseif (curcamp == 2) then 
str = GetMissionS(1).."<#> dưới trướng "..LaunName.."<#> bị thương nặng ["..DeathName.."<#>] , PK nhân số tăng vì "..pkcount; 
-- script viet hoa By http://tranhba.com 			SetMissionV(MS_TONG1VALUE, GetMissionV(MS_TONG1VALUE) + 1);
end; 

Msg2MSAll(MISSIONID, str); 
PlayerIndex = OrgPlayer; 
end; 

SetCurCamp(GetCamp()) 
SetPunish(1)-- script viet hoa By http://tranhba.com  thiết trí PK trừng phạt 
SetPKFlag(0)-- script viet hoa By http://tranhba.com  tắt PK chốt mở 
ForbidChangePK(0); 
ForbitTrade(0); 
SetLogoutRV(0) 
SetCreateTeam(1); 
SetDeathScript("");-- script viet hoa By http://tranhba.com  thiết trí tử vong chân vốn vì vô ích 
SetTaskTemp(JOINSTATE, 0); 
end; 
