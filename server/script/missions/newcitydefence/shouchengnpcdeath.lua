----------------------------------------------------------------
--FileName:	npcdeath.lua
--Creater:	firefox
--Date:		2005-11-25
--Comment:	周末活动：卫国战争之烽火连城
--			功能：守城方士兵、将军死亡脚本
-----------------------------------------------------------------
Include("\\script\\missions\\newcitydefence\\head.lua")

function OnDeath(nNpcIndex)
	SetMissionV( MS_SHOUCHENGWEIBING, GetMissionV( MS_SHOUCHENGWEIBING ) - 1 )
	if (rank == 2) then
		SetMissionV( MS_SHOUCHENGJIANGJUN, GetMissionV( MS_SHOUCHENGJIANGJUN ) - 1)
		Msg2MSAll(MISSIONID, "Thủ thành chiến báo:<color=pink>1 tên Tướng quân thủ thành bên ta tử trận.")
	end
	if (GetMissionV( MS_SHOUCHENGJIANGJUN ) <= 0) then
		Msg2MSAll(MISSIONID, "Thủ thành chiến báo:<color=pink>Tướng sĩ thủ thành của ta đều tử trận.")
		CloseMission( MISSIONID )
	end
end