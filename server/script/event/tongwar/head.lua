Include("\\script\\event\\tongwar\\headinfo.lua")
Include("\\script\\event\\tongwar\\tongwar_signup.lua")
Include("\\script\\task\\random\\treasure_head.lua");
Include("\\script\\tong\\tong_header.lua");
Include("\\script\\lib\\awardtemplet.lua");
Include("\\script\\dailogsys\\dailogsay.lua")
IL("TONG");
_TONGWAR_CITYOWNER = {}


--如果为nil或0，返回1，否则返回0
function FALSE(value)
	if (value == 0 or value == nil or value == "") then
		return 1
	else
		return nil
	end
end

--创建7城主的临时联盟
function tongwar_create()
	if (getn(_TONGWAR_CITYOWNER) ~= 0 and _TONGWAR_CITYOWNER[1][3] == get_tongwar_season()) then
		return
	end
	local nseason = get_tongwar_season();
	local n_lid = LG_GetFirstLeague(TONGWAR_LGTYPE)
--	if (FALSE(n_lid)) then
--		return
--	end
	for i = 1, 7 do
		_TONGWAR_CITYOWNER[i] = {}
		_TONGWAR_CITYOWNER[i][1] = TONGWAR_CITY[i]
		_TONGWAR_CITYOWNER[i][2] = tongwar_getmember(TONGWAR_CITY[i])
		_TONGWAR_CITYOWNER[1][3] = nseason;
	end
end

--获得某个城市的联盟 返回table
function tongwar_getmember(s_lname)
	local tb_member = {}
	local n_lid = LG_GetLeagueObj(TONGWAR_LGTYPE, s_lname)
	local n_count = LG_GetMemberCount(n_lid)
	for i = 0, (n_count - 1) do
		local tongname, n_job = LG_GetMemberInfo(n_lid, i)
		tb_member[getn(tb_member) + 1] = {tongname, n_job}
	end
	return tb_member
end

--比赛结束后，给7城主按积分及静积分排名次
_TONGWAR_ARRRANK = {};
_TONGWAR_ROLELADDER = {};
function tongwar_bigger(lg1, lg2)
	if (lg1[2] == lg2[2]) then
		return lg1[3] > lg2[3];
	end;
	return lg1[2] > lg2[2];
end;

function tongwar_cityrank()
--对战绩作排序
	for i = 1, 7 do
		_TONGWAR_ARRRANK[i] = {};
		_TONGWAR_ARRRANK[i][1] = _TONGWAR_CITYOWNER[i][1];
		_TONGWAR_ARRRANK[i][2] = LG_GetLeagueTask(TONGWAR_LGTYPE, _TONGWAR_CITYOWNER[i][1], TONGWAR_LGTASK_RESULT);
		_TONGWAR_ARRRANK[i][3] = LG_GetLeagueTask(TONGWAR_LGTYPE, _TONGWAR_CITYOWNER[i][1], TONGWAR_LGTASK_POINT);
		_TONGWAR_ARRRANK[i][4] = LG_GetLeagueTask(TONGWAR_LGTYPE, _TONGWAR_CITYOWNER[i][1], TONGWAR_LGTASK_TONGID);
	end;
	sort(_TONGWAR_ARRRANK, tongwar_bigger);
	for i = 1, 7 do
		LG_ApplySetLeagueTask(TONGWAR_LGTYPE, _TONGWAR_ARRRANK[i][1], TONGWAR_LGTASK_RANK, i, "", "");
	end;
--	gb_SetTask("TONGWAR_STATION", 1, _TONGWAR_ARRRANK[1][4]);
end;

function get_tongwar_phase()
	return gb_GetTask("TONGWAR_STATION", 2);
end;

function tongWar_SelectCity(strCityName, strCityTongName)
	if tongWar_CanSelectCity() ~= 1 then
		return
	end
	if get_tongwar_phase() ~= 1 then
		return
	end
	
	nseason = get_tongwar_season()
	if (FALSE(LG_GetLeagueObj(TONGWAR_LGTYPE, strCityName))) then
		local nLeagueID = LG_CreateLeagueObj()
		LG_SetLeagueInfo(nLeagueID, TONGWAR_LGTYPE, strCityName)
		LG_ApplyAddLeague(nLeagueID, "", "")
		LG_FreeLeagueObj(nLeagueID)
		LG_ApplySetLeagueTask(TONGWAR_LGTYPE, strCityName, TONGWAR_LGTASK_SEASON, nseason);
		
		if (not FALSE(strCityTongName))then
				nMemberID = LGM_CreateMemberObj()
				--设置社团成员的信息(角色名、职位、社团类型、社团名称)
				LGM_SetMemberInfo(nMemberID, strCityTongName, 1, TONGWAR_LGTYPE, strCityName)
				LGM_ApplyAddMember(nMemberID, "", "")
				LGM_FreeMemberObj(nMemberID)
				LG_ApplySetMemberTask(TONGWAR_LGTYPE, strCityName, strCityTongName, TONGWAR_LGMTASK_JOB, 1)
		end
		
		
	end
end

