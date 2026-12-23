Include("\\script\\missions\\championship\\head.lua")
Include("\\script\\event\\wulin_final_match\\wulin_watchticket.lua")
Include("\\script\\event\\wulin_final_match\\awardevent.lua")
Include("\\script\\tong\\tong_header.lua");

--武林大会官员
function main()
	--Say("武林大会官员：武林豪杰，逐鹿纷乱之世；天下英雄，齐集紫禁之巅。本次武林大会作为区域预选赛，将会选出90名武林高手作为代表本服的选手参加最终的全区全服武林大会！燃放你的激情，来投入这场轰轰烈烈的武林大会！", 1, "确认/want_bid_option")
	--	wulin_watchticketmain()
	wulin_awardmain()	--武林大会奖励入口
end

function str__findicon(string)
	len = strlen(string)
	for i = 1, len do 
		if (strbyte(string, i) == 93) then
			return 1
		end
	end
	return 0
end

function want_bid_option()
	local optiontab = {}
	if (validateDate(CP_BEGIN_BID_DATE, CP_END_BID_DATE)) then	--在竞选领队的时间时
		talkstr = "Muốn tranh chấp Tổng Lĩnh đội của khu vực à?"
		optiontab = {
						"Xem thời gian kết thúc chọn Tổng lãnh đội/look_endbid",
						"Vào Đấu trường Võ lâm đại hội/transtoplace",
						"ta muốn tranh chấp Tổng lãnh đội khu vực (các Bang chủ) /want_bid",
						"Tra xem tổng vốn thách đấu hiện nay của ta/look_bid_self",
						"Tra xem tình hình thách đấu hiện nay của ta /look_bid_first",
						"Nhận danh hiệu tuyển thủ kiệt xuất /catch_title",
						"Giúp đỡ Võ lâm đại hội/help_championship",
						"Ta sẽ quay lại sau!/OnCancel"
					}
	elseif(tonumber(date("%y%m%d%H")) >= CP_UPTO_TRYOUT) then
		talkstr = "Muốn nhận tư cách tuyển thủ của khu vực à?"	--已经决出总领队
		optiontab = {
						"Báo danh tham gia liên đấu 'kiệt xuất'/regist_freshman",
						"Lãnh lại tiền thách đấu/give_back",
						"Nhận danh hiệu tuyển thủ kiệt xuất /catch_title",
						"Lãnh lại tiền thách đấu (Tổng Lãnh đội) /send_card",
						"Tra xem danh sách tuyển thủ kiệt xuất và tu cách thi đấu/look_card",
						"Giúp đỡ Võ lâm đại hội/help_championship",
						"Ta sẽ quay lại sau!/OnCancel"
			}
	elseif (tonumber(date("%y%m%d%H")) > CP_END_BID_DATE) then
		Say("Hoạt động tranh chấp đã kết thúc! Xin đợi trận dự tuyển Đại hội Võ lâm bắt đầu! Sau này hãy tra xem kết quả. ", 0)
		return
	else
		Say(" Hoạt động Võ lâm đại hội hiện tại chưa bắt đầu! Vui lòng chú ý tin tức thông báo!",0);
		return
	end

	Say(talkstr, getn(optiontab), optiontab)
end

function want_bid()
	if (GetTongFigure() ~= TONG_MASTER) then
		Say("Chỉ có Bang chủ mới có tư cấp tham gia thách đấu, hay là ngươi về đi!", 0);
		return 0
	end
	if(GetLevel() < 90) then
		Say("Đẳng cấp của Bang chủ phải lớn hơn cấp 90 mới có thể tranh chấp Tổng Lãnh đội! Ngươi hãy trở về!", 0)
		return
	end
	local strName = GetName();
	if (str__findicon(strName) == 0) then
		Say("Số tiền mỗi lần đấu thầu là số chẵn 100 vạn, giá thấp nhất là 100 vạn lượng, mỗi lần đấu thầu nhiều nhất là 50 ngàn vạn lượng. ", 2, "Xác nhận/sure_bid", "Hủy bỏ /OnCancel")
	end
end

function sure_bid()
	if (GetTongFigure() ~= TONG_MASTER) then
		Say("Chỉ có Bang chủ mới có tư cấp tham gia thách đấu, hay là ngươi về đi!", 0);
		return 0
	end

	local flag = check_bid_title()
	if (not flag) then  
		return
	end
	AskClientForNumber("bit",1000000,500000000, "Xin nhập số tiền đấu thầu vào:");
end

