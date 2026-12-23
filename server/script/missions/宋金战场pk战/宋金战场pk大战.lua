Include("\\script\\missions\\宋金战场PK战\\宋金战场头文件.lua");

function InitMission()
    --Msg2Player("战事紧急，大战一触即发.");
    StartMissionTimer(1,4,TIMER_1);
    SetMissionV(1,1);--允许报名了
    SetMissionV(MS_KEY, random(100000))
    RevivalAllNpc();
    HideNpc("Tướng Quân Nam Tống",1000000);
    HideNpc("Đại tướng Kim Quốc",1000000);

    RestMin, RestSec = GetMinAndSec(1800);
    local str1 = "<#>Tống Kim đại chiến đang cho báo danh, những người muốn tham gia hãy nhanh chân đến hai cửa vào chiến trường Tống Kim, thời gian báo danh còn lại là: "..RestMin.."<#>phút"..RestSec.."<#> giây".."<#>. Điều kiện tham chiến: Đẳng cấp ít nhất là 40, phí báo danh 3000 lượng. ";
    AddGlobalCountNews(str1, 1);
end;

function RunMission()
    SetMissionV(1,2);
    SetMissionV(MS_J_NPCDEATH, 0);
    SetMissionV(MS_S_NPCDEATH, 0);
    SetMissionV(MS_S_SHOWKING, 0);
    SetMissionV(MS_J_SHOWKING, 0);
    RevivalAllNpc();
    HideNpc("Tướng Quân Nam Tống",1000000);
    HideNpc("Đại tướng Kim Quốc",1000000);
    HideNpc("Quân y",1000000);
    HideNpc("Quân y Kim quốc",1000000);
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
    	PutMessage("Địch quân đã bắt đầu hành động! Các chiến sĩ! Xông lên!");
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
    str2 = GetName().."<#>Rời khỏi chiến trường, ";
    -- SetLogoutRV(0);  玩家掉线也会从Mission中OnLeave，因此不能在此调用SetLogoutRV(0)，必须在把玩家NewWorld出Mission地图的地方调用 Fanghao_Wu 2006-3-21
    SetPKFlag(0)
    ForbidChangePK(0);
    Msg2MSAll(1, str2);
end;
