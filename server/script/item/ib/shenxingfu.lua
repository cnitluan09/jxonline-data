-- ITEM: Thần Hành Phù
-- Editor by AloneScript

Include("\\script\\battles\\battlehead.lua")
Include("\\script\\lib\\file.lua");
Include("\\script\\lib\\string.lua");
Include("\\script\\global\\forbidmap.lua");
Include("\\script\\missions\\sevencity\\war.lua")
Include("\\script\\global\\playerlist.lua")
Include("\\script\\item\\ib\\headshenxingfu.lua")
Include("\\script\\dailogsys\\dailogsay.lua")

function main(sel)
	
	if (IsDisabledUseTownP() == 1 or GetTaskTemp(200) == 1 ) or ( SubWorldIdx2ID( SubWorld ) >= 387 and SubWorldIdx2ID( SubWorld ) <= 395)then
		Msg2Player("Hiện tại ngươi không thể sử dụng \"Thần Hành Phù\".");
		return 1
	end
	
	local nSubWorldID = GetWorldPos();
	if (nSubWorldID >= 375 and nSubWorldID <= 386) then
		Msg2Player("Bản đồ hiện tại ngươi đang đứng thuộc khu vực đặc thù, không thể sử dụng \"Thần Hành Phù\".");
		return 1
	end
	
	if (nSubWorldID >= 416 and nSubWorldID <= 511) then
		Msg2Player("Bản đồ hiện tại ngươi đang đứng thuộc khu vực đặc thù, không thể sử dụng \"Thần Hành Phù\".");
		return 1
	end
	
	if (nSubWorldID == 44 or nSubWorldID == 197 or nSubWorldID == 208 or nSubWorldID == 209 or nSubWorldID == 210 or nSubWorldID == 211 or nSubWorldID == 212 or (nSubWorldID >= 213 and nSubWorldID <= 223)	or nSubWorldID == 336 or nSubWorldID == 341 or nSubWorldID == 342	or nSubWorldID == 175	or nSubWorldID == 337	or nSubWorldID == 338 or nSubWorldID == 1009 or nSubWorldID == 339 or ( nSubWorldID >= 387 and  nSubWorldID <= 395 ) )then 
		Msg2Player("Bản đồ hiện tại ngươi đang đứng thuộc khu vực đặc thù, không thể sử dụng \"Thần Hành Phù\".");
		return 1
	end;

	--卫国战争之烽火连城地图，不能使用
	if (CheckAllMaps(nSubWorldID) == 1) then
		Msg2Player("Bản đồ hiện tại ngươi đang đứng thuộc khu vực đặc thù, không thể sử dụng \"Thần Hành Phù\".");
		return 1
	end;
	
	if (GetLevel() < 5) then
		Say("Người chơi phải đạt đẳng cấp 5 trở lên mới có thể sử dụng Thần Hành Phù.", 0);
		return 1
	end;

	local tbOpt = {"Có thể thiết lập điểm hồi sinh, và cũng có thể di chuyển đến một nơi thành thị, thị trấn,... nào đó được chỉ định."}
		tinsert(tbOpt, "Rời khỏi./no")
		tinsert(tbOpt, "Thiết đặt điểm hồi sinh, lần sau nếu đại hiệp sử dụng thổ địa phù sẽ đến nơi này/set_backpos")
		tinsert(tbOpt, "Sử dụng thuật thần hành có thể đưa đại hiệp đến thành thị thôn trấn chỉ định/gototown")
		tinsert(tbOpt, "Đi đến vị trí khác/#tbVNGWORDPOS:GotoOtherMap()")
	CreateTaskSay(tbOpt)
	return 1	
end;