function check_bid_title()
	biwu_loadfile(LEVELTOP10)
	local name = GetName()
	for i =1 , 10 do 
		topten_name = biwu_getdata(LEVELTOP10, "LevelTop10", "Top"..i)
		if (name == topten_name) then
			Say("Bạn đã vào thế giới thập đại cao thủ, có tư cách tham gia vào Đại hội Võ lâm kiệt xuất! Bạn không thể tranh chức Tổng Lãnh đội! Hãy về đi!", 0)
			return nil
		end
	end
	return 1
end


function bit(fee)
	if( fee < 1000000 ) then
		Say("Giá tranh chức thấp nhất là 100 vạn.", 0);
		return 0
	end
	if( fee > 500000000 ) then
		Say("Mỗi lần tranh chức nhiều nhất là 50 ngàn vạn lượng.", 0);
		return 0
	end
	if( GetCash() < fee ) then
		Say("Bạn không đủ tiền, chuẩn bị đủ hãy tới nhé!", 0);
		return 0
	end
	biwu_loadfile(BID_DATA);
	MasterName = GetName();
	intTongBid = tonumber(biwu_getdata(BID_DATA, MasterName, "Bid"));
	if (not intTongBid) then
		intTongBid = 0
	end
	intfee = floor(fee/1000000)
	if (mod(fee, 1000000) ~= 0) then
		dibs = mod(fee, 1000000)
		fee = intfee * 1000000
		Msg2Player(" Số tiền mỗi lần tranh chức phải là số chẵn 100 vạn, trả lại bạn tiền còn dư!"..dibs.." lượng")
	end
	Pay(fee);
	fee = floor(fee/10000)
	if( intTongBid == 0 ) then
		biwu_setdata(BID_DATA, MasterName, "Bid", intfee);
		biwu_setdata(BID_DATA, MasterName, "MasterName", MasterName);
		biwu_save(BID_DATA);
		cp_saveback_count(fee)
		Ladder_NewLadder(10130, MasterName, intfee, 1);
print("the first bid")
		WriteLog(date("%Y-%m-%d %H:%M:%S").." "..GetAccount()..", ["..GetName().."]tranh chức"..fee.."vạn lượng.");
		Say("Bạn lần đầu đến tranh chức. Số tiền tranh chức lần này là "..fee.."vạn lượng. Hệ thống đã ghi tên, số tiền và tài khoản của bạn, thao tác tham gia tranh chức của bạn đã hoàn thành.",0);
		Msg2SubWorld("Người chơi <color=blue> "..GetName().."<color> Vừa mới tham dự tranh chức Tổng lãnh đội của khu vực")
		return 1
	end
print("bid back bid")
	intTongBid = intTongBid + intfee;
	TongBid = 100 * intTongBid;
	biwu_setdata(BID_DATA, MasterName, "Bid", tostring(intTongBid));
	biwu_setdata(BID_DATA, MasterName, "MasterName", MasterName);
	biwu_save(BID_DATA);
	cp_saveback_count(TongBid)
	Ladder_NewLadder(10130, MasterName, intTongBid, 1);
	WriteLog(date("%Y-%m-%d %H:%M:%S").." "..GetAccount()..", ["..GetName().."]tiếp tục tranh chức"..fee.."vạn lượng. Hiện tổng số tiền là "..TongBid.."vạn lượng.");
		Say("Số tiền tranh chức lần này của bạn là "..fee.."vạn lượng. Hệ thống đã ghi tên, số tiền và tài khoản của bạn, thao tác tham gia tranh chức của bạn đã hoàn thành.Cho đến hiện nay, tổng số tiền tranh chức của bạn là "..TongBid.."vạn lượng.", 0);
		Msg2SubWorld("Người chơi <color=blue> "..GetName().."<color> Vừa mới tham dự tranh chức Tổng lãnh đội của khu vực")
	return 1
end

CP_SENDCARD_OPEN = 5052820
CP_SENDCARD_END = 5060420

function send_card()	--选择是否派发

	sendmonth , senddate , sendhour = look_the_time( CP_SENDCARD_OPEN )
	endmonth , enddate , endhour = look_the_time( CP_SENDCARD_END )
if ( tonumber( date( "%y%m%d%H" ) ) < CP_SENDCARD_OPEN ) then
	Say(" Tổng Lãnh đội còn tư cách đến "..sendmonth.."nguyệt "..senddate.."nhật "..sendhour..", đến"..endmonth.."nguyệt "..enddate.."nhật "..endhour.." kết thúc", 0)
	return
end

if ( tonumber( date( "%y%m%d%H" ) ) > CP_SENDCARD_END ) then
	Say("Tổng lĩnh đội phát quyết tư cách tham gia võ lâm kiệt xuất đã kết thúc, bạn có thể đến tra xem danh danh sách tuyển thủ trận võ lâm kiệt xuất!", 0)