function tongWar_CanSelectCity()
	local szTongName = GetTongName();
	
	if szTongName == nil or szTongName == "" then
		return
	end
	
	if (GetTongFigure() ~= TONG_MASTER) then --判断是否是帮主
		return
	end
	--如果已经有战队了肯定不用选城市
	if not FALSE(LG_GetLeagueObjByRole(TONGWAR_LGTYPE, szTongName)	) then 
		return
	end
	local tb = {}
	for i = 1, 7 do
		if GetCityOwner(i) == szTongName then --没战队且是占城帮会
			return 1
		end
	end
end

function tongWar_ShowSelectCityMenu()
	local szTongName = GetTongName();
	
	if szTongName == nil or szTongName == "" then
		return
	end
	
	if (GetTongFigure() ~= TONG_MASTER) then --判断是否是帮主
		return
	end
	local tb = {}
	for i = 1, 7 do
		local strCityName = GetCityAreaName(i)
		local strCityTongName = GetCityOwner(i)
		tb[strCityTongName] = tb[strCityTongName] or {}
		tinsert(tb[strCityTongName], strCityName)
	end
	local tbCity = tb[szTongName]
	if tbCity then
		local szTitle = "Chọn thành thị muốn đại diện tham dự thi đấu, nếu như quý bang chiếm nhiều hơn một thành thì chỉ được đại diện 1 thành thị tham gia đệ nhất bang"
		local tbOpt = {}
		for i=1, getn(tbCity) do
			
			tinsert(tbOpt, {tbCity[i], tongWar_SelectCity, { tbCity[i], szTongName}})
		end
		CreateNewSayEx(szTitle, tbOpt)
	end
	
end

function tongWar_AddSelectCityOpt(tbOpt)
	
	if tongWar_CanSelectCity() then
		tinsert(tbOpt, 2, "Chọn thành thị muốn đại diện tham dự thi đấu/tongWar_ShowSelectCityMenu")
	end
	
end

function tongWar_Start()
	tongwar_create()
	if (getn(_TONGWAR_CITYOWNER) == 0) then
		CreateTaskSay({"<dec><npc>Võ Lâm Minh Chủ hiệu lệnh: các bang hội chiếm thành ở thất đại thành thị và bang liên minh có thể vào khu vực dành riêng tranh tài với nhau, để phân định xem bang nào sẽ trở thành Võ Lâm Đệ Nhất Bang. Đệ nhất bang sẽ nhận được phần thưởng hậu hĩ và danh hiệu cao quí!","Kết thúc đối thoại/OnCancel"});
		return 
	end;
	
	tongwar_clear_rlpoint();
	
	local nDate = tonumber(GetLocalDate("%y%m%d"));
	local szContent = {"<dec><npc>Cuộc tranh tài Võ Lâm Đệ Nhất Bang sắp sửa bắt đầu. Hiện tại, bang chủ các bang chiếm thành có thể liên minh với các bang không chiếm thành để hợp sức thi đấu. Một khi cuộc tranh tài chính thức diễn ra thì bang hội đã báo danh không thể thay đổi liên minh."};
	if (get_tongwar_phase() == 1) then	--组队
		
		
		tongWar_AddSelectCityOpt(szContent)
		
		
		tinsert(szContent, "Đồng minh gia nhập liên minh bang hội/tongwar_onjoin");
		tinsert(szContent, "Bang hội chiếm thành ở các thành thị /tongwar_cityowner");
		
	elseif (get_tongwar_phase() == 2) then	-- 比赛期间
		
		tinsert(szContent, "Ta muốn tham gia thi đấu/tongwar_want2signup");
		tinsert(szContent, "Xem thành tích liên minh bang hội chiếm thành/tongwar_rank");
		tinsert(szContent, "Bang hội chiếm thành ở các thành thị /tongwar_cityowner");
		
	elseif (get_tongwar_phase() == 3) then	--奖励时间
		
		if (getn(_TONGWAR_ARRRANK) == 0) then
			tongwar_cityrank();
		end;
		tinsert(szContent,"Nhận danh hiệu Võ Lâm Đệ Nhất Bang/tongwar_title_talk");
		tinsert(szContent, "Nhận phần thưởng hoạt động Võ Lâm Đệ Nhất Bang/tongwar_aword_talk");
		tinsert(szContent, "Xem bảng xếp hạng bang hội chiếm thành/tongwar_query");
		tinsert(szContent, "Bang hội chiếm thành ở các thành thị /tongwar_cityowner");
	end;
							
	tinsert(szContent, "Hoạt động 'Võ Lâm Đệ Nhất Bang'/tongwar_detail");
	tinsert(szContent, "Kết thúc đối thoại/OnCancel");
	
	CreateTaskSay(szContent);
end