tab_RevivePos = {
	[1] = {	--"成都"
		{"Thành Đô đông", 6, 11},{"Thành Đô tây", 7, 11},{"Thành Đô nam", 8, 11},{"Thành Đô bắc", 9, 11},{"Thành Đô trung tâm", 5, 11}
	},
	[2] = {	--"襄阳"
		{"Tương Dương đông", 30, 78},{"Tương Dương tây", 32 , 78},{"Tương Dương nam", 31, 78},{"Tương Dương bắc", 33, 78},{"Tương Dương trung tâm", 29, 78}
	},
	[3] = {	--"凤翔"
		{"Phượng Tường đông", 1, 1},{"Phượng Tường tây", 2, 1},{"Phượng Tường nam", 3, 1},{"Phượng Tường bắc", 4, 1},{"Phượng Tường trung tâm", 0, 1}
	},
	[4] = {	--"大理"
		{"Đại lý bắc", 64, 162},{"Đại lý trung tâm", 63, 162}
	},
	[5] = {	--"汴京"
		{"Biện Kinh đông", 24, 37},{"Biện Kinh tây", 25, 37},{"Biện Kinh nam", 24, 37},{"Biện Kinh bắc", 26, 37},{"Biện Kinh trung tâm", 23, 37}
	},
	[6] = {	--"扬州"
		{"Dương Châu đông", 35, 80},{"Dương Châu tây", 38, 80},{"Dương Châu nam", 37, 80},{"Dương Châu bắc", 36, 80},{"Dương Châu trung tâm", 34, 80}
	},
	[7] = {	--"临安"
		{"Lâm An đông", 68, 176},{"Lâm An nam", 67, 176},{"Lâm An bắc", 69, 176}
	},
	[8] = {	--"村庄"
		{"Ba Lăng huyện", 19, 53},{"Giang Tân Thôn", 10, 20},{"Vĩnh Lạc trấn", 43, 99},{"Chu Tiên trấn", 45, 100},{"Đạo Hương thôn", 47, 101},{"Long Môn trấn", 55, 121},{"Thạch Cổ trấn", 59, 153},{"Long Tuyền thôn", 65, 174},{"Tây Sơn thôn", 1, 175}
	},
	[9] = {	--"门派"
		{"Thiên Vương Bang", 21, 59},{"Thiếu Lâm phái", 52, 103},{"Đường Môn", 15, 25},{"Ngũ Độc Giáo", 71, 183},{"Nga My phái", 13, 13},{"Thúy Yên môn", 61, 154},{"Thiên Nhẫn giáo", 28, 49},{"Cái Bang", 53, 115},{"Võ Đang phái", 40, 81},{"Côn Lôn phái", 58, 131}
	},
};
--设定重生点（选城市）
function set_backpos()
	for i = 1, getn(tbBATTLEMAP) do 
		if ( nMapId == tbBATTLEMAP[i] ) then
			Msg2Player("Lúc này bạn không thể sử dụng vật phẩm này");
			return 1;
		end
	end	
	
	local tab_Content = {
		"Rời khỏi./no",
		"Thành Đô/#setpos_step2(1)",
		"Tương Dương/#setpos_step2(2)",
		"Phượng Tường/#setpos_step2(3)",
		"Đại Lý/#setpos_step2(4)",
		"Biện Kinh/#setpos_step2(5)",
		"Dương Châu/#setpos_step2(6)",
		"Lâm An/#setpos_step2(7)",
		"Thôn trang/#setpos_step2(8)",
		"môn phái/#setpos_step2(9)"
	}
	Say("Thiết đặt điểm hồi thành cho lần sau sử dụng thổ địa phù.", getn(tab_Content), tab_Content);
end;

--选地点
function setpos_step2(nIdx)
	local tab_Content = {};
	for i = 1, getn(tab_RevivePos[nIdx]) do
		tinsert(tab_Content, tab_RevivePos[nIdx][i][1].."/#setpos_step3( "..nIdx..","..i..")");
	end;
	tinsert(tab_Content, "Rời khỏi./no");
	Say("Thiết đặt điểm hồi thành cho lần sau sử dụng thổ địa phù.", getn(tab_Content), tab_Content);
end;

--选地点
function setpos_step3(nIdx, nSubIdx)
	SetRevPos(tab_RevivePos[nIdx][nSubIdx][3], tab_RevivePos[nIdx][nSubIdx][2]);
	Say("Thiết lập thành công điểm hồi sinh "..tab_RevivePos[nIdx][nSubIdx][1], 0);
	Msg2Player("Thiết lập thành công điểm hồi sinh "..tab_RevivePos[nIdx][nSubIdx][1]);
end;

--回城
function gototown()
	
	local tab_Content = {
		"Rời khỏi./no",
		"Thành thị /gopos_step2town",
		"Thôn trang/#gopos_step2(8)",
		"môn phái/#gopos_step2(9)",
		"Bản đồ luyện công (dưới 90)/MapsTrain",
		"Bản đồ luyện công (trên 90)/#gopos_step2lv90()",
		"Chiến trường Tống Kim/gopos_step2battle",
		"Chiến trường Thất Thành Đại Chiến/gopos_sevencityfield"
	}
	Say("Hãy chọn nơi ngươi muốn di chuyển đến đó.", getn(tab_Content), tab_Content);
end;


