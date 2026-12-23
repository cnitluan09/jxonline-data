Include("\\script\\battles\\battlehead.lua")
Include("\\script\\battles\\singlefight\\dt_head.lua")

function OnTimer()
	dtworld = GetMissionV(MS_DTWORLDINDEX)
	orgworld = GetMissionv(MS_ORGWORLDINDEX)

	State = GetMissionV(MS_STATE) ;
	if (State == 0) then
		return
	end;
	
	local str = "<#> Thời gian đơn đấu kết thúc, phe Kim"..GetMissionS(1).."<#> và phe Tống"..GetMissionS(2).."<#> hòa nhau!"
	
	Msg2MSAll(MISSIONID, str);
	SubWorld = orgworld
	Msg2MSAll(GetMissionV(MS_ORGMISSION),str)--通知宋金战的所有人
	SubWorld = dtworld
	CloseMission(MISSIONID);
end;
  