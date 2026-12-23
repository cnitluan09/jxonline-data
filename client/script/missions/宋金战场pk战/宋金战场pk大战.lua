Include("宋金战场头文件.lua");

function InitMission()
--Msg2Player("战事紧急，大战一触即发.");
StartMissionTimer(1,4,TIMER_1);
SetMissionV(1,1);--允许报名了
SetMissionV(MS_KEY, random(100000))
RevivalAllNpc();
HideNpc("南宋将军",1000000);
HideNpc("金国大将",1000000);

RestMin, RestSec = GetMinAndSec(1800);
local str1 = "<#26405>"..RestMin.."<#26406>"..RestSec.."<#26407>".."<#26408>";
AddGlobalCountNews(str1, 1);

end;

function RunMission()
SetMissionV(1,2);
SetMissionV(MS_J_NPCDEATH, 0);
SetMissionV(MS_S_NPCDEATH, 0);
SetMissionV(MS_S_SHOWKING, 0);
SetMissionV(MS_J_SHOWKING, 0);
RevivalAllNpc();
HideNpc("南宋将军",1000000);
HideNpc("金国大将",1000000);
HideNpc("宋军军医",1000000);
HideNpc("金国军医",1000000);
idx = 0;
for i = 1 , 500 do 
 idx, pidx = GetNextPlayer(1,idx, 0);
 
 if (idx == 0) then 
 break
 end;
 
 if (pidx > 0) then
   PlayerIndex = pidx;
   SetFightState(1);
 end;

--此时为GM发布命令，正式打响战斗
PutMessage("<#26409>");
 
end;

StartMissionTimer(1,5, TIMER_2);

end;

function EndMission()

for i = 1, 20 do 
SetMissionV(i , 0);
end;

StopMissionTimer(1,4);
StopMissionTimer(1,5);
GameOver();
end;

function OnLeave(RoleIndex)
PlayerIndex = RoleIndex;
str2 = GetName().."<#26410>";
SetLogoutRV(0);
SetPKFlag(0)
ForbidChangePK(0);
Msg2MSAll(1, str2);
end;