return
end

	local orgindex = PlayerIndex
	biwu_loadfile(BID_LEADER)
	local leader_name = biwu_getdata(BID_LEADER, "Leader_Name", "Name")
	if (GetName() ~= leader_name) then
		Say("Bạn không phải là Tổng Lãnh đội khu vực, không có tư cách chọn tư cách tham gia trận võ lâm kiệt xuất!", 0)
		return
	end
	if ( IsCaptain() ~= 1 ) then
		Say("Bạn không phải là đội trưởng, phải do đội trưởng của nhóm phái ra. ",0);
		return 0
	end
	MemCount = GetTeamSize();
	if ( MemCount <= 1 ) then
		Say("Trong đội của bạn không có thành viên khác, không thể phái ra.",0);
		return 0
	end
	local TeamMembers = "";
	for i = 2, MemCount do
		PlayerIndex = GetTeamMember(i);
		TeamMembers = TeamMembers..","..GetName()
	end
	PlayerIndex = orgindex
	Say("Ngươi muốn phái"..TeamMembers.."Tham gia vòng chung kết? Nếu đẳng cấp dưới 90 sẽ không đủ tư cách thi đấu. Cần <color=yellow>"..endmonth.."nguyệt "..enddate.."nhật "..endhour.." <color> kết thúc.", 2, "Muốn/ensure", "ta đang suy nghĩ /OnCancel"); 
	return
end

function ensure(ncount)	--确认派发
	local tabname = {}
	local ncount = 0
	local orgindex = PlayerIndex
	MemCount = GetTeamSize();
	for i = 1, MemCount do
		PlayerIndex = GetTeamMember(i);
		
		cp_checkmember_title()	--确定当前队员身份
				
		if ( IsCaptain() ~= 1 and GetTask(CP_TASKID_TITLE) ~= 9 and GetLevel() >= 90) then --如果不是队长自己,并且没给过资格
			TeamMemberName = GetName();
			local flag = provide(TeamMemberName);
			if (not flag) then 
				PlayerIndex = orgindex
				Say("Ngươi đã hết quyền phái người tham gia vòng chung kết", 0)
				WriteLog(date("%Y-%m-%d %H:%M:%S,")..GetAccount()..",["..GetName().."] Tổng lãmh đội  mới có tư cách phái người tham gia thi đấu!")
				break 
			end
			nt_settask(CP_TASKID_TITLE, 9)
			Title_AddTitle(19, 1, TITLETIME);	--这样是给自己加还是给队友？
			Title_ActiveTitle( 19 );
			Talk(1, "", "Bạn nhận được danh hiệu tuyển thủ Võ lâm đại hội");
			Msg2SubWorld("Chúc mừng Người chơi ["..GetName().."] đã nhận được tư cách tuyển thủ Võ lâm đại hội ")
			WriteLog(date("%Y-%m-%d %H:%M:%S,")..GetAccount()..",["..GetName().."] Tổng Lãnh đội xét duyệt tư cách thi đấu")
		elseif( IsCaptain() ~= 1 and GetTask(CP_TASKID_TITLE) == 9 ) then
			Msg2Player("bạn đã có tư cách tuyển thủ vòng chung kết")
		elseif( IsCaptain() ~= 1 and GetLevel() < 90 ) then
			Msg2Player("đẳng cấp của bạn chưa đạt đến cấp 90, không thể nhận tư cách tuyển thủ vòng chung kết")
		end
	end
	PlayerIndex = orgindex
end

function provide(MemberName)	--派发资格
	biwu_loadfile(LEADER_MEMBER);
	MemberCount = tonumber(biwu_getdata(LEADER_MEMBER, "LeadMember", "Count"));	--取数，如果开始dat为空会不会有错，需要初始化吧？
	if (not MemberCount) then	--不知道dat为空会返回什么
		MemberCount = 0;
	end
	if ( MemberCount >= 29 ) then
		Say("Số đội thi đấu của khu vực này đã đủ, bạn không thể nhận được tư cách này.", 0);
		return nil
	end
	count = tostring(MemberCount + 1);
	biwu_setdata(LEADER_MEMBER, "LeadMember", "Count", count);	--计数
	biwu_setdata(LEADER_MEMBER, "LeadMember", "Member"..count, MemberName);
	biwu_setdata(LEADER_MEMBER, "LeadMember", "Fact"..count, tostring(GetLastFactionNumber()) )
	biwu_save(LEADER_MEMBER);
	return 1
end