function gopos_step2town()
	local tab_Content = {
		"Rời khỏi./no",
		"Thành Đô/#gopos_step2(1)",
		"Tương Dương/#gopos_step2(2)",
		"Phượng Tường/#gopos_step2(3)",
		"Đại Lý/#gopos_step2(4)",
		"Biện Kinh/#gopos_step2(5)",
		"Dương Châu/#gopos_step2(6)",
		"Lâm An/#gopos_step2(7)",
	}
	Say("Hãy chọn nơi ngươi muốn di chuyển đến đó.", getn(tab_Content), tab_Content);
end

--神行符－－－－第二步
function gopos_step2(nIdx)
	local tab_Content = {};
	for i = 1, getn(tab_RevivePos[nIdx]) do
		tinsert(tab_Content, tab_RevivePos[nIdx][i][1].."/#gopos_step3( "..nIdx..","..i..")");
	end;
	tinsert(tab_Content, "Rời khỏi/no");
	Say("Hãy chọn nơi ngươi muốn di chuyển đến đó.", getn(tab_Content), tab_Content);
end;

--神行符－－－－第三步
function gopos_step3(nIdx, nSubIdx)
	local file = [[\settings\RevivePos.ini]];
	ini_loadfile(file, 0)
	local szData = ini_getdata(file, tab_RevivePos[nIdx][nSubIdx][3], tab_RevivePos[nIdx][nSubIdx][2]);

	local szArr = split(szData);
	local nPosX = floor(tonumber(szArr[1]) / 32);
	local nPosY = floor(tonumber(szArr[2]) / 32);
	
	if (not nPosX or not nPosY) then
		return
	end;
	NewWorld(tab_RevivePos[nIdx][nSubIdx][3], nPosX, nPosY)
	SetFightState(0);
	Msg2Player("Hãy ngồi yên, chúng ta đi đến "..tab_RevivePos[nIdx][nSubIdx][1].." nào!");
end;


tab_lv90map = {
		-- {875,1576,3177	,"Hắc Sa động",},
		{322,1589,3164	,"Trường Bạch Sơn Bắc",},
		{321,967,2313	,"Trường Bạch Sơn Nam",},
		{75,1811,3012	,"Khoả Lang động",},
		{225,1474,3275	,"Sa Mạc Mê Cung 1",},
		{226,1560,3184	,"Sa Mạc Mê Cung 2",},
		{227,1588,3237	,"Sa Mạc Mê Cung 3",},
		{336,1124,3187	,"Phong Lăng độ",},
		{340,1845,3438	,"Mạc Cao Quật",},
		{144,1691,3020	,"Dược Vương động tầng 4",},
		{93,1529,3166	,"Tiến Cúc Động Mật Cung",},
		{124,1675,3418	,"Cán Viên Động Mê Cung",},
		{152,1672,3361	,"Tuyết Báo Động Tầng 8",},
        -- {917,1816,3392	,"Phách Huyết Cốc",},
		-- {918,1816,3392	,"ác Nhân Cốc",},
		-- {919,1608,3168	,"Thực Cốt Nhai",},
		-- {920,1608,3168	,"Hắc Mộc Nhai",},
		-- {921,1560,3104	,"Thiên Phụ Sơn",},
		-- {922,1560,3104	,"Bàn Long Sơn",},
		-- {923,2008,4080	,"Địa Mẫu Sơn",},
		-- {924,2008,4080	,"Uyển Phượng Sơn",},
		-- {949,1602,3199	,"Mê Cung Kiếm Gia",},
		-- {950,1592,3195	,"ác Lang Cốc",},
--		{325,1569,3086	,"金方报名处",},
--		{325,1541,3178	,"宋方报名处",},
	}

function gopos_step2lv90(ns, ne)
	if (not ns) then
		ns_1 = 1;
		ne_1 = 7;
	else
		ns_1 = ns;
		ne_1 = ne;
	end
	
	if (ne_1 - ns_1 > 6) then
		ne_1 = ns_1 + 6;
	end
	
	local n_count = getn(tab_lv90map);
	
	local tab_Content = {};
	for i = ns_1, ne_1 do
		tinsert(tab_Content, tab_lv90map[i][4].."/#gopos_step3lv90( "..i..")");
	end
	
	if (ns_1 ~= 1) then
		tinsert(tab_Content, "Trang trước/#gopos_step2lv90( 1,"..(ns_1-1)..")");
	end
	
	if (ne_1 < n_count) then
		tinsert(tab_Content, "Trang kế/#gopos_step2lv90( "..(ne_1+1)..","..n_count..")");
	end
	
	tinsert(tab_Content, "Rời khỏi./no");
	Say("Hãy chọn nơi ngươi muốn di chuyển đến đó.", getn(tab_Content), tab_Content);