function tongwar_title_talk() --领取天下第一帮的称号
	if (GetByte(GetTask(TONGWAR_RLTASK_AWARD),1) == get_tongwar_season()) then --帮主称号永久绑定
		Msg2Player("Bạn đã nhận danh hiệu <color=red>Võ Lâm Đệ Nhất Bang<color> rồi.")
		CreateTaskSay({"<dec><npc>Đã nhận danh hiệu <color=red>Võ Lâm Đệ Nhất Bang<color> rồi.", "Kết thúc đối thoại/OnCancel"});
		return
	end;        
	
	local szTongName = GetTong();
	if (FALSE(szTongName)) then
		CreateTaskSay({"<dec><npc>Không đủ điều kiện nhận danh hiệu <color=red>Võ Lâm Đệ Nhất Bang<color>.", "Kết thúc đối thoại/OnCancel"});
		return
	end;           
	
	local nLeagueID = LG_GetLeagueObjByRole(TONGWAR_LGTYPE, szTongName);
	if (FALSE(nLeagueID)) then
		CreateTaskSay({"<dec><npc>Không đủ điều kiện nhận danh hiệu <color=red>Võ Lâm Đệ Nhất Bang<color>.", "Kết thúc đối thoại/OnCancel"});
		return
	end;
	
	local szLeagueName = LG_GetLeagueInfo(nLeagueID);
	
	if (szLeagueName ~= _TONGWAR_ARRRANK[1][1] or FALSE(tongwar_check_ownerright())) then
		CreateTaskSay({"<dec><npc>Chỉ có thành viên bang chiếm thành xếp hạng đầu mới có thể nhận danh hiệu này.", "Kết thúc đối thoại/OnCancel"});
		return
	end;
	
	tongwar_title_award(szLeagueName);
end;

function tongwar_title_award(szlgname)
	SetTask(TONGWAR_RLTASK_AWARD, SetByte(GetTask(TONGWAR_RLTASK_AWARD), 1, get_tongwar_season()));
	if (GetTongMaster() == GetName() and LG_GetLeagueTask(TONGWAR_LGTYPE, szlgname, TONGWAR_LGTASK_MSTITLE) < 1) then
		Msg2Player("Nhận được danh hiệu <color=green>Võ Lâm Minh Chủ<color>");
		CreateTaskSay({"<dec><npc>Chúc mừng bạn nhận được danh hiệu <color=yellow>Võ Lâm Minh Chủ<color>.", "Kết thúc đối thoại/OnCancel"});
		tongwar_addtitle(105);--帮主光环
		tongwar_award_log("Nhận được danh hiệu Võ Lâm Minh Chủ");
		LG_ApplyAppendLeagueTask(TONGWAR_LGTYPE, szlgname, TONGWAR_LGTASK_MSTITLE, 1);
	else
		Msg2Player("Nhận được danh hiệu <color=green>Võ Lâm Đệ Nhất Bang<color>");
		CreateTaskSay({"<dec><npc>Chúc mừng bạn đã nhận được danh hiệu <color=yellow>Võ Lâm Đệ Nhất Bang<color>.", "Kết thúc đối thoại/OnCancel"});
		tongwar_addtitle(106);--帮众光环
		tongwar_award_log("Nhận danh hiệu Võ Lâm Đệ Nhất Bang");
	end;
end;

function tongwar_addtitle(n_title)
	local nDate	= tonumber(GetLocalDate("%m%d"));
	local nDay	= mod(nDate,100)
	local nMon	= floor(nDate/100)
	nMon	= nMon + floor((nDay + 30)/30);
	nDay = mod((nDay + 30),30);
	local nTime	= mod(FormatTime2Number(GetCurServerTime()+30*24*60*60), 100000000)--nMon * 1000000 + nDay * 10000	-- 

	Title_AddTitle(n_title, 2, nTime);
	Title_ActiveTitle(n_title);
	SetTask(1122, n_title)
end;

function tongwar_query()
	local szmsg = "<dec><npc>Trận chung kết Võ Lâm Đệ Nhất Bang đã kết thúc, kết quả như sau: \n"
	for i = 1, 7 do
		szmsg = format("%s - Hạng <color=red>%d<color>: <color=yellow>Tổng điểm bang chiếm thành %s: %d  Điểm thi đấu: %d<color>  <enter>",
												szmsg, i, _TONGWAR_ARRRANK[i][1], _TONGWAR_ARRRANK[i][2], _TONGWAR_ARRRANK[i][3]);
	end;
	CreateTaskSay({szmsg, "Kết thúc đối thoại/OnCancel"});
end;

function OnCancel()
end

function tongwar_cityowner()
	local tb_Opp = {"<dec><npc>Bang hội chiếm thất đại thành thị đã phân định, hãy lựa chọn thành thị muốn xem thông tin:"};
	tb_Opp[getn(tb_Opp) + 1] = "Hôm nay đối thủ là liên minh bang nào/tongwar_enemy";
	for i=1,7 do
		tb_Opp[getn(tb_Opp) + 1] = format("Bang hội chiếm thành %s/#tongwar_cityowner_qur(%d)",
																			TONGWAR_CITY[i],i);
	end
	tb_Opp[getn(tb_Opp) + 1] = "Trở lại/tongWar_Start";

	CreateTaskSay(tb_Opp);
end

