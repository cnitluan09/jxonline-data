--	帮会车夫脚本
--	lixin 2005-12-27
Include("\\script\\global\\station.lua")
Include([[\script\tong\workshop\tongcolltask.lua]]);

function main()
	local tabContent = {"Những nơi đã đi qua/WayPointFun", "Những thành thị đã đi qua/want2station"};
	if (GetMapType(SubWorld) == 1 and GetTask(TASK_LP_COUNT) ~= 0)then
		local nTongID = GetMapParam(SubWorld, 0)
		if (nTongID ~= 0)then
			local _,b = GetTongName()
			if (b ~= nTongID and TONG_GetTongMapBan(nTongID) == 1)then
				tinsert(tabContent, "Quí bang đã mở cấm địa bang hội, phiền chuyển lời đến "..tab_Workshop[GetTask(TASK_LP_ZONGGUANIDX)].."Phường tổng quản giúp ta/chuanhua");
			end
		end
	end

	tinsert(tabContent, "Đâu cũng không muốn đi!/OnCancel");
	Say("<#>Xa phu: Đại hiệp muốn đi đâu?", getn(tabContent), tabContent)
	
end;

function chuanhua()
	Say("Bổn bang"..tab_Workshop[GetTask(TASK_LP_ZONGGUANIDX)].."Tổng quản đang bận quá nên căn dặn ta chuyển lời đến đại hiệp, đại hiệp muốn hỏi gì?", 2, "Hỏi tin tức/#rwlp_dedaojianshu(1, 1)", "Rời khỏi/OnCancel")
end;

function want2station()
	Say("<#>Đại hiệp muốn đi đâu: ",8, "Phượng Tường [800 lượng]/#wlls_want2go(1)", "Thành Đô [800 lượng]/#wlls_want2go(11)", "Đại Lý [800 lượng]/#wlls_want2go(162)", "Biện Kinh [800 lượng]/#wlls_want2go(37)", "Tương Dương [800 lượng]/#wlls_want2go(78)", "Dương Châu [800 lượng]/#wlls_want2go(80)", "Lâm An [800 lượng]/#wlls_want2go(176)", "Đâu cũng không muốn đi!/OnCancel")
end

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
	if (tbCP_STATION[stationname] == nil) then
		print("chefu cann't find station")
		return
	end
	if(GetCash() < 800) then
		Say("Xa phu: Từ bang hội đến các đại thành thị cần cần 800 lượng, không mang theo lộ phí sao?",0)
	else
		local count = getn(tbCP_STATION[stationname]) - 1
		local randnum = random(count)
		Msg2Player("Ngồi yên chưa? Chúng ta đi "..tbCP_STATION[stationname][count+1])
		NewWorld(stationname, tbCP_STATION[stationname][randnum][1], tbCP_STATION[stationname][randnum][2])
		SetFightState(0)
		SetPunish(1)
		DisabledUseTownP(0)
		SetRevPos(GetPlayerRev())
		Pay(800)
	end
end
