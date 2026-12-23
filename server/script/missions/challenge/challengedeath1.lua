--宋方玩家死亡脚本
Include("\\script\\missions\\challenge\\challengehead.lua");

function OnDeath(Launcher)
	State = GetMissionV(MS_STATE) ;
	if (State ~= 2) then
		return
	end;
	
	PlayerIndex1 = NpcIdx2PIdx(Launcher);
	OrgPlayer  = PlayerIndex;
	DeathName = GetName();
	
	if (PlayerIndex1 > 0) then
		PlayerIndex = PlayerIndex1;
		LaunName = GetName();
		pkcount = GetTaskTemp(SJKILLPK) + 1;
		SetTaskTemp(SJKILLPK, pkcount);
		str  = "<#> phe Vàng:"..LaunName.."<#> đánh trọng thương người của phe Tím là:"..DeathName.."<#>, điểm số PK hiện tại là"..pkcount;
		Msg2MSAll(MISSIONID,str);
		SetMissionV(MS_J_DEATHCOUNT, GetMissionV(MS_J_DEATHCOUNT) + 1);
		PlayerIndex = OrgPlayer;
	end;
	if (GetMSPlayerCount(MISSIONID, 2) <= 0 ) then 
		Msg2MSAll(MISSIONID, "Trận đấu đã kết thúc, phe Vàng đã giành được thắng lợi chung cuộc ");
		DelMSPlayer(MISSIONID, 2);	
		SetLogoutRV(1);
		CloseMission(MISSIONID);
		return
	end;
	DelMSPlayer(MISSIONID, 2);	
	SetLogoutRV(1);
end;