function tongwar_cityowner_qur(nSel)
	local cityname = _TONGWAR_CITYOWNER[nSel][1];
	local tb_citymember = _TONGWAR_CITYOWNER[nSel][2];
	local n_lid = LG_GetLeagueObj(TONGWAR_LGTYPE, cityname);
	
	if (FALSE(n_lid)) then
		local szmsg = format("<dec><npc>Thành %s không có liên minh bang hội tham gia cuộc tranh tài 'Võ Lâm Đệ Nhất Bang'.", cityname);
		CreateTaskSay({szmsg, "Trở lại/tongwar_cityowner", "Hủy bỏ /OnCancel"});
		return
	end;
	
	local n_count = LG_GetMemberCount(n_lid);
	if (getn(tb_citymember) ~= n_count) then	--成员在TempTable中，访问时如果确认
																						--成员数不是最新，则刷新下
		_TONGWAR_CITYOWNER[nSel][2] = tongwar_getmember(TONGWAR_CITY[nSel])
		tb_citymember = _TONGWAR_CITYOWNER[nSel][2]
	end
	
	local cityowner = ""
	local citymember = ""
	for i = 1, getn(tb_citymember) do
		if (tb_citymember[i][2] == 1) then
			cityowner = tb_citymember[i][1]
		else
			citymember = format("%s\n    <color=yellow>%s<color>", 
														citymember, tb_citymember[i][1]);
		end
	end
	local szmsg = "";
	if (cityowner == "") then
		szmsg = format("<dec><npc>Thành %s không có liên minh bang hội tham gia cuộc tranh tài 'Võ Lâm Đệ Nhất Bang'.", cityname);
		CreateTaskSay({szmsg, "Trở lại/tongwar_cityowner", "Hủy bỏ /OnCancel"});
		return 
	elseif (citymember == "") then
		szmsg = format("<dec><npc>Bang hội chiếm thành %s là: <color=red>%s<color>, có liên minh là:  \n  <Không có>", 
															cityname, cityowner);
	else
		szmsg = format("<dec><npc>Bang chiếm thành %s là: <color=red>%s<color>, có liên minh là: %s", 
															cityname, cityowner, citymember);
	end
	
	local nResult = LG_GetLeagueTask(n_lid, TONGWAR_LGTASK_RESULT);	--总积分
	local nPoint = LG_GetLeagueTask(n_lid, TONGWAR_LGTASK_POINT);		--净积分
	szmsg = format("%s\n    Tổng điểm liên minh: <color=yellow>%d<color><enter>    Tổng điểm đạt được là: <color=yellow>%d<color>", szmsg, nResult, nPoint);
	CreateTaskSay({szmsg, "Trở lại/tongwar_cityowner", "Hủy bỏ /OnCancel"});
end

function tongwar_onjoin()
	if (FALSE(tongwar_check_ownerright(1))) then
		CreateTaskSay({"<dec><npc>Chỉ có <color=red>bang chủ bang chiếm thành<color> mới có thể lập liên minh bang hội.",
										 "Kết thúc đối thoại/OnCancel"});
		return
	end;
	CreateTaskSay({"<dec><npc>Bang chủ của  bang chiếm thành có thể tổ đội với bang chủ của bang không chiếm thành để liên minh với nhau, có muốn lập liên minh hay không?",
					 				"Xin cho phép gia nhập liên minh bang hội/tongwar_want2join",
					  			"Kết thúc đối thoại/OnCancel"});
end

--判断是不是占城帮的帮主
function tongwar_check_ownerright(bmaster)
	local tongname = GetTongName();
	if (bmaster) then
		-- LLG_ALLINONE_TODO_20070802
		if (GetTongFigure() ~= TONG_MASTER) then --判断是否是帮主
			return nil
		end;
	end;
	local n_lid = LG_GetLeagueObjByRole(TONGWAR_LGTYPE, tongname)
	if (not FALSE(n_lid)) then
		local leaguename = LG_GetLeagueInfo(n_lid)
		if (LG_GetMemberTask(TONGWAR_LGTYPE, leaguename, tongname, TONGWAR_LGMTASK_JOB) == 1) then
			return n_lid
		end
	end

	return nil
end

function tongwar_want2join()
	if (GetTeamSize() <= 1) then
		CreateTaskSay({"<dec><npc>Thật đáng tiếc, tổ đội trống không thể kết nạp liên minh!",
										 "Kết thúc đối thoại/OnCancel"});
		return
	end;
	
	if (IsCaptain() ~= 1) then
		CreateTaskSay({"<dec><npc>Chỉ có <color=red>trưởng nhóm<color> mới có thể kết nạp bang chủ của bang hội khác làm liên minh.", "Kết thúc đối thoại/OnCancel"});
		return
	end;
	
	local tb_teammember = tongwar_check_team();
	if (tb_teammember == nil) then
		return
	end
	
	local szmsg = format("Có muốn kết nạp %d bang dưới đây vào liên minh không?",getn(tb_teammember))
	for i=1,getn(tb_teammember) do
		szmsg = format("%s\n<color=yellow>%s<color>",szmsg,tb_teammember[i]);
	end
	CreateTaskSay({szmsg, "Muốn/tongwar_sure2join", "Không cần!/OnCancel"});
end

