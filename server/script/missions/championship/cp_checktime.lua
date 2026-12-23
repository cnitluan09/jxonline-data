CP_MAPTAB = {
				{396, 397, "Thiếu Lâm"},
				{398, 399, "Thiên Vương"},
				{400, 401, "Đường Môn"},
			 	{402, 403, "Ngũ Độc"},
			 	{404, 405, "Nga Mi"},
			 	{406, 407, "Thúy Yên"},
			 	{408, 409, "Cái Bang"},
			 	{410, 411, "Thiên Nhẫn"},
			 	{412, 413, "Võ Đang"},
			 	{414, 415, "Côn Lôn"}
			 }
MISSIONID = 18;
MS_STATE = 1; --任务中记录任务状态的变量ID
MS_ROUND = 4	--记录当天赛事的轮次
CP_UPTO_TRYOUT = 5051620
CP_END_TRYOUT = 5052224
CP_BEGIN_HOUR = 20
CP_END_HOUR = 24



function CP_CheckOpenTime()
	if (tonumber(date("%y%m%d%H")) >= CP_UPTO_TRYOUT and tonumber(date("%y%m%d%H")) < CP_END_TRYOUT) then
		if(tonumber(date("%H")) >= CP_BEGIN_HOUR and tonumber(date("%H")) < CP_END_HOUR) then
			orgworld = SubWorld
			for i = 1, getn(CP_MAPTAB) do
				mapid = CP_MAPTAB[i][1]
				mapindex = SubWorldID2Idx(mapid)
				if (mapindex < 0) then
					print("ANNOUNCE: Hội trường Đại hội võ lâm"..CP_MAPTAB[i][3].."Không có trên sever, ", mapid);
				else
					SubWorld = mapindex
					if(GetMissionV(MS_STATE) == 0) then
						OpenMission(MISSIONID)
						str = date("%mtháng%dngày").."Võ lâm đại hội"..CP_MAPTAB[i][3].."Môn phái đấu dự tuyển đã bắt đầu, mời đến Hội trường võ lâm đại hội ở Lâm An báo danh thi đấu. Điều kiện báo danh: Đẳng cấp lớn hơn cấp 90, số lần tham gia phải ít hơn 20 lần. Lần đầu báo danh nộp 10 vạn lượng."
						WriteLog(date("%Ynăm%mtháng%dngày%Hgiờ%Mphút:").."Đại hội võ lâm"..CP_MAPTAB[i][3].."Thi đấu dự tuyển môn phái đã bắt đầu!")
						AddGlobalCountNews(str, 1)
						SetMissionV(MS_STATE, 1)
						SetMissionV(MS_ROUND, 1)						
					end
				end
			end
			SubWorld = orgworld
		end
	end
end