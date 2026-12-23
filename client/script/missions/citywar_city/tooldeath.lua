Include("\\script\\missions\\citywar_city\\head.lua");

function OnDeath(DeathIndex)
	WriteLog(GetLoop().."某个工具死了"..DeathIndex)
	for i  = 1, g_nMaxTscPerDoor * g_nDoorCount do 
		if ( DeathIndex == GetMissionV(MS_TSCBEGIN + i  - 1		)) then
			SetMissionV(MS_TSCBEGIN + i - 1, 0)
			Msg2MSAll(MISSIONID, "<#11364>");
			WriteLog("攻方的一台浑石裂已经被守方摧毁了")
			return
		end;
	end;
	
	for i  = 1, g_nMaxGccPerDoor * g_nDoorCount do 
		if ( DeathIndex == GetMissionV(MS_GCCBEGIN + i  - 1		)) then
			SetMissionV(MS_GCCBEGIN + i - 1, 0)
			Msg2MSAll(MISSIONID, "<#11365>");
			WriteLog("攻方的一台孽龙冲车已经被守方摧毁了");
			return
		end;
	end;
	
	for i  = 1, g_nMaxToolCount do 
		if (DeathIndex == GetMissionV(MS_TOOLBEGIN + i - 1 )) then
		SetMissionV(MS_TOOLBEGIN + i - 1, 0)
		Msg2MSAll(MISSIONID, "<#11366>");
		WriteLog("守方的一名辅助士兵英勇阵亡")
		return
		end;
	end;
end;