function tongwar_sure2join()
	local tb_teammember, tb_rolename, teamtongid = tongwar_check_team();
	if (tb_teammember == nil) then
		return
	end
	local tongname, mytongid = GetTongName();
	local n_lid = LG_GetLeagueObjByRole(TONGWAR_LGTYPE, tongname)
	if (FALSE(n_lid)) then
		return
	end
	local str_lgname = LG_GetLeagueInfo(n_lid)
	local ncityid = TONGWAR_CITYID[str_lgname];
	if (FALSE(ncityid)) then
		print(format("Error!!! CityName(leaguename) Wrong!!%s",str_lgname))
		return
	end;
	for i = 1, getn(tb_teammember) do
		--队友帮会名，队友名，战队名，队长名，队长帮会ID
		--local szParam = tb_teammember[i].." "..tb_rolename[i].." "..str_lgname.." "..GetName()
		local szParam = tostring(teamtongid[i]).." "..tb_rolename[i].." "..ncityid.." "..GetName().." "..mytongid;
		LG_ApplyDoScript(0, "", tb_teammember[i], "\\script\\event\\tongwar\\event.lua", "tongwar_add", szParam , "", "")
	end
end

--检查组对队友是否符合加入联盟的条件
--符合 返回 tab1(帮会名),tab2(帮主名),tab3(帮会id)
--不满足 返回 nil
function tongwar_check_team()
	local teammember = {};
	local tongmaster = {};
	local teamtongid = {};
	local str_capname = GetName();
	local str_captong = GetTongName();
	local teamsize = GetTeamSize();
	local n_capidx = PlayerIndex;
	for i = 2 , teamsize do
		PlayerIndex = GetTeamMember(i);
		local membername = GetName();
		local tongname, tongid = GetTongName();
		local szmsg = "";
		
		if (FALSE(tongid)) then
			PlayerIndex = n_capidx;
			szmsg = format("<dec><npc>Thành viên %s trong nhóm không phải là thành viên bang hội, không thể gia nhập liên minh.",
											 membername);
			CreateTaskSay({szmsg, "Kết thúc đối thoại/OnCancel"});
			return
		end;
		
		if (GetTongFigure() ~= TONG_MASTER) then
			PlayerIndex = n_capidx;
			szmsg = format("<dec><npc>Đối phương không phải là bang chủ, không thể kết nạp liên minh.",
											 tongname, membername, tongname);
			CreateTaskSay({szmsg, "Kết thúc đối thoại/OnCancel"});
			return
		end
		
		--避免重复加入队员
		if (not FALSE(LG_GetLeagueObjByRole(TONGWAR_LGTYPE, tongname))) then
			if (LG_GetLeagueObjByRole(TONGWAR_LGTYPE, str_captong) == LG_GetLeagueObjByRole(TONGWAR_LGTYPE, tongname)) then
				szmsg = format("<dec><npc>Bang hội của %s là %s đã gia nhập liên minh rồi.",
													membername, tongname);
			else
		 		szmsg = format("<dec><npc>Bang hội của %s là %s đã gia nhập liên minh khác, không thể gia nhập liên minh với bang hội của bạn!",
													membername, tongname);
			end;
		 	PlayerIndex = n_capidx;
		 	CreateTaskSay({szmsg, "Kết thúc đối thoại/OnCancel"});
		 	return 
		end
		teammember[i-1] = tongname;
		tongmaster[i-1] = membername;
		teamtongid[i-1] = tongid;
	end
	PlayerIndex = n_capidx
	return teammember, tongmaster, teamtongid
end

function tongwar_calendar()
	local str = "<dec><npc>"
	for i = 1, getn(TONGWAR_CALENDAR) do
		str = format("%s\n%s",str,TONGWAR_CALENDAR[i]);
	end
	CreateTaskSay({str, "Kết thúc đối thoại/OnCancel"});
end

function tongwar_detail()
--VLDNB 11 - Đổi câu thông báo - Modified by DinhHQ - 20120507
	CreateTaskSay({format("<dec><npc>Từ <color=green>%s <color>đến <color=green>%s<color>, ngoại trừ ngày <color=green>18/05/2012<color>, mỗi ngày là 1 trận đấu (mỗi tối của ngày thi đấu  có thời gian chuẩn bị từ <color=green>08: 00~08: 29<color>, thời gian thi đấu là <color=green>08:30~09:30<color>), trong mỗi ngày có 3 trận thi đấu cùng giờ, đồng thời sẽ có một bang hội có lượt không đấu. Mỗi bang hội đã chiếm lĩnh thành thị cùng với liên minh sẽ cùng với <color=green>6<color> thành thị khác thi đấu liên minh.","16/05/2012", "23/05/2012"), 
		"Tra lịch đấu các bang hội chiến thành/tongwar_calendar", "Trở lại/tongWar_Start", "Ta biết rồi!/OnCancel"});
end;

function tongwar_join()
	
end;