function give_back()
	biwu_loadfile(BID_DATA)
	MasterName = GetName();
	TongBid = tonumber(biwu_getdata(BID_DATA, MasterName, "Bid"));
	if (not TongBid) then
		Say("Bạn chưa tham gia hoạt động tranh tuyển lãnh đội, sao cũng muốn mạo hiểm?", 0)
		return
	end
	biwu_loadfile(BID_LEADER)
	firstname = biwu_getdata(BID_LEADER, "Leader_Name", "Name")
	if (firstname ~= "" and firstname ~= nil and firstname == MasterName) then
		Say("Bạn đã tranh tuyển tư cách Tổng Lãnh đội của khu vực này, không thể trả lại tiền cho bạn!", 0)
		return
	end
	if (TongBid == 0) then
		Say("Số tiền tranh chức mà bạn tranh tuyển, ta đã trả bạn rồi.", 0)
		return
	end
	if (nt_gettask(CP_TASKID_BACKCONT) <= 0) then
		Say("Số tiền tranh chức mà bạn tranh tuyển ta đã trả hết cho bạn rồi.", 0)
		return
	end
	Say("Nếu số tiền lớn hơn 50 ngạn vạn lượng, bạn sẽ được trả tiền mỗi lần lớn nhất là 50 ngàn vạn lượng. Trước khi lãnh hãy xác nhận bạn có thể mang được số tiền này.", 2, "Hiện ta đã lãnh/sure_give_back", "Đợi chút ta quay lại/OnCancel")
end

function sure_give_back()
	biwu_loadfile(BID_DATA)
	MasterName = GetName();
	TongBid = tonumber(biwu_getdata(BID_DATA, MasterName, "Bid"));
	if (not TongBid) then
		Say("Bạn chưa tham gia hoạt động tranh tuyển lãnh đội, sao cũng muốn mạo hiểm?", 0)
		return
	end
	biwu_loadfile(BID_LEADER)
	firstname = biwu_getdata(BID_LEADER, "Leader_Name", "Name")
	if (firstname ~= "" and firstname ~= nil and firstname == MasterName) then
		Say("Bạn đã tranh tuyển tư cách Tổng Lãnh đội của khu vực này, không thể trả lại tiền cho bạn!", 0)
		return
	end
	if (TongBid == 0) then
		Say("Số tiền tranh chức mà bạn tranh tuyển, ta đã trả bạn rồi.", 0)
		return
	end
	if (nt_gettask(CP_TASKID_BACKCONT) <= 0) then
		Say("Số tiền tranh chức mà bạn tranh tuyển ta đã trả hết cho bạn rồi.", 0)
		return
	end

	if (GetCash() > 1500000000) then
		Say("Hình như bạn mang theo quá nhiều tiền, tiền cần trả lại cho bạn ta tạm thời giữ lấy. Đợi đến lúc bạn có thể đựng được tiền rồi hãy đến lãnh.", 0)
		return
	end

	BackBid = TongBid
	if (BackBid > 500) then
		BackBid = 500
		TongBid = TongBid - BackBid
		biwu_setdata(BID_DATA, MasterName, "Bid", tostring(TongBid));
		biwu_save(BID_DATA);
		BackBid = 500 * 1000000
		Earn(BackBid)
		nt_settask(CP_TASKID_BACKCONT, nt_gettask(CP_TASKID_BACKCONT) - 1)
		TongBid = TongBid * 100
		WriteLog(date("%Y%m%d %H:%M:%S")..GetAccount()..",["..GetName().."]nhận được 50 ngàn vạn lượng, còn lại"..TongBid.."vạn lượng chưa trả.")
		Say("Vì số tiền tranh chức của bạn lớn hơn 50 ngàn vạn lượng, ta trả cho bạn 50 ngàn vạn lượng trước, bạn còn lại<color=yellow>"..TongBid.."<color>vạn lượng ở chỗ ta, hãy xác nhận hành trang của bạn có thể chứa đủ tiền rồi hãy quay lại nhận tiền!", 0)
	else
		BackBid = BackBid * 1000000
		biwu_setdata(BID_DATA, MasterName, "Bid", tostring(0))
		biwu_save(BID_DATA);
		Earn(BackBid)
		nt_settask(CP_TASKID_BACKCONT, 0)
		BackBid = BackBid/10000
		WriteLog(date("%Y%m%d %H:%M:%S")..GetAccount()..",["..GetName().."]nhận được tiền trả lại"..BackBid.."vạn lượng, đã trả lại tất cả tiền tranh chức.")
		Say("Ta trả<color=yellow>"..BackBid.."<color>vạn lượng cho bạn, xin nhận lấy!", 0)
	end
