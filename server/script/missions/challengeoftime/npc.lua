
Include("\\script\\battles\\battlehead.lua")
Include("\\script\\missions\\challengeoftime\\include.lua")
Include("\\script\\missions\\basemission\\lib.lua")
Include("\\script\\activitysys\\config\\32\\talkdailytask.lua")

map_posfiles = {
	[8] = {"\\settings\\maps\\challengeoftime\\lineup8.txt", 1},	
	[16] = {"\\settings\\maps\\challengeoftime\\lineup16.txt", 1},	
	[20] = {"\\settings\\maps\\challengeoftime\\lineup20.txt", 1},
	[24] = {"\\settings\\maps\\challengeoftime\\lineup24.txt", 1},
	[32] = {"\\settings\\maps\\challengeoftime\\lineup32.txt", 1},
	[40] = {"\\settings\\maps\\challengeoftime\\lineup40.txt", 1},
	[56] = {"\\settings\\maps\\challengeoftime\\lineup56.txt", 1}
};

LEVEL_NPC_EASY	=	20
LEVEL_NPC_HIGH	=	35
LEVEL_BOSS_EASY	=	40
LEVEL_BOSS_HIGH	=	50

map_lnpc = {
	-- 1
	{1, {1.5, 0, nil},
		{nil, 975, "Sương Đao ", LEVEL_NPC_EASY, -1, 0, 16, func_npc_getpos}},
	-- 2
	{1, {1.5, 0, nil},
		{nil, 976, "Phi Sa", LEVEL_NPC_EASY, -1, 0, 16, func_npc_getpos}},
	-- 3
	{1, {3, 0, nil},
		{nil, 977, "Sương Liêm", LEVEL_NPC_EASY, -1, 0, 20, func_npc_getpos}},
	-- 4
	{2,	{9, 0, nil},
		{nil, 975, "Sương Đao ", LEVEL_NPC_EASY, func_npc_getseries, 0, 16, func_npc_getpos},
		{func_npc_proceed, func_npc_getid, func_npc_getname, LEVEL_BOSS_EASY, func_npc_getseries, 1, 1, {1568, 3227}}},
	-- 5
	{1, {3, 0, nil},
		{nil, 978, "Thừa Phong", LEVEL_NPC_EASY, -1, 0, 20, func_npc_getpos}},
	-- 6
	{1, {4.5, 0, nil},
		{nil, 979, "Thủy Hồn", LEVEL_NPC_EASY, 1, 0, 24, func_npc_getpos}},
	-- 7
	{1, {4.5, 0, nil},
		{nil, 980, "Thần Tý ", LEVEL_NPC_EASY, 3, 0, 24, func_npc_getpos}},
	-- 8
	{2,	{6, 10, nil},
		{nil, 976, "Phi Sa", LEVEL_NPC_EASY, func_npc_getseries, 0, 16, func_npc_getpos},
		{func_npc_proceed, func_npc_getid, func_npc_getname, LEVEL_BOSS_EASY, func_npc_getseries, 1, 1, {1568, 3227}}},
	-- 9
	{1, {5, 0, nil},
		{nil, 981, "Tranh Hán", LEVEL_NPC_EASY, 2, 0, 32, func_npc_getpos}},
	-- 10
	{1, {5, 0, nil},
		{nil, 982, "Phá Lang", LEVEL_NPC_EASY, 4, 0, 32, func_npc_getpos}},
	-- 11
	{2,	{9, 0, nil},
		{nil, 977, "Sương Liêm", LEVEL_NPC_EASY, func_npc_getseries, 0, 16, func_npc_getpos},
		{func_npc_proceed, func_npc_getid, func_npc_getname, LEVEL_BOSS_EASY, func_npc_getseries, 1, 1, {1568, 3227}}},
	-- 12
	{1, {6, 0, nil},
		{nil, 983, "ảnh Côn", LEVEL_NPC_EASY, 0, 0, 40, func_npc_getpos}},
	-- 13
	{2,	{6, 10, nil},
		{nil, 978, "Thừa Phong", LEVEL_NPC_EASY, func_npc_getseries, 0, 16, func_npc_getpos},
		{func_npc_proceed, func_npc_getid, func_npc_getname, LEVEL_BOSS_EASY, func_npc_getseries, 1, 1, {1568, 3227}}},
	-- 14
	{1,	{4.5, 0, nil},
		{nil, 987, "Giang Trầm Yến", LEVEL_NPC_EASY, -1, 0, 20, func_npc_getpos}},
	-- 15
	{1,	{6, 0, nil},
		{nil, 984, "Đao Tử ", LEVEL_NPC_EASY, -1, 0, 32, func_npc_getpos}},
	-- 16
	{2,	{9, 0, nil},
		{nil, 979, "Thủy Hồn", LEVEL_NPC_EASY, func_npc_getseries, 0, 16, func_npc_getpos},
		{func_npc_proceed, func_npc_getid, func_npc_getname, LEVEL_BOSS_EASY, func_npc_getseries, 1, 1, {1568, 3227}}},
	-- 17
	{1,	{4.5, 0, nil},
		{nil, 988, "Cô Dự  Tẩu", LEVEL_NPC_EASY, -1, 0, 20, func_npc_getpos}},
	-- 18
	{2,	{6, 10, nil},
		{nil, 980, "Thần Tý ", LEVEL_NPC_EASY, func_npc_getseries, 0, 16, func_npc_getpos},
		{func_npc_proceed, func_npc_getid, func_npc_getname, LEVEL_BOSS_EASY, func_npc_getseries, 1, 1, {1568, 3227}}},
	-- 19
	{1,	{4.5, 0, nil},
		{nil, 989, "Chưởng Bát Phương", LEVEL_NPC_EASY, -1, 0, 20, func_npc_getpos}},
	-- 20
	{1,	{6, 0, nil},
		{nil, 985, "Lang bổng", LEVEL_NPC_EASY, -1, 0, 24, func_npc_getpos}},
	-- 21
	{2,	{10.5, 0, nil},
		{nil, 981, "Tranh Hán", LEVEL_NPC_EASY, func_npc_getseries, 0, 16, func_npc_getpos},
		{func_npc_proceed, func_npc_getid, func_npc_getname, LEVEL_BOSS_EASY, func_npc_getseries, 1, 1, {1568, 3227}}},
	-- 22
	{1,	{4.5, 0, nil},
		{nil, 990, "Tiễn Than Thê ", LEVEL_NPC_EASY, -1, 0, 20, func_npc_getpos}},
	-- 23
	{1,	{4.5, 0, nil},
		{nil, 991, "Nhậm Tông Hoành", LEVEL_NPC_EASY, -1, 0, 20, func_npc_getpos}},
	-- 24
	{1,	{7.5, 30, nil},
		{nil, 992, "Đồ Tàn Sinh", LEVEL_NPC_EASY, -1, 0, 20, func_npc_getpos}},
	-- 25
	{2,	{9, 0, nil},
		{nil, 984, "Đao Tử ", LEVEL_NPC_EASY, func_npc_getseries, 0, 16, func_npc_getpos},
		{func_npc_proceed, func_npc_getid, func_npc_getname, LEVEL_BOSS_EASY, func_npc_getseries, 1, 1, {1568, 3227}}},
	-- 26
	{1, {7.5, 0, nil},
		{nil, 986, "Hắc Cân", LEVEL_NPC_EASY, -1, 0, 56, func_npc_getpos}},
	-- 27
	{2, {24, 15, nil},
		{nil, 1006, "Nhiếp Thí Trần", LEVEL_BOSS_EASY, -1, 0, 1, {1568, 3227}},
		{nil, 985, "Lang bổng", LEVEL_NPC_EASY, -1, 0, 16, func_npc_getpos}},
	-- 28
	{1, {0, 0, nil},
		{nil, 993, func_npc_get_eachname, LEVEL_NPC_EASY, -1, 1, 8, func_npc_getpos}},
};