function tongwar_enemy()
	local szmsg = ""
	local szTongName = GetTongName();
	if ("" == szTongName) then
		CreateTaskSay({"<dec><npc>Chưa gia nhập bang hội thì không thể tham gia thi đấu.", "Trở về/tongwar_cityowner", "Kết thúc đối thoại/OnCancel"});
		return
	end;
	local HostLeagueID = LG_GetLeagueObjByRole(TONGWAR_LGTYPE, szTongName);
	if (0 == HostLeagueID) then
		CreateTaskSay({"<dec><npc>Bang hội của bạn không gia nhập bất kỳ liên minh nào, không có quyền tham gia thi đấu!", "Trở về/tongwar_cityowner", "Ta biết rồi!/OnCancel"});
		return
	end;
	
	local szHostcityName = LG_GetLeagueInfo(HostLeagueID);
	local szHostTongNames = tongwar_getnamestr(HostLeagueID);
	--Change schedule VLDNB 11 - Modified by DinhHQ - 20120507
	local nDate = tonumber(GetLocalDate("%d"));
	if (nDate ~= 16 and nDate ~= 17 and nDate ~= 19 and nDate ~= 20 and nDate ~= 21 and nDate ~= 22 and nDate ~= 23) then
		szmsg = format("<dec><npc>Hôm nay là ngày %d, không có thi đấu.", nDate);
		CreateTaskSay({szmsg, "Trở về/tongwar_cityowner", "Ta biết rồi!/OnCancel"});
		return
	end;
	
	local szGuestCityName = tongwar_getenemycity(szHostcityName, nDate);
	if (nil == szGuestCityName) then
		szmsg = format("<dec><npc>Hôm nay %s không thi đấu.",szHostcityName);
		CreateTaskSay({szmsg, "Trở về/tongwar_cityowner", "Ta biết rồi!/OnCancel"});
		return
	end;
	
	local GuestLeagueID = LG_GetLeagueObj(TONGWAR_LGTYPE, szGuestCityName);
	local szGuestTongNames = ""
	if not FALSE(GuestLeagueID) then 
		szGuestTongNames = tongwar_getnamestr(GuestLeagueID);
	end
	szmsg = format("<dec><npc>Liên minh của ta (bang chiếm thành %s): %s <enter>    Đối thủ hôm nay (bang chiếm thành %s):  %s", 
										szHostcityName, szHostTongNames,
										szGuestCityName, szGuestTongNames);
	CreateTaskSay({szmsg, "Trở về/tongwar_cityowner", "Ta biết rồi!/OnCancel"});
end;

--Change schedule VLDNB 11 - Modified by DinhHQ - 20120507
TAB_CITYNAME = {"Tương Dương", "Biện Kinh", "Phượng Tường", "Dương Châu", "Lâm An", "Thành Đô", "Đại Lý"};
TAB_CALENDAR = {
	[16] = {5, 4, 0, 2, 1, 7, 6},
	[17] = {4, 3, 2, 1, 7, 0, 5},
	[19] = {3, 0, 1, 7, 6, 5, 4},
	[20] = {2, 1, 7, 6, 0, 4, 3},
	[21] = {0, 7, 6, 5, 4, 3, 2},
	[22] = {7, 6, 5, 0, 3, 2, 1},
	[23] = {6, 5, 4, 3, 2, 1, 0}
};

function tongwar_getenemycity(szCityName, nDate)
	local i;
	local nCount = getn(TAB_CITYNAME);
	local nPos = 0;
	for i = 1, nCount do
		if (szCityName == TAB_CITYNAME[i]) then
			nPos = i;
			break;
		end;
	end;
	
	if (0 == nPos) then
		return nil;
	end;

	local nEnemyCityIdx = TAB_CALENDAR[nDate][nPos];
	if (nEnemyCityIdx == 0) then
		return nil;
	end;
	return TAB_CITYNAME[nEnemyCityIdx];
end;

function tongwar_querycityrecord(szCityName)
	local LeagueID = LG_GetLeagueObj(TONGWAR_LGTYPE, szCityName);
	local nResult = LG_GetLeagueTask(LeagueID, TONGWAR_LGTASK_RESULT);
	local nPoint = LG_GetLeagueTask(LeagueID, TONGWAR_LGTASK_POINT);
	local szmsg = format("<dec><npc>Tổng điểm liên minh bang hội chiếm thành %s: <color=yellow>%d<color><enter>            Tổng điểm chiến đấu đạt được: <color=yellow>%d<color>",
												 szCityName, nResult, nPoint);
	CreateTaskSay({szmsg, "Trở về/tongwar_rank", "Ta biết rồi!/OnCancel"});
end;

function tongwar_getnamestr(LeagueID)	--得到一个城市占领帮会名字的列表；
	local nCount = LG_GetMemberCount(LeagueID);
	local szLeagueName = LG_GetLeagueInfo(LeagueID);
	local i;
	local szNames = "";
	local szTongName = "";
	local nMemberTask = 0;
	for i = 0, nCount - 1 do
		szTongName = LG_GetMemberInfo(LeagueID, i);
		if (LG_GetMemberTask(TONGWAR_LGTYPE, szLeagueName, szTongName, TONGWAR_LGMTASK_JOB) == 1) then
			szNames = "<enter>    <color=red>"..szTongName.."<color>"..szNames;
		else
			szNames = szNames.."<enter>    <color=red>"..szTongName.."<color>";
		end;
	end;
	return szNames;
end;