end

function catch_title()
	Say("Bạn muốn nhận danh hiệu nào?", 5, "Tổng Lãnh đội/leader", "Thập đại cao thủ thế giới/level_top10", "Võ Lâm Đại hội tuyển thủ /nomal_player", "5 hạng đầu của mỗi Thập đại môn phái/#faction_top5("..GetLastFactionNumber()..")", "Không muốn/OnCancel");
end

function level_top10()	--世界十大领取称号
	biwu_loadfile(LEVELTOP10);
	for i = 1, 10 do
		Name = biwu_getdata(LEVELTOP10, "LevelTop10", "Top"..i);
		if ( GetName() == Name ) then
			nt_settask(CP_TASKID_TITLE, 9)
			Title_AddTitle(8, 1, TITLETIME);
			Title_ActiveTitle( 8 );
			WriteLog(date("%Y%m%d %H:%M:%S")..GetAccount()..",["..GetName().."]đã nhận được danh hiệu Thập đại cao thủ Võ lâm đại hội")
			Msg2Player("Bạn nhận được danh hiệu Thập đại cao thủ Võ lâm đại hội");
			return 1
		end
	end
	Say("Bạn không có tư cách nhận danh hiệu Thập đại cao thủ thế giới.", 0);
	return
end

function faction_top5(factionnumber)	--10大门派前五领取称号
	if( factionnumber < 0 or factionnumber > 9 ) then
		Say("Bạn không phải người của Thập đại môn phái.", 0);
		return
	end
	if( tonumber(date("%y%m%d%H")) < CP_END_TRYOUT ) then
		Say("Trận dự tuyển môn phái hiện chưa kết thúc, chưa tìm ra 5 hạng đứng dầu môn phái, không thể cấp danh hiệu.", 0)
		return
	end
	biwu_loadfile( Faction[factionnumber + 1][1] );
		for i = 1, 5 do
		Name = biwu_getdata(Faction[factionnumber+1][1], Faction[factionnumber+1][2], "Top"..i);
		if ( GetName() == Name ) then
			nt_settask(CP_TASKID_TITLE, 9)
			Title_AddTitle(factionnumber + 9, 1, TITLETIME);
			Title_ActiveTitle(factionnumber + 9);
			WriteLog(date("%Y%m%d %H:%M:%S")..GetAccount()..",["..GetName().."]đạt được"..FactionTitle[factionnumber+1].."danh hiệu");
			Msg2Player("Bạn đạt được"..FactionTitle[factionnumber+1].."danh hiệu");
			return 1
		end
	end
	Say("Bạn không đủ tư cách nhận danh hiệu Cao thủ môn phái Võ lâm đại hội.",0);
	return
end

function nomal_player()
	biwu_loadfile(LEADER_MEMBER)
	count = tonumber(biwu_getdata(LEADER_MEMBER, "LeadMember", "Count"))
	if(not count ) then
		Say("Quan viên Võ lâm kiệt xuất:Tổng Lãnh đội chưa cấp phát tư cách dự tuyển cho bạn, bạn không có tư cách để nhận danh hiệu!", 0)
		return
	end
	local name = GetName()
	for i = 1, count do
		mem_name = biwu_getdata(LEADER_MEMBER, "LeadMember", "Member"..i);
		if (mem_name == name) then
			nt_settask(CP_TASKID_TITLE, 9)
			Title_AddTitle(19, 1, TITLETIME);	--这样是给自己加还是给队友？
			Title_ActiveTitle( 19 );
			WriteLog(date("%Y%m%d %H:%M:%S")..GetAccount()..",["..GetName().."]đã nhận được danh hiệu Tuyển thủ Võ lâm đại hội ");
			Msg2Player("Bạn nhận được danh hiệu Tuyển thủ Võ lâm đại hội");
			return
		end
	end
	Say("Tổng Lãnh đội chưa cấp phát tư cách dự tuyển cho bạn, bạn không thể nhận đặc ân này!", 0)
end

function leader()	--领队领取称号
	biwu_loadfile(BID_LEADER)
	local name = biwu_getdata(BID_LEADER, "Leader_Name", "Name")
	if(GetName() ~= name) then
		Say("Bạn không đủ tư cách nhận danh hiệu Lãnh đội khu vực này.", 0)
		return
	end
	nt_settask(CP_TASKID_TITLE, 9)
	Title_AddTitle(7, 1, TITLETIME);
	Title_ActiveTitle(7);
	WriteLog(date("%Y%m%d %H:%M:%S")..GetAccount()..",["..GetName().."]đã nhận được danh hiệu Tổng Lãnh đội Võ Lâm đại hội");
	Msg2Player("Bạn nhận được Tổng Lãnh đội Võ Lâm đại hội");