end


function gopos_step3lv90(nIdx)
	NewWorld(tab_lv90map[nIdx][1], tab_lv90map[nIdx][2], tab_lv90map[nIdx][3])
	SetFightState(1);
	Msg2Player("Hãy ngồi yên, chúng ta đi đến "..tab_lv90map[nIdx][4].." nào!");
end


function gopos_step2battle()
	if ( GetLevel() < 40 ) then
		Talk( 1, "", "Chiến Trường Tống Kim gian khổ khốc liệt, ngươi chưa đạt đến cấp 40 hãy về luyện thêm rồi hãy tính." );
	else
		Say ( "Trong Chiến Trường Tống Kim, bên lợi thế về số người tuy có chiếm ưu thế nhưng sẽ nhận được điểm tích lũy ít hơn, các hạ muốn chọn báo danh bên nào?", 3, "Vào điểm báo danh phe Tống (T)/#DoRescriptFunc(1)", "Vào điểm báo danh phe Kim (K)/#DoRescriptFunc(2)","Để ta suy nghĩ lại./no" );
	end;
end

function gopos_sevencityfield()
	Say("Ngươi muốn đi chiến trường nào của Thất Thành Đại Chiến?", 8,
		"Chiến trường Thành Đô/#goto_sevencityfield(1)",
		"Chiến trường Biện Kinh/#goto_sevencityfield(2)",
		"Chiến trường Đại Lý/#goto_sevencityfield(3)",
		"Chiến trường Phượng Tường/#goto_sevencityfield(4)",
		"Chiến trường Lâm An/#goto_sevencityfield(5)",
		"Chiến trường Tương Dương/#goto_sevencityfield(6)",
		"Chiến trường Dương Châu/#goto_sevencityfield(7)",
		"Để ta suy nghĩ lại./Cancel")
end

function goto_sevencityfield(nIndex)
	local player = PlayerList:GetPlayer(PlayerIndex)
	local tbErr = {}
	if (BattleWorld:CheckMapPermission(player, tbErr) == 0) then
		player:Say(tbErr.Msg)
		return
	end
	local nMapId = FIELD_LIST[nIndex]
	BattleWorld:Transfer(player, nMapId)
end

function DoRescriptFunc(nSel)
	if ( GetLevel() < 120 ) then
		Talk( 1, "", "Chiến Trường Tống Kim gian khổ khốc liệt, ngươi chưa đạt đến cấp 120 hãy về luyện thêm rồi hãy tính." );
		return
	end
	
	local tbsongjin_pos = {1540,3180};	--宋方坐标点
	local szstr = "Phe Tống (T)";
	if (nSel == 2) then
		tbsongjin_pos = {1567,3087};
		szstr = "Phe Kim (K)";
	end;
	-- szstr = ""
	if ( GetLevel() >= 40 and GetLevel() < 80 ) then
		NewWorld(323, tbsongjin_pos[1], tbsongjin_pos[2]);
		-- SetProtectTime(18*3) --Thời gian 3 giây bảo vệ người chơi
		-- AddSkillState(963, 1, 0, 18*3)
		SetFightState(0);
		DisabledUseTownP(0); -- Không cho phép sử dụng Thần Hành Phù
		Msg2Player( "Đã đến nơi báo danh Chiến Trường Tống Kim (sơ cấp) "..szstr.."!" );
	elseif ( GetLevel() >= 80 and GetLevel() < 120 ) then
		NewWorld(324, tbsongjin_pos[1], tbsongjin_pos[2]);
		-- SetProtectTime(18*3) --Thời gian 3 giây bảo vệ người chơi
		-- AddSkillState(963, 1, 0, 18*3)
		SetFightState(0);
		DisabledUseTownP(0); -- Không cho phép sử dụng Thần Hành Phù
		Msg2Player( "Đã đến nơi báo danh Chiến Trường Tống Kim (trung cấp) "..szstr.."!" );
	else
		NewWorld(325, tbsongjin_pos[1], tbsongjin_pos[2]);
		-- SetProtectTime(18*3) --Thời gian 3 giây bảo vệ người chơi
		-- AddSkillState(963, 1, 0, 18*3)
		SetFightState(0);
		DisabledUseTownP(0); -- Không cho phép sử dụng Thần Hành Phù
		Msg2Player( "Đã đến nơi báo danh Chiến Trường Tống Kim (cao cấp) "..szstr.."!" );
	end
end

