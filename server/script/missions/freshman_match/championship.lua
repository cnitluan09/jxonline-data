Include("\\script\\missions\\freshman_match\\tryout\\head.lua")
function main()
	if ( not validateDate( CP_UPTO_TRYOUT,CP_END_TRYOUT ) ) then
		return
	end
	orgworld = SubWorld
	for i = 1, getn( CP_MAPTAB ) do
		mapid = CP_MAPTAB[ i ][ 1 ]
		mapindex = SubWorldID2Idx( mapid )
		if ( mapindex < 0 ) then
			print( "ANNOUNCE: Khu vưc thi đấu kiệt xuất"..CP_MAPTAB[i][3].."Không có trên sever, ", mapid );
		else
			SubWorld = mapindex
			if( GetMissionV( MS_STATE ) > 0 ) then
				return
			end
			OpenMission(MISSIONID)
			str = date( "%mtháng%dngày" ).."của Võ lâm"..CP_MAPTAB[ i ][ 3 ].."Thi đấu kiệt xuất môn phái đã bắt đầu, người chơi muốn báo danh tham gia thi đấu hãy đến Lâm An đối thoại với Sứ giả kiệt xuất. Điều kiện báo danh: Đẳng cấp từ cấp 50 đến cấp 90, số lần tham gia thi đấu ít hơn 40."
			WriteLog(date( "%Ynăm%mtháng%dngày%Hgiờ%Mphút:" ).."Võ Lâm"..CP_MAPTAB[ i ][ 3 ].."Thi đấu kiệt xuất môn phái đã bắt đầu!" )
			AddGlobalCountNews( str, 1 )
			SetMissionV( MS_STATE, 1 )
			SetMissionV( MS_ROUND, 1 )
		end
	end
	SubWorld = orgworld
end