function tongwar_rank()
	local szTongName = GetTongName();
	if ("" == szTongName) then
		CreateTaskSay({"<dec><npc>Chưa gia nhập bang hội, không thể tham gia thi đấu.", 
											"Kết thúc đối thoại/OnCancel"});
		return
	end;
	
	local HostLeagueID = LG_GetLeagueObjByRole(TONGWAR_LGTYPE, szTongName);
	if (FALSE(HostLeagueID)) then
		CreateTaskSay({"<dec><npc>Bang hội của bạn không gia nhập bất kỳ liên minh nào, không thể tham gia thi đấu!", 
											"Kết thúc đối thoại/OnCancel"});
		return
	end;
	
	local szHostcityName = LG_GetLeagueInfo(HostLeagueID);
	local nResult = LG_GetLeagueTask(HostLeagueID, TONGWAR_LGTASK_RESULT);	--总积分
	local nPoint = LG_GetLeagueTask(HostLeagueID, TONGWAR_LGTASK_POINT);		--净积分
	local nPlayerRecord = GetTask(TONGWAR_RLTASK_TOTALPOINT);
	local tab_auerycity = {};
	tab_auerycity[1] = format("<dec><npc>Tổng điểm liên minh %s: <color=yellow>%d<color><enter>            Tổng điểm chiến đấu đạt được: <color=yellow>%d<color><enter>            Điểm chiến đấu cá nhân: <color=yellow>%d<color><enter>Xem thành thích liên minh khác",
										szHostcityName, nResult, nPoint, nPlayerRecord);
	
	for i = 1, getn(TAB_CITYNAME) do
		local cityname = TAB_CITYNAME[i];
		if (szHostcityName ~= cityname) then
			tab_auerycity[getn(tab_auerycity) + 1] = format("Xem thành tích liên minh %s/#tongwar_querycityrecord([[%s]])", cityname, cityname);
		end;
	end;
	tab_auerycity[getn(tab_auerycity) + 1] ="Trở về/tongWar_Start"
	tab_auerycity[getn(tab_auerycity) + 1] ="Kết thúc đối thoại/OnCancel"
	
	CreateTaskSay(tab_auerycity);
end;

function tongwar_aword_talk()	--这个后期来作
	if (FALSE(tongwar_check_ownerright(1))) then
		CreateTaskSay({"<dec><npc>Chỉ có bang chủ bang chiếm thành mới có thể nhận thưởng", "Ta biết rồi!/OnCancel"});
		return
	end;
	
	local tongname = GetTongName()
	local n_lid = LG_GetLeagueObjByRole(TONGWAR_LGTYPE, tongname)
	local leaguename = LG_GetLeagueInfo(n_lid)
	
	local nRank = LG_GetLeagueTask(TONGWAR_LGTYPE, leaguename, TONGWAR_LGTASK_RANK);
	if (nRank > 7 or nRank < 1) then
		print("rank wrong")
		return
	end;
	
	local szDescribe = "";
	local arr_Remain = {};
	local isFinished = 1;
	for i = 1, getn(TAB_AWORD_GOOD) do
		arr_Remain[i] = TAB_AWORD_GOOD[i][2][nRank] - LG_GetLeagueTask(TONGWAR_LGTYPE, leaguename, LG_TASK_AWORD[i]);
		if (arr_Remain[i] > 0) then 
			szDescribe = format("%s<enter>%s: <color=yellow>%d<color>",
						szDescribe, TAB_AWORD_GOOD[i][1].szName,arr_Remain[i])
			isFinished = 0; 
		end;
	end;
	if (isFinished == 1) then
		CreateTaskSay({"<dec><npc>Đã nhận hết phần thưởng rồi", "Kết thúc đối thoại/OnCancel"});
		return
	end;
	
	
	local tab_AwordItem = {};
	tab_AwordItem = tongwar_getaworditem(nRank, arr_Remain); --生成奖励物品的选项
	if (getn(tab_AwordItem) == 0) then
		--Describe(WULINMENG_NPC.."联盟", 1, "我知道了/OnCancel");
		print("tab_AwordItem wrong!")
		return
	end;
	tinsert(tab_AwordItem, 1, format("<dec><npc>Phần thưởng Võ Lâm Đệ Nhất Bang còn có %s<enter>. Trước khi nhận cần phải <color=red>dọn dẹp hành trang<color>, ngươi muốn nhận phần thưởng nào?",szDescribe))
	CreateTaskSay(tab_AwordItem);
end

--
function tongwar_awordtalk_descript(szDescribe, nRemain, szItemName)
	if (nRemain > 0) then
		szDescribe = szDescribe.."<color=yellow>"..nRemain.."<color>"..szItemName;
	end;
	return szDescribe;
end;

function tongwar_getaworditem(nRank, arr_Remain)	--生成选择奖励选项
	local tab_AwordItem = {};
	
	for i = 1,getn(arr_Remain) do
		if (arr_Remain[i] > 0) then
			tinsert(tab_AwordItem, format("Nhận %s",TAB_AWORD_GOOD[i][1].szName)..format("/#tongwar_aword(%d, %d)",i,nRank));
		end;
	end
	tinsert(tab_AwordItem, "Ta biết rồi!/OnCancel");
	return tab_AwordItem;
