Include( "\\script\\missions\\leaguematch\\head.lua" )

function main(sel)
--	DisabledUseTownP(0)	--恢复其使用回城符
	Say("<#> Xa phu: Chào mừng các vị đến tham gia liên đấu Võ lâm, ta là Xa phu của cuộc thi này, quý khách muốn ngồi xe, xin cứ dặn dò!",
		8, "Phượng Tường Phủ /#wlls_want2go(1)", "Thành Đô Phủ /#wlls_want2go(11)", "Đại Lý/#wlls_want2go(162)", "Biện Kinh Phủ /#wlls_want2go(37)", "Tương Dương Phủ /#wlls_want2go(78)", "Dương Châu Phủ /#wlls_want2go(80)", "Lâm An Phủ /#wlls_want2go(176)", "Đâu cũng không muốn đi!/OnCancel")
end;

tbCP_STATION = {
	[1] = { {1557, 3112}, {1537, 3237}, {1649, 3287}, {1656, 3167}, "Phượng Tường Phủ " },
	[11] = { {3193, 5192}, {3266, 5004}, {3011, 5101}, {3031, 4969}, "Thành Đô Phủ " },
	[37] = { {1598, 3000}, {1866, 2930}, {1701, 3224}, {1636, 3191}, "Biện Kinh Phủ " },
	[78] = { {1592, 3377}, {1704, 3225}, {1508, 3147}, {1440, 3219}, "Tương Dương Phủ " },
	[80] = { {1670, 2996}, {1598, 3201}, {1722, 3210}, {1834, 3063}, "Dương Châu Phủ " },
	[162] = { {1669, 3129}, {1696, 3280}, {1472, 3273}, "Đại Lý" },
	[176] = { {1603, 2917}, {1692, 3296}, {1375, 3337}, {1356, 3017}, "Lâm An Phủ " }
}

function wlls_want2go(stationname)
	local n_oldidx = SubWorld
	local SubWorld = SubWorldID2Idx(wlls_get_mapid(3))
	local n_camp = wlls_findfriend(WLLS_MSID_COMBAT, GetName())
	SubWorld = n_oldidx
	if (n_camp) then
		Say("<#> Xa phu: nhóm của ngươi đang thi đấu? Nếu như bây giờ rời khỏi đây sẽ không nhận được giải thưởng. Ngươi xác nhận muốn rời khỏi?",
			2, "Đúng vậy!/#cp_station("..stationname..")", "Không cần!/OnCancel")
	else
		cp_station(stationname)
	end
end

function cp_station(stationname)
	if (tbCP_STATION[stationname] == nil) then
		print("chefu cann't find station")
		return
	end
	local count = getn(tbCP_STATION[stationname]) - 1
	local randnum = random(count)
	Msg2Player("Ngồi yên chưa? Chúng ta đi "..tbCP_STATION[stationname][count+1])
	NewWorld(stationname, tbCP_STATION[stationname][randnum][1], tbCP_STATION[stationname][randnum][2])
end
