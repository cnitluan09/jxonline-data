Include("\\script\\missions\\citywar_city\\head.lua");
function OnDeath(DoorIndex)
	WriteLog(GetLoop()..": Cổng nào đó bị chết rồi! "..DoorIndex);
	DoorI = DoorIndex
	for i = 1, g_nDoorCount do 
		D = GetMissionV(MS_DOORBEGIN + i - 1)
		if (D - DoorI == 0) then
			SetMissionV(MS_DOORBEGIN + i - 1, 0)
			AddGlobalNews("Theo tin từ chiến trường đưa về, một cổng thành của phe thủ đã bị tấn công, tình thế rất nguy cấp ");
			ClearObstacle(ObstaclePos[i][1], ObstaclePos[i][2]);
			
			--删掉对应的攻城车
			DelGcc = GetMissionV(MS_GCCBEGIN + i - 1) 
			if (DelGcc > 0) then 
				WriteLog(GetLoop()..": cổng bị phá rồi, xóa bỏ xe công thành ");
				DelNpcSafe(DelGcc)
				SetMissionV(MS_GCCBEGIN + i - 1, 0);
			end;
			
			return 
		end
	end;
end;