end;

function tongwar_aword(nItemType, nRank)
	if (GetTaskTemp(PL_TEMPTASK_SECURITY) == 1) then--防止刷
		return
	end;
	SetTaskTemp(PL_TEMPTASK_SECURITY, 1);
	
	if (FALSE(tongwar_check_ownerright())) then
		SetTaskTemp(PL_TEMPTASK_SECURITY, 0)
		CreateTaskSay({"<dec><npc>Chỉ có bang chủ bang chiếm thành mới có thể nhận thưởng!", "Ta biết rồi!/OnCancel"});
		return
	end;
	
	if (nRank < 1 or nRank > 7) then --排名检查
		SetTaskTemp(PL_TEMPTASK_SECURITY, 0)
		return
	end;
	
	local tongname = GetTongName()
	local n_lid = LG_GetLeagueObjByRole(TONGWAR_LGTYPE, tongname)
	local leaguename = LG_GetLeagueInfo(n_lid)
	local nTotal = TAB_AWORD_GOOD[nItemType][2][nRank];
	local nAwordedCount = LG_GetLeagueTask(TONGWAR_LGTYPE, leaguename, LG_TASK_AWORD[nItemType]); --已经奖励的数量
	local nRemainCount = nTotal - nAwordedCount;

	local nFreeItemCount = CalcFreeItemCellCount();--包裹空隙检查
	local nMaxAwordCount = 60;
	if (nItemType == 2 or nItemType == 3) then
		nMaxAwordCount = 10;
	end;
	local nGiveCount = nRemainCount;
	if (nRemainCount > nMaxAwordCount) then
		nGiveCount = nMaxAwordCount;
	end;
	
	if (nFreeItemCount < nGiveCount and nFreeItemCount < nRemainCount) then
		SetTaskTemp(PL_TEMPTASK_SECURITY, 0);
		CreateTaskSay({"<dec><npc>Hành trang không đủ chỗ trống!", "Ta biết rồi!/OnCancel"});
		return
	end;

	local nResult = LG_ApplyAppendLeagueTask(TONGWAR_LGTYPE, leaguename, LG_TASK_AWORD[nItemType], nGiveCount, "", "");
	local str = "";
	if (nResult == 1) then
		str = format("Bang %s - bang chủ %s nhận %d %s",tongname,GetName(),nGiveCount,TAB_AWORD_GOOD[nItemType][1].szName);
		tongwar_award_log(str);
		Msg2Player(str);
		
		local nItemID;
		local nowdate = tonumber(GetLocalDate("%y%m%d"))
		tbAwardTemplet:GiveAwardByList(TAB_AWORD_GOOD[nItemType][1],"TongWar_Award",nGiveCount);
--		for i = 1, nGiveCount do
--			nItemID = AddItem(TAB_AWORD_GOOD[nItemType][1][1], TAB_AWORD_GOOD[nItemType][1][2], TAB_AWORD_GOOD[nItemType][1][3], 0, 0, 0, 0);
--			if (nItemType == 1) then
--				SetSpecItemParam(nItemID, 1, nowdate)
--				SyncItem(nItemID)
--			elseif (nItemType == 3) then
--				local nExp = 20e8;
--				SetSpecItemParam(nItemID, 1, mod(nExp, 1e8))
--				SetSpecItemParam(nItemID, 2, nExp / 1e8)
--				SyncItem(nItemID)
--			end;
--			
--		end;
		Msg2Player(format(" và %d %s",(nRemainCount - nGiveCount),TAB_AWORD_GOOD[nItemType][1].szName));
		SetTaskTemp(PL_TEMPTASK_SECURITY, 0);
		return
	end;
	CreateTaskSay({"<dec><npc>Nhận phần thưởng thất bại, hãy thử lại lần nữa!", "Ta biết rồi!/OnCancel"});
	tongwar_award_log(str.."Không thành công! Xin hãy thử lại!")
	SetTaskTemp(PL_TEMPTASK_SECURITY, 0);
end;

--写入奖励日志
function tongwar_award_log(str)
	WriteLog("[TONGWAR_AWARD]"..date("%y-%m-%d,%H:%M").."\t"..GetAccount().."\t"..GetName().."\t"..str)
end

--返回当前赛季阶段，1-报名，2-比赛，3-奖励
function tongwar_checkinphase()
	local nphase = gb_GetTask("TONGWAR_STATION", 2);
	return nphase;
end

--返回但前赛季ID
function get_tongwar_season()
	local nseason = gb_GetTask("TONGWAR_STATION", 3);
	return nseason;
end;

--清除上一赛季个人积分
function tongwar_clear_rlpoint()
	local nmyseason = GetByte(GetTask(TONGWAR_RLTASK_AWARD), 4);
	local ncurseaon = get_tongwar_season();
	if (nmyseason ~= ncurseaon) then
		SetTask(TONGWAR_RLTASK_AWARD, SetByte(GetTask(TONGWAR_RLTASK_AWARD), 4, ncurseaon));
		SetTask(TONGWAR_RLTASK_TOTALPOINT, 0);
	end;
end;
