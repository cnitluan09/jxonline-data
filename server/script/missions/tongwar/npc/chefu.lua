
function main(sel)
--	DisabledUseTownP(0)	--恢复其使用回城符
	Say("Những người xa phu chiến trường chúng tôi vào sinh ra tử, kiếm tiền bằng sinh mạng mình! Xin giúp cho vài lượng bạc!",
		8, "Phượng Tường Phủ /#cp_station(1)", "Thành Đô Phủ /#cp_station(11)", "Đại Lý/#cp_station(162)", "Biện Kinh Phủ /#cp_station(37)", "Tương Dương Phủ /#cp_station(78)", "Dương Châu Phủ /#cp_station(80)", "Lâm An Phủ /#cp_station(176)", "Đâu cũng không muốn đi!/OnCancel")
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


function cp_station(stationname)
	if (tbCP_STATION[stationname] == nil) then
		print("chefu cann't find station")
		return
	end
	local count = getn(tbCP_STATION[stationname]) - 1
	local randnum = random(count)
	SetLogoutRV(0)
	Msg2Player("Ngồi yên chưa? Chúng ta đi "..tbCP_STATION[stationname][count+1])
	NewWorld(stationname, tbCP_STATION[stationname][randnum][1], tbCP_STATION[stationname][randnum][2])
end

function OnCancel()
end