Include("\\script\\missions\\olympic\\tong\\head.lua")
function InitMission() 
for i = 1, 40 do 
SetMissionV(i,0); 
end; 

for i = 1, 10 do 
SetMissionS(i, "") 
end; 

SetMissionV(MS_STATE, 3); 
StartMissionTimer(MISSIONID, TIME_NO3, TIMER_1); -- script viet hoa By http://tranhba.com  bắt đầu ghi danh tính giờ 

end; 

function RunMission() 
idx = 0; 
for i = 1 , 500 do 
idx, pidx = GetNextPlayer(MISSIONID,idx, 0); 

if (idx == 0) then 
break 
end; 

if (pidx > 0) then 
PlayerIndex = pidx; 
SetFightState(1); 
end 
end; 
SetMissionV(MS_STATE, 4);-- script viet hoa By http://tranhba.com  bắt đầu chiến đấu 
end; 

function EndMission() 
GameOver(); 
for i = 1, 40 do 
SetMissionV(i , 0); 
end; 

for i = 1, 10 do 
SetMissionS(i, "") 
end; 
StopMissionTimer(MISSIONID, TIME_NO3); 
end; 

function OnLeave(RoleIndex) 
PlayerIndex = RoleIndex; 
str2 = GetName().."<#> thối lui ra khỏi chiến trường "; 
SetCurCamp(GetCamp()) 
-- script viet hoa By http://tranhba.com  SetLogoutRV(0); nhà chơi rơi tuyến cũng sẽ từ Mission trung OnLeave , vì vậy không thể ở chỗ này điều dụng SetLogoutRV(0) , nhất định phải ở đem nhà chơi NewWorld ra Mission bản đồ đích địa phương điều dụng Fanghao_Wu 2006-3-21 
SetCreateTeam(1); 
SetDeathScript("");-- script viet hoa By http://tranhba.com  thiết trí tử vong chân vốn vì vô ích 
SetPunish(1)-- script viet hoa By http://tranhba.com  thiết trí PK trừng phạt 
SetPKFlag(0)-- script viet hoa By http://tranhba.com  tắt PK chốt mở 
ForbidChangePK(0); 
ForbitTrade(0); 
SetFightState(0); 
Msg2MSAll(MISSIONID, str2); 
SetTaskTemp(JOINSTATE, 0); 
end;