-- Bổ sung bản đồ luyện công cho phiên bản cày cuốc @ by AloneScript
MAPTRAIN=
{
	-- [10] =
	-- {
	
	-- },

	[20] = --Bản đồ luyện công cấp 20
	{
		{19, 3102, 3963, "Kiếm Các Tây Nam"},
		{7, 2276, 2825, "Tần Lăng tầng 1"},
	},
	
	[30] = --Bản đồ luyện công cấp 30
	{
		{193, 1938, 2845, "Vũ Di Sơn"},
		{170, 1612, 3187, "Thổ Phỉ Động"},
	},
	
	[40] = --Bản đồ luyện công cấp 40
	{
		{21, 2622, 4502, "Thanh Thành Sơn"},
		{167, 1575, 3239, "Điểm Thương Sơn"},
	},
	
	[50] = --Bản đồ luyện công cấp 50
	{
		{182, 1777, 2982, "Nghiệt Long Động"},
		{164, 1611, 3187, "Thiên Tâm Tháp"},
	},
	
	[60] = --Bản đồ luyện công cấp 60
	{
		{79, 1600, 3206, "Tương Dương Nha Môn Mật Đạo",},
		{56, 1516, 3443, "Hoành Sơn Phái",},
		{166, 1649, 3231, "Thiên Tâm Tháp tầng 3",},
	},
	
	[70] = --Bản đồ luyện công cấp 70
	{
		{319, 1630, 3587, "Lâm Du Quan"},
		{123, 1702, 3350, "Lão Hổ Động"},
		{206, 1603, 3215, "Tần Lăng tầng 2"},
	},
	
	[80] = --Bản đồ luyện công cấp 80
	{
		{224, 1622, 3118, "Sa Mạc địa biểu"},
		{198, 1521, 2947, "Thanh Khê Động"},
		{320, 1147, 3123, "Chân núi Trường Bạch"},
		{181, 1425, 2999, "Lưỡng Thủy Động"},
		{201, 1616, 3195, "Băng Hà Động"},
	},
}

function MapsTrain()
	local tbOption = {"Hãy lựa chọn bản đồ luyện công cần đến?"}
	-- tinsert(tbOption, "Đến bản đồ luyện công cấp 10/#GotoMapTrainLevel(10)")
	tinsert(tbOption, "Đến bản đồ luyện công cấp 20/#GotoMapTrainLevel(20)")
	tinsert(tbOption, "Đến bản đồ luyện công cấp 30/#GotoMapTrainLevel(30)")
	tinsert(tbOption, "Đến bản đồ luyện công cấp 40/#GotoMapTrainLevel(40)")
	tinsert(tbOption, "Đến bản đồ luyện công cấp 50/#GotoMapTrainLevel(50)")
	tinsert(tbOption, "Đến bản đồ luyện công cấp 60/#GotoMapTrainLevel(60)")
	tinsert(tbOption, "Đến bản đồ luyện công cấp 70/#GotoMapTrainLevel(70)")
	tinsert(tbOption, "Đến bản đồ luyện công cấp 80/#GotoMapTrainLevel(80)")
	tinsert(tbOption, "Ta không muốn đi đâu nữa./no")
	CreateTaskSay(tbOption)
end

function GotoMapTrainLevel(nMapLevel)
	if (GetLevel() < nMapLevel) then
		Talk(1,"", "Đẳng cấp của bạn không phù hợp với bản đồ luyện công này")
	return end
	
	if not MAPTRAIN[nMapLevel] then
		print("Map level not value!")
	return end
	
	local tbOpt = {"Bạn muốn đi đến bản đồ luyện công nào?"}
	for i = 1, getn(MAPTRAIN[nMapLevel]) do
		tinsert(tbOpt, format("%s/#GoToNewWorld(%d,%d,%d)",MAPTRAIN[nMapLevel][i][4], MAPTRAIN[nMapLevel][i][1], MAPTRAIN[nMapLevel][i][2], MAPTRAIN[nMapLevel][i][3]))
	end
	tinsert(tbOpt, "Ta không muốn đi đâu cả./no")
	CreateTaskSay(tbOpt)
end

function GoToNewWorld(nMap,nX,nY)
	local nGo = NewWorld(nMap, nX, nY)
	if (nGo == 1) then
		Msg2Player("Xin hãy ngồi yên, chúng ta đi đến bản đồ luyện công!");
		SetFightState(1);
		SetProtectTime(18*3);
	else
		Msg2Player("Di chuyển đến bản đồ luyện công thất bại!");
	end
end

function no()
end
