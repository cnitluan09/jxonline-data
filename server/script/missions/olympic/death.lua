IncludeLib("SETTING"); 
Include("\\script\\missions\\olympic\\head.lua");

function OnDeath(Launcher) 
DeathName = GetName(); 

pn = TableSDD_Search("olympictab",DeathName); 
pname,px,py = TableSDD_GetValue("olympictab",pn); 

DelMSPlayer(MISSIONID, py); 
SetLogoutRV(1); 

PlayerIndex1 = NpcIdx2PIdx(Launcher); -- script viet hoa By http://tranhba.com  murder hung thủ 
OrgPlayer = PlayerIndex; -- script viet hoa By http://tranhba.com  người chết 

if (PlayerIndex1 > 0) then 
PlayerIndex = PlayerIndex1; 
LaunName = GetName(); 

str = " chiến huống báo cáo #"..LaunName.."<#> ở tranh tài trung đánh bại "..DeathName.."<#> . "; 
Msg2MSAll(MISSIONID, str); 

PlayerIndex = OrgPlayer; 
end; 

SetCurCamp(GetCamp()) 
SetPunish(1)-- script viet hoa By http://tranhba.com  thiết trí PK trừng phạt 
SetPKFlag(0)-- script viet hoa By http://tranhba.com  tắt PK chốt mở 
ForbidChangePK(0); 
ForbitTrade(0); 
SetFightState(0); 
SetLogoutRV(0);-- script viet hoa By http://tranhba.com  thiết trí sống lại điểm 
SetCreateTeam(1); 
SetDeathScript("");-- script viet hoa By http://tranhba.com  thiết trí tử vong chân vốn vì vô ích 
SetTaskTemp(JOINSTATE, 0); 
end; 