map_hnpc = {
	-- 1
	{1, {2, 0, nil},
		{nil, 1007, "Sương Đao ", LEVEL_NPC_HIGH, -1, 0, 16, func_npc_getpos}},
	-- 2
	{1, {2, 0, nil},
		{nil, 1008, "Phi Sa", LEVEL_NPC_HIGH, -1, 0, 16, func_npc_getpos}},
	-- 3
	{1, {3, 0, nil},
		{nil, 1009, "Sương Liêm", LEVEL_NPC_HIGH, -1, 0, 20, func_npc_getpos}},
	-- 4
	{2, {9, 0, nil},
		{nil, 1007, "Sương Đao ", LEVEL_NPC_HIGH, func_npc_getseries, 0, 16, func_npc_getpos},
		{func_npc_proceed, func_npc_getid, func_npc_getname, LEVEL_BOSS_HIGH, func_npc_getseries, 1, 1, {1568, 3227}}},
	-- 5
	{1, {3, 0, nil},
		{nil, 1010, "Thừa Phong", LEVEL_NPC_HIGH, -1, 0, 20, func_npc_getpos}},
	-- 6
	{1, {5, 0, nil},
		{nil, 1011, "Thủy Hồn", LEVEL_NPC_HIGH, 1, 0, 24, func_npc_getpos}},
	-- 7
	{1, {5, 0, nil},
		{nil, 1012, "Thần Tý ", LEVEL_NPC_HIGH, 3, 0, 24, func_npc_getpos}},
	-- 8
	{2, {9, 15, nil},
		{nil, 1008, "Phi Sa", LEVEL_NPC_HIGH, func_npc_getseries, 0, 16, func_npc_getpos},
		{func_npc_proceed, func_npc_getid, func_npc_getname, LEVEL_BOSS_HIGH, func_npc_getseries, 1, 1, {1568, 3227}}},
	-- 9
	{1, {6, 0, nil},
		{nil, 1013, "Tranh Hán", LEVEL_NPC_HIGH, 2, 0, 32, func_npc_getpos}},
	-- 10
	{1, {6, 0, nil},
		{nil, 1014, "Phá Lang", LEVEL_NPC_HIGH, 4, 0, 32, func_npc_getpos}},
	-- 11
	{2, {12, 0, nil},
		{nil, 1009, "Sương Liêm", LEVEL_NPC_HIGH, func_npc_getseries, 0, 16, func_npc_getpos},
		{func_npc_proceed, func_npc_getid, func_npc_getname, LEVEL_BOSS_HIGH, func_npc_getseries, 1, 1, {1568, 3227}}},
	-- 12
	{1, {9, 0, nil},
		{nil, 1015, "ảnh Côn", LEVEL_NPC_HIGH, 0, 0, 40, func_npc_getpos}},
	-- 13
	{2, {9, 15, nil},
		{nil, 1010, "Thừa Phong", LEVEL_NPC_HIGH, func_npc_getseries, 0, 16, func_npc_getpos},
		{func_npc_proceed, func_npc_getid, func_npc_getname, LEVEL_BOSS_HIGH, func_npc_getseries, 1, 1, {1568, 3227}}},
	-- 14
	{1, {6, 0, nil},
		{nil, 1019, "Giang Trầm Yến", LEVEL_NPC_HIGH, -1, 0, 20, func_npc_getpos}},
	-- 15
	{1, {9, 0, nil},
		{nil, 1016, "Đao Tử", LEVEL_NPC_HIGH, -1, 0, 32, func_npc_getpos}},
	-- 16
	{2, {14, 0, nil},
		{nil, 1011, "Thủy Hồn", LEVEL_NPC_HIGH, func_npc_getseries, 0, 16, func_npc_getpos},
		{func_npc_proceed, func_npc_getid, func_npc_getname, LEVEL_BOSS_HIGH, func_npc_getseries, 1, 1, {1568, 3227}}},
	-- 17
	{1, {6, 0, nil},
		{nil, 1020, "Cô Dự  Tẩu", LEVEL_NPC_HIGH, -1, 0, 20, func_npc_getpos}},
	-- 18
	{2, {12, 20, nil},
		{nil, 1012, "Thần Tý ", LEVEL_NPC_HIGH, func_npc_getseries, 0, 16, func_npc_getpos},
		{func_npc_proceed, func_npc_getid, func_npc_getname, LEVEL_BOSS_HIGH, func_npc_getseries, 1, 1, {1568, 3227}}},
	-- 19
	{1, {6, 0, nil},
		{nil, 1021, "Chưởng Bát Phương", LEVEL_NPC_HIGH, -1, 0, 20, func_npc_getpos}},
	-- 20
	{1, {8, 0, nil},
		{nil, 1017, "Lang bổng", LEVEL_NPC_HIGH, -1, 0, 24, func_npc_getpos}},
	-- 21
	{2, {14, 0, nil},
		{nil, 1013, "Tranh Hán", LEVEL_NPC_HIGH, func_npc_getseries, 0, 16, func_npc_getpos},
		{func_npc_proceed, func_npc_getid, func_npc_getname, LEVEL_BOSS_HIGH, func_npc_getseries, 1, 1, {1568, 3227}}},
	-- 22
	{1, {6, 0, nil},
		{nil, 1022, "Tiễn Than Thê ", LEVEL_NPC_HIGH, -1, 0, 20, func_npc_getpos}},
	-- 23
	{1, {6, 0, nil},
		{nil, 1023, "Nhậm Tông Hoành", LEVEL_NPC_HIGH, -1, 0, 20, func_npc_getpos}},
	-- 24
	{1, {10, 20, nil},
		{nil, 1024, "Đồ Tàn Sinh", LEVEL_NPC_HIGH, -1, 0, 20, func_npc_getpos}},
	-- 25
	{2, {15, 0, nil},
		{nil, 1016, "Đao Tử ", LEVEL_NPC_HIGH, func_npc_getseries, 0, 16, func_npc_getpos},
		{func_npc_proceed, func_npc_getid, func_npc_getname, LEVEL_BOSS_HIGH, func_npc_getseries, 1, 1, {1568, 3227}}},
	-- 26
	{1, {9, 0, nil},
		{nil, 1018, "Hắc Cân", LEVEL_NPC_HIGH, -1, 0, 56, func_npc_getpos}},
	-- 27
	{2, {32, 32, nil},
		{nil, 1038, "Nhiếp Thí Trần", LEVEL_BOSS_HIGH, -1, 1, 1, {1568, 3227}},
		{nil, 1017, "Lang bổng", LEVEL_NPC_HIGH, -1, 0, 16, func_npc_getpos}},
	-- 28
	{1, {0, 0, nil},
		{nil, 1025, func_npc_get_eachname, LEVEL_NPC_HIGH, -1, 1, 8, func_npc_getpos}},
};