end

function look_bid_first()
	local MasterName = Ladder_GetLadderInfo(10130, 1);
	if (not MasterName ) then
		Say("Hiện không có người tranh chức.", 0)
print("no new ladder1")
		return
	end
	if (MasterName == "") then
		Say("Hiện không có người tranh chức.", 0)
print("no new ladder2")
		return
	end
	Say("Hiện người tranh chức người tham gia tranh chức cao nhất là<color=yellow>"..MasterName.."<color> người chơi.", 0)	
end

function look_bid_self()
	local tabmaster = {}
	local flag = 0
	biwu_loadfile(BID_DATA);
	MasterName = GetName();
	TongBid = tonumber(biwu_getdata(BID_DATA, MasterName, "Bid"));
	if( not TongBid ) then
		Say("Bạn chưa tham gia hoạt động tranh chức, có muốn thử không?", 0)
		return
	end
	TongBid = TongBid * 100
	for i = 1, 10 do 
		tabmaster[i] = Ladder_GetLadderInfo(10130, i);
		if (MasterName == tabmaster[i]) then
			flag = i
			break
		end
	end
	if (flag == 0) then
		Say("Số tiền tranh chức của bạn hiện là "..TongBid.."vạn lượng, chưa vào 10 hạng đầu.", 0)
	else
		Say("Số tiền tranh chức của bạn hiện là "..TongBid.."vạn lượng, xếp hạng"..flag..", ", 0)
	end
end

function look_card()
	listtab = {
				"Danh sách Thập đại cao thủ thế giới được tuyển/look_list_topten",
				"5 hạng đầu của mỗi môn phái được tuyển/look_list_factop",
				"Tổng Lãnh đội và các tuyển thủ khác/look_list_member",
				"còn gì đẹp không?/OnCancel"
				}
	Say("Bạn muốn xem danh sách nào? ", getn(listtab), listtab)
end

function look_list_topten()
	biwu_loadfile(LEVELTOP10);
	local topten_mem = {}
	local ncount = 0;
	for i = 1, 10 do
		 name = biwu_getdata(LEVELTOP10, "LevelTop10", "Top"..i);
		 if (name ~= "" and name ~= nil) then
		 	ncount = ncount + 1
		 	topten_mem[ncount] = name.."/OnCancel"	
		 end
	end
	
	if (ncount > 0) then
		Say("Danh sách Thập đại cao thủ thế giới được tuyển như sau: ", getn(topten_mem), topten_mem)
	else
		Say("Danh sách Thập đại cao thủ thế giới hiện chưa xuất hiện. ", 0)
	end
end

function look_list_factop()
	if (tonumber(date("%y%m%d%H")) < CP_END_TRYOUT) then
		Say(" Trận đấu chưa kết thúc, danh sách đủ tư cách được tuyển ở các môn phái chưa xuất hiện. ", 0)
		return
	end
local factab = {"Thiếu Lâm/#look_list_fac(1)", "Thiên Vương/#look_list_fac(2)", "Đường Môn/#look_list_fac(3)", "Ngũ Độc/#look_list_fac(4)", "Nga Mi/#look_list_fac(5)", "Thúy Yên/#look_list_fac(6)", "Cái Bang/#look_list_fac(7)", "Thiên Nhẫn/#look_list_fac(8)", "Võ Đang/#look_list_fac(9)", "Côn Lôn/#look_list_fac(10)" , "Không xem nữa!/OnCancel"}
	Say("Bạn muốn xem danh sách được tuyển của môn phái đó à?", getn(factab), factab)
end

function look_list_fac(nfact)
	local ncount = 0
	biwu_loadfile( Faction[nfact][1] );
	local topfac_mem = {}
	for i = 1, 5 do
		name = biwu_getdata(Faction[nfact][1], Faction[nfact][2], "Top"..i);
		 if (name ~= "" and name ~= nil) then
		 	ncount = ncount + 1
		 	topfac_mem[ncount] = name.."/OnCancel"
		 end
	end
	if (ncount > 0) then
		Say("Quan viên Võ lâm kiệt xuất:"..Faction[nfact][3].."Danh sách môn phái trúng tuyển:", getn(topfac_mem), topfac_mem);
	else
		Say("Quan viên Võ lâm kiệt xuất:"..Faction[nfact][3].."Danh sách trúng tuyển thi đấu dự tuyển môn phái vẫn chưa có.", 0)
	end
end

