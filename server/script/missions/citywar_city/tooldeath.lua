Include("\\script\\missions\\citywar_city\\head.lua");

function OnDeath(DeathIndex)
	WriteLog(GetLoop().."Công cụ nào đó bị chết "..DeathIndex)
	for i  = 1, g_nMaxTscPerDoor * g_nDoorCount do 
		if ( DeathIndex == GetMissionV(MS_TSCBEGIN + i  - 1		)) then
			SetMissionV(MS_TSCBEGIN + i - 1, 0)
			Msg2MSAll(MISSIONID, "Dụng cụ công thành Hỗn Thạch Liệt đã bị phe thủ thành phá hủy. ");
			WriteLog("Dụng cụ công thành Hỗn Thạch Liệt đã bị phe thủ thành phá hủy. ")
			return
		end;
	end;
	
	for i  = 1, g_nMaxGccPerDoor * g_nDoorCount do 
		if ( DeathIndex == GetMissionV(MS_GCCBEGIN + i  - 1		)) then
			SetMissionV(MS_GCCBEGIN + i - 1, 0)
			Msg2MSAll(MISSIONID, "Dụng cụ công thành Nghiệt Long Xung Xa đã bị phe thủ thành phá hủy. ");
			WriteLog("Dụng cụ công thành Nghiệt Long Xung Xa đã bị phe thủ thành phá hủy. ");
			return
		end;
	end;
	
	for i  = 1, g_nMaxToolCount do 
		if (DeathIndex == GetMissionV(MS_TOOLBEGIN + i - 1 )) then
		SetMissionV(MS_TOOLBEGIN + i - 1, 0)
		Msg2MSAll(MISSIONID, "Một binh sĩ phụ trợ thủ thành đã anh dũng hy sinh. ");
		WriteLog("Một binh sĩ phụ trợ thủ thành đã anh dũng hy sinh. ")
		return
		end;
	end;
end;