map_lo_hidden_npc = {
	{1,	{0, 0, nil}, {nil, {994, 1001}, {func_ladder_getname, 10119}, 75, func_npc_getseries, 1, 1, {1568, 3227}}},
	{1,	{0, 0, nil}, {nil, {994, 1001}, {func_ladder_getname, 10179}, 75, func_npc_getseries, 1, 1, {1568, 3227}}}
};

map_hi_hidden_npc = {
	{1,	{0, 0, nil}, {nil, {1026, 1033}, {func_ladder_getname, 10119}, 95, -1, 1, 1, {1568, 3227}}},
	{1,	{0, 0, nil}, {nil, {1026, 1033}, {func_ladder_getname, 10180}, 95, -1, 1, 1, {1568, 3227}}}
};

--Boss ải Vip
map_new_Ncp = {
	[1] = {nil, 1673, "Tiểu Nhiếp Thí Trần", 95, -1, 1, 1, {1568, 3227}},
	[2] = { nNpcId = 1674, nLevel = 5,	bNoRevive = 1, szName = "Vượt ải_Cổ Bách",	nIsboss = 1,},
	[3] = { nNpcId = 1675, nLevel = 5,	bNoRevive = 1, szName = "Vượt ải_Huyền Giác Đại Sư",	nIsboss = 1,},
	[4] = { nNpcId = 1676, nLevel = 5,	bNoRevive = 1, szName = "Vượt ải_Đường Bất Nhiễm",	nIsboss = 1,},
	[5] = { nNpcId = 1677, nLevel = 5,	bNoRevive = 1, szName = "Vượt ải_Lam Y Y",	nIsboss = 1,},
	[6] = { nNpcId = 1678, nLevel = 5,	bNoRevive = 1, szName = "Vượt ải _Thanh Hiểu Sư Thái",	nIsboss = 1,},
	[7] = { nNpcId = 1679, nLevel = 5,	bNoRevive = 1, szName = "Vượt ải_Chung Linh Tú",	nIsboss = 1,},
	[8] = { nNpcId = 1680, nLevel = 5,	bNoRevive = 1, szName = "Vượt ải_Hà Nhân Ngả",	nIsboss = 1,},
	[9] = { nNpcId = 1681, nLevel = 5,	bNoRevive = 1, szName = "Vượt ải _Đoan Mộc Duệ",	nIsboss = 1,},
	[10] = { nNpcId = 1682, nLevel = 5,	bNoRevive = 1, szName = "Vượt ải_Đạo Thanh Chân Nhân",	nIsboss = 1,},
	[11] = { nNpcId = 1683, nLevel = 5,	bNoRevive = 1, szName = "Vượt ải _Toàn Cơ Tử",	nIsboss = 1,},
};

