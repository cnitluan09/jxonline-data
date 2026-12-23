-- ====================== 文件信息 ======================

-- 剑侠情缘网络版大陆版 - 百人擂台传送NPC
-- 文件名　：npc_trans.lua
-- 创建者　：子非魚
-- 创建时间：2011-04-24 15:22:42

-- ======================================================

Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\activitysys\\playerfunlib.lua")

function main()
	local nNpcIndex = GetLastDiagNpc()
	local szNpcName = GetNpcName(nNpcIndex)
	local tbDailog = DailogClass:new(szNpcName)
	tbDailog.szTitleMsg = "<npc>Ngươi muốn đi đâu, ta đưa ngươi đi không lấy tiền:"
	G_ACTIVITY:OnMessage("ClickNpc", tbDailog, nNpcIndex)
	
	tinsert(tbDailog, {"Phượng Tường Phủ ", wlls_want2go,{1}});
	tinsert(tbDailog, {"Thành Đô Phủ ", wlls_want2go,{11}});
	tinsert(tbDailog, {"Đại Lý", wlls_want2go,{162}});
	tinsert(tbDailog, {"Biện Kinh Phủ ", wlls_want2go,{37}});
	tinsert(tbDailog, {"Tương Dương Phủ ", wlls_want2go,{78}});
	tinsert(tbDailog, {"Dương Châu Phủ ", wlls_want2go,{80}});
	tinsert(tbDailog, {"Lâm An Phủ ", wlls_want2go,{176}});
	tinsert(tbDailog, {"Hủy bỏ "})
	CreateNewSayEx(tbDailog.szTitleMsg, tbDailog)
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

	local count = getn(tbCP_STATION[stationname]) - 1
	local randnum = random(count)
	Msg2Player("Ngồi yên chưa? Chúng ta đi "..tbCP_STATION[stationname][count+1])
	NewWorld(stationname, tbCP_STATION[stationname][randnum][1], tbCP_STATION[stationname][randnum][2])
	
	SetLogoutRV(0);
end