function look_list_member()
	local member_tab = {}
	biwu_loadfile(BID_LEADER)
	local leader_name = biwu_getdata(BID_LEADER, "Leader_Name", "Name")
	if (leader_name == "" or leader_name == nil) then
		Say("Hiện chưa có Tổng Lãnh đội.", 0)
		return
	end
	biwu_loadfile(LEADER_MEMBER);
	MemberCount = tonumber(biwu_getdata(LEADER_MEMBER, "LeadMember", "Count"));	--取数，如果开始dat为空会不会有错，需要初始化吧？
	if (not MemberCount) then	--不知道dat为空会返回什么
		MemberCount = 0;
		Say("Tổng Lãnh đội<color=yellow> "..leader_name.." <color>Hiện chưa đưa ra bất cứ tư cách nào cho người chơi còn lại.", 0)
		return
	end
	if (MemberCount <= 10) then
		member_tab = member_10_group(1, MemberCount)
		for i =1, getn(member_tab) do
			member_tab[i] = member_tab[i].."/OnCancel"
		end
		Say("Tổng Lãnh đội của khu vực này là<color=yellow>"..leader_name.."<color>, hiện đã đưa ra tư cách tuyển thủ gồm"..MemberCount.."người, danh sách như sau:", getn(member_tab), member_tab)
	else
		member_tab = member_10_group(1, 10)
		for i =1, getn(member_tab) do
			member_tab[i] = member_tab[i].."/#look_list_member1(10)"
		end
		Say("Tổng Lãnh đội của khu vực này là<color=yellow>"..leader_name.."<color>, hiện đã đưa ra tư cách tuyển thủ gồm"..MemberCount.."người, danh sách như sau:", getn(member_tab), member_tab)
	end				
end

function look_list_member1(count)
	local member_tab = {}
	biwu_loadfile(LEADER_MEMBER);
	MemberCount1 = tonumber(biwu_getdata(LEADER_MEMBER, "LeadMember", "Count"));	--取数，如果开始dat为空会不会有错，需要初始化吧？
	MemberCount1 = MemberCount1 - count
	count1 = count + 1
	if (MemberCount1 <= 10) then
		member_tab = member_10_group(count1, MemberCount)
		for i =1, getn(member_tab) do
			member_tab[i] = member_tab[i].."/OnCancel"
		end
		Say("Quan viên Võ lâm kiệt xuất:", getn(member_tab), member_tab)
	else
		count2 = count + 10
		member_tab = member_10_group(count1, count2)
		for i =1, getn(member_tab) do
			member_tab[i] = member_tab[i].."/#look_list_member2(20)"
		end
		Say("Quan viên Võ lâm kiệt xuất:", getn(member_tab), member_tab)
	end				
end

function look_list_member2(count)
	biwu_loadfile(LEADER_MEMBER);
	MemberCount1 = tonumber(biwu_getdata(LEADER_MEMBER, "LeadMember", "Count"));	--取数，如果开始dat为空会不会有错，需要初始化吧？
	count1 = count + 1
	member_tab = member_10_group(count1, MemberCount)
	for i =1, getn(member_tab) do
		member_tab[i] = member_tab[i].."/OnCancel"
	end
	Say("Quan viên Võ lâm kiệt xuất:", getn(member_tab), member_tab)
end


function member_10_group(start, ending)
	biwu_loadfile(LEADER_MEMBER);
	local memtab = {}
	local count = ending - start + 1
	for i = 1, count do
		j = i + start - 1
		memtab[i] = biwu_getdata(LEADER_MEMBER, "LeadMember", "Member"..j);
	end
	return memtab
end

function cp_saveback_count(tol_money)
	if (mod(tol_money, 50000) > 0) then
		back_count = floor(tol_money / 50000) + 1
	else
		back_count = floor(tol_money / 50000)
	end
	nt_settask(CP_TASKID_BACKCONT, back_count)
end