map_transfer_npc = {
	[1] = { nNpcId = 1684,	bNoRevive = 1, szName = "Vượt ải_Người tiếp dẫn Mật Phòng", szScriptPath = "\\script\\missions\\challengeoftime\\npc\\transfer.lua"},
}

function lo_exp_award(time)
	local min = floor(time / 60);
	if (min >= 25) then
		return 15;
	else
		return floor(172 * (1 - min / 25)) + 10;
	end
end

map_laward_success = {
	lo_exp_award, 0, nil
};

function hi_exp_award(time)
	local min = floor(time / 60);
	if (min >= 25) then
		return 30;
	else
		return floor(233 * (1 - min / 25)) + 20;
	end
end

map_haward_success = {
	hi_exp_award, 0, nil
};

map_random_awards = {
	100000,													
	{0.005, 	{"Tinh Hồng Bảo Thạch",		353}},					
	{0.005, 	{"Lam Thủy Tinh", 			238}},					
	{0.005, 	{"Tử Thủy Tinh", 			239}},					
	{0.005, 	{"Lục Thủy Tinh", 			240}},					
	{0.0005, 	{"Võ Lâm Mật Tịch", 		6, 1, 26, 1, 0, 0}},	
	{0.0005, 	{"Tẩy Tủy Kinh",			6, 1, 22, 1, 0, 0}},	
	{0.2, 		{"Phúc Duyên Lộ (Đại) ",	6, 1, 124, 1, 0, 0}},	
	{0.19587, 	{"Phúc Duyên Lộ (Trung) ", 	6, 1, 123, 1, 0, 0}},	
	{0.18, 	{"Phúc Duyên Lộ (Tiểu) ",	6, 1, 122, 1, 0, 0}},	
	{0.15, 	{"Tiên Thảo Lộ ",			6, 1, 71, 1, 0, 0}},	
	{0.1, 		{"Thiên sơn  Bảo Lộ ",		6, 1, 72, 1, 0, 0}},	
	{0.1, 		{"Bách Quả Lộ ",			6, 1, 73, 1, 0, 0}},	
	{0.05, 	{"Lệnh bài Phong Lăng Độ",		489}},					
};

