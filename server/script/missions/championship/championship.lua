Include("\\script\\missions\\championship\\tryout\\head.lua")
function main()
	if ( not validateDate(CP_UPTO_TRYOUT,CP_END_TRYOUT) ) then
		return
	end
	orgworld = SubWorld
	for i = 1, getn(CP_MAPTAB) do
		mapid = CP_MAPTAB[i][1]
		mapindex = SubWorldID2Idx(mapid)
		if (mapindex < 0) then
			print("ANNOUNCE: Hội trường Đại hội võ lâm"..CP_MAPTAB[i][3].."Không có trên sever, ", mapid);
		else
			SubWorld = mapindex
			if(GetMissionV(MS_STATE) > 0) then
				return
			end
			OpenMission(MISSIONID)
			str = date("%mtháng%dngày").."Võ lâm đại hội"..CP_MAPTAB[i][3].."Môn phái đấu dự tuyển đã bắt đầu, mời đến Hội trường võ lâm đại hội ở Lâm An báo danh thi đấu. Điều kiện báo danh: Đẳng cấp lớn hơn cấp 90, số lần tham gia phải ít hơn 20 lần. Lần đầu báo danh nộp 10 vạn lượng."
			WriteLog(date("%Ynăm%mtháng%dngày%Hgiờ%Mphút:").."Đại hội võ lâm"..CP_MAPTAB[i][3].."Thi đấu dự tuyển môn phái đã bắt đầu!")
			AddGlobalCountNews(str, 1)
			SetMissionV(MS_STATE, 1)
			SetMissionV(MS_ROUND, 1)
		end
	end
	SubWorld = orgworld
end