function regist_champion()
Say("Trận dự tuyển Đại hội Võ lâm kiệt xuất đã kết thúc tốt đẹp. Bây giờ có thể đến chỗ ta xem kết quả thi đấu và lãnh danh hiệu tương ứng. Chờ mong Võ lâm đại hội bắt đầu.", 0)
do return end
	if (nt_gettask(CP_TASKID_REGIST) == 9) then
		Say(" Bạn đã từ bỏ tư cách thi đấu dự tuyển các môn phái, không thể tiếp tục báo danh tham gia.", 0)
		return
	end
	
	biwu_loadfile(BID_LEADER )
	local leader_name = biwu_getdata(BID_LEADER, "Leader_Name", "Name")
	if (leader_name ~= "" and leader_name ~= nil) then
		if (GetName() == leader_name) then
			nt_settask(CP_TASKID_TITLE, 9)
		end
	end
	
	biwu_loadfile(LEVELTOP10)
	for i = 1, 10 do
		Name = biwu_getdata(LEVELTOP10, "LevelTop10", "Top"..i);
		if(Name ~= "" and Name ~= nil) then
			if ( GetName() == Name ) then
				nt_settask(CP_TASKID_TITLE, 9)
			end
		end
	end
	
	biwu_loadfile(LEADER_MEMBER)
	count = tonumber(biwu_getdata(LEADER_MEMBER, "LeadMember", "Count"))
	if(not count ) then
	else
		for i = 1, count do
			mem_name = biwu_getdata(LEADER_MEMBER, "LeadMember", "Member"..i);
			if (mem_name ~= "" and mem_name ~= nil) then
				if (mem_name == GetName()) then
					nt_settask(CP_TASKID_TITLE, 9)
				end
			end
		end
	end
	
	if (nt_gettask(CP_TASKID_TITLE) == 9) then		--已经取得决赛圈资格
		Say("Bạn đã nhận được tư cách tuyển thủ, thì đừng tới cướp vị trí nữa!", 0)
		return
	end
	
	if (GetLevel() < 90) then
		Say("Bạn phải đạt được cấp 90 trở lên mới có thể xâm nhập đấu trường Võ lâm đại hội, hãy tiếp tục luyện thêm!", 0)
		return
	end
	
	if (GetLastFactionNumber() == -1) then
		Say("Võ Lâm Minh Chủ có lệnh: Chỉ có người của Thập đại phái được tham gia Đại hội võ lâm, ngươi không môn không phái không thể tham gia. Sau khi gia nhập Thập đại phái mới được tham gia thi đấu!", 0)
		return
	end
	
	if (nt_gettask(CP_TASKID_REGIST) == CP_UPTO_TRYOUT) then
		transtoplace()
	else
		local talkstr = "Báo danh tham gia trận dự tuyển, cần nộp 10 vạn lượng phí báo danh."
		Say(talkstr, 2, "Đây là 10 vạn lượng./sure_regist", "Để ta xem lại/OnCancel")
		return
	end
end

function sure_regist()
	if (GetCash() >= CP_CASH) then
		Pay(CP_CASH)
		
		nt_settask(CP_TASKID_REGIST, CP_UPTO_TRYOUT)
		for i = 1084 , 1092 do
			nt_settask(i, 0)
		end

		transtoplace()
		return
	end
	Say("Bạn không có đủ phí báo danh, đủ 10 vạn hãy quay lại!", 0)

end

function regist_freshman()
	Msg2Player( " đến Sứ giả kiệt xuất báo danh tham gia thi đấu" )
	NewWorld( 176, 1624, 3233 )
end

function look_endbid()
	local endbid_year = floor(CP_END_BID_DATE / 1000000)
	local endbid_month = mod(floor(CP_END_BID_DATE / 10000), 100)
	local endbid_date = mod(floor(CP_END_BID_DATE / 100), 100)
	local endbid_hour = mod(CP_END_BID_DATE,100)
	Say(" Tổng Lãnh đội có tư cách đến"..endbid_month.."nguyệt "..endbid_date.."nhật "..endbid_hour.." giờ kết thúc, thời gian hiện giờ là "..date("d ngày% %m tháng %Y năm H giờ "), 0)	
end

function look_the_time( THETIME )
	local the_year = floor(THETIME / 1000000)
	local the_month = mod(floor(THETIME / 10000), 100)
	local the_date = mod(floor(THETIME / 100), 100)
	local the_hour = mod(THETIME,100)
	return	the_month, the_date, the_hour
end

function cp_checkmember_title()

		biwu_loadfile(BID_LEADER)
		Name = biwu_getdata(BID_LEADER, "Leader_Name", "Name")
		if (GetName() == Name) then
			nt_settask(CP_TASKID_TITLE, 9)
		end

		factionnumber = GetLastFactionNumber()
		biwu_loadfile( Faction[factionnumber + 1][1] );
		for i = 1, 5 do
			Name = biwu_getdata(Faction[factionnumber+1][1], Faction[factionnumber+1][2], "Top"..i);
			if ( GetName() == Name ) then
				nt_settask(CP_TASKID_TITLE, 9)
			end
		end
		
		biwu_loadfile(LEVELTOP10);
		for i = 1, 10 do
			Name = biwu_getdata(LEVELTOP10, "LevelTop10", "Top"..i);
			if ( GetName() == Name ) then
				nt_settask(CP_TASKID_TITLE, 9)
			end
		end
end