function get_npc_id(item, index)
	local id = item[NPC_ATTRIDX_ID];
	local id_type = type(id);
	if (id_type == "function") then
		return id(item, index);
	elseif (id_type == "number") then
		return id;
	elseif (id_type == "table") then
		local pos = random(1, getn(id));
		return id[pos];
	end
end

function get_npc_name(item, index)
	local name = item[NPC_ATTRIDX_NAME];
	local name_type = type(name);
	-- DEBUG
--	print(format("get_npc_name(): item is %s", name_type));
	
	if (name_type == "string") then
		return name;
	elseif (name_type == "function") then
		return name(item, index);
	elseif (name_type == "table") then
		local func = name[1];
		return func(item, index);
	else
		return nil;
	end
end

function get_npc_level(item, index)
	-- DEBUG
--	print(format("get_npc_level():%d", item[NPC_ATTRIDX_LEVEL]));
	return item[NPC_ATTRIDX_LEVEL];
end

function get_npc_series(item, index)
	local series = item[NPC_ATTRIDX_SERIES];
	local series_type = type(series);
	if (series_type == "function") then
		return series(item, index);
	elseif (series_type == "number") then
		if (series < 0) then
			local pos = random(1, getn(map_series));
			return map_series[pos];
		else
			return series;
		end
	else
		return nil;
	end
end

function npc_proceed(item)
	local proceed = item[NPC_ATTRIDX_PROCEED];
	local proceed_type = type(proceed);
	if (proceed_type == "function") then
		proceed(item);
	end
end

function get_npc_count(item)
	return item[NPC_ATTRIDX_COUNT];
end

function get_npc_pos(item, index)
	local pos = item[NPC_ATTRIDX_POSITION];
	local pos_type = type(pos);
	if (pos_type == "table") then
		return pos[1], pos[2];
	elseif (pos_type == "function") then
		return pos(item, index);
	else
		return nil;
	end
end

function get_npc_isboss(item)
	return item[NPC_ATTRIDX_ISBOSS];
end

function advanced()
	world = SubWorldIdx2ID(SubWorld);
	return map_isadvanced[world] ~= 0;
end

function current_npc_map()
	if (advanced()) then
		return map_hnpc;
	else
		return map_lnpc;
	end
end

function get_batch_count()
	return getn(current_npc_map());
end

function add_npc(item)
	local npc_count = get_npc_count(item)
	local res_count = 0
	
	for index = 1, npc_count do
		local id = get_npc_id(item, index)
		local level = get_npc_level(item, index)
		local isboss = get_npc_isboss(item, index)
		local series = get_npc_series(item, index)
		local name = get_npc_name(item, index)
		local px, py = get_npc_pos(item, index)
		npc_proceed(item)
		
		-- DEBUG
--		print("AddNpcEx");
--		print(format("id:%d", id));
--		print(format("level:%d", level));
--		print(format("series:%d", series));
--		print(format("isboss:%d", isboss));
--		print(format("name:%s", name));
--		print(format("pos: %d, %d", px, py));

		local npc_index = AddNpcEx(
			id,			-- ID
			level,		-- 等级
			series,		-- 五行
			SubWorld,	-- 地图
			px * 32,	-- X坐标
			py * 32,	-- Y坐标
			1,			-- 不重生
			name,		-- 名字
			isboss);	-- 是否BOSS
		if (npc_index ~= nil and npc_index > 0) then
			res_count = res_count + 1;
			SetNpcDeathScript(npc_index, SCRIPT_NPC_DEATH);
		else
			-- DEBUG
			local msg = format("Failed to AddNpcEx(%d,%d,%d,%d,%d,%d,%d,%s,%d)!!!",
				id, level, series, SubWorld, px, py, 1, name, isboss);
			print(msg);
		end
	end
	
	return res_count;
end

function create_all_npc(npcs)
	local times = npcs[1];
	local count = 0;
	for i = 1, times do
		count = count + add_npc(npcs[i + 2]);
	end
	-- DEBUG
	--print(format("产生了%d只怪", count));
	
	SetMissionV(VARV_NPC_COUNT, count);
	return count;
end

function create_batch_npc(batch)
	local map = current_npc_map();
	npc = map[batch]

	local npc_count = create_all_npc(npc);	
	if batch == GetMissionV(VARV_XIAONIESHICHEN_BATCH) and GetMissionV(VARV_BATCH_MODEL) == 1 then
		add_npc(map_new_Ncp[1])
		SetMissionV(VARV_NPC_COUNT, npc_count + 1);
		WriteLog("Tiểu Nhiếp Thí Trần đã tham gia chiến cuộc!")
		Msg2MSAll(MISSION_MATCH, "Tiểu Nhiếp Thí Trần đã tham gia chiến cuộc!");
	end

	local msg = "<color=metal>Tầng thứ "..batch.." xuất hiện " .. npc_count .. " con quái!<color>";
	Msg2MSAll(MISSION_MATCH, msg);

	if (batch == 11) then
		%tbTalkDailyTask:AddTalkNpc(SubWorldIdx2ID(SubWorld), SubWorldIdx2ID(SubWorld))
	elseif (batch == 21) then
		local nOldPlayerIdx = PlayerIndex
		local tbPlayerList = GetMapPlayerList( -1, 1)
		for i=1,getn(tbPlayerList) do
			PlayerIndex = tbPlayerList[i]
			if ( PlayerIndex > 0 ) then
				local TAB_KML = {
					--{szName="<color=pink>Kim Mã Lệnh", tbProp={6,1,4090}, nCount = 1, nExpiredTime = 1440, nBindState = -2},
				}
	
				--for i = 1,getn(TAB_KML) do
					--tbAwardTemplet:GiveAwardByList(TAB_KML[i], "Phần thưởng Kim Mã Lệnh");
				--end
			end
		end
		PlayerIndex = nOldPlayerIdx
	end
end

function add_transfer_npc()
	local nX,nY, nMapIndex = GetPos()
	basemission_CallNpc(map_transfer_npc[1], SubWorldIdx2ID(nMapIndex),1568*32, 3227*32)
end