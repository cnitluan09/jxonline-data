--Include("\\script\\missions\\finalmatch\\wl_watchmatch.lua")
--Include("\\script\\missions\\finalmatch\\head.lua")
--GetExtPoint(1) == date(%y%m%d)	--050704
--PayExtPoint(extpoint, count);
GUANFANGRENYUAN = 5555
ZHANDIJIZHE = 4444
function main( nItemIdx )
SetLogoutRV(1);		--断线与死亡为一个重生点
	local extpoint = GetExtPoint(1)
	if ( extpoint == 0 ) then
		Say("Sao ngươi lấy quan chúng lệnh của người khác sử dụng? ", 0)
		return
	end
	
	local matchtype = GetGlbValue( GLB_CURMATCHTYPE )
	local matchphase = GetGlbValue( GLB_MATCHPHASE )
	if ( matchtype == 0 ) then
		Say("Hiện tại chưa thi đấu, muốn quan sát cần phải đợi đến lúc bắt đầu thi đấu. Muốn tìm hiểu cách sử dụng quan chúng lệnh không?", 3, "Sử dụng quan chúng lệnh như thế nào/#wl_onaudiencehelp(1)", "Tìm hiểu thời gian sử dụng quan chúng lệnh/wl_getdeadline", "Kết thúc đối thoại/OnCancel")
		return 1
	end

	local messages = {
		"Vào nơi xem đấu/#want2audience("..matchtype..")",
		"Chỉ định tên nhân vật/watch_role",
		"Chỉ định tên đội thi đấu/watch_league",
		"Theo sự phân chia khu vực tìm hiểu đội thi đấu/watch_zone",
		"Sử dụng quan chúng lệnh như thế nào/#wl_onaudiencehelp(1)",
		"Tìm hiểu thời gian sử dụng quan chúng lệnh/wl_getdeadline",
		"Không làm gì hết/OnCancel"
	};
	local curmapid = SubWorldIdx2ID( SubWorld )
	local flag = wl_mapid2watchnum( curmapid )
	if ( flag ) then
		tinsert( messages, 1, "Tìm hiểu ngẫu nhiên tuyển thủ đang thi đấu/watch_rand_currently" )
	end
	Say("Bạn có thể căn cứ vào phương pháp sau để tìm hiểu thi đấu đồng thời tiến hành quan sát.", getn( messages ), messages )
	return 1
end

-- 观看某个角色比赛
function watch_role()
	-- 判断是否已经在观战模式
	if (IsSpectator() == 0) then
		AskClientForString("on_watch_role", "", 1, 20, "Xin nhập tên nhân vật người chơi vào");
	end
end


function wl_sure2watch_role(rolename,position,matchtype)
oldSubWorld = SubWorld
	local tab_matchmap = {}
	tab_matchmap = wl_matchtype2allmapin( matchtype, position )
	if ( getn(tab_matchmap) == 0 ) then
		print("matchtype="..matchtype..",position="..position..", cannot find matchmap")
		return
	end
	
	local bpassed = 0
	bpassed = wl_findroleinmatchmap( rolename,tab_matchmap )
	if ( bpassed == 0 ) then
		Say("Bạn tìm hiểu tên tuyển thủ nhân vật là '"..rolename.."', hiện tại không có trong đấu trường thi đấu, xin chọn các tuyển thủ khác xem thi đấu.", 0)
		return
	end
	AttachActor(rolename);
SubWorld = oldSubWorld
end


function watch_league()
	-- 判断是否已经在观战模式
	if (IsSpectator() == 0) then
		AskClientForString("on_watch_league", "", 1, 20, "Xin nhập tên đội thi đấu");
	end
end

function wl_sure2watch_lgname(leaguename,position,leaguetype)
oldSubWorld = SubWorld
	local matchtype = leaguetype - 10
	local tab_matchmap = {}
	tab_matchmap = wl_matchtype2allmapin( matchtype, position )
	if ( getn(tab_matchmap) == 0 ) then
		print("matchtype="..matchtype..",position="..position..", cannot find matchmap")
		return
	end
	local lid = LG_GetLeagueObj( leaguetype, leaguename )
	local lgcount = LG_GetMemberCount(lid)
	local lgmem = {}
	local rolename = ""
	local bpassed = 0
	for i = 0, lgcount - 1 do
		lgmem[ getn(lgmem)+1 ] = LG_GetMemberInfo( lid, i )
	end
	for i = 1, getn( lgmem ) do
		bpassed = wl_findroleinmatchmap( lgmem[i],tab_matchmap )
		if ( bpassed == 1 ) then
			rolename = lgmem[i]
			break
		end
	end
	if ( bpassed == 0 ) then
		Say("Bạn tìm hiểu tên đội thi đấu là '"..leaguename.."', hiện tại không có trong đấu trường thi đấu, không thể quan sát đội thi đấu đó, xin chọn đội thi đấu khác quan sát.", 0)
		return
	end
	AttachActor(rolename);
SubWorld = oldSubWorld
end


function watch_zone()
	local opp = {}
	opp = get_zone(0)
	Say("Bạn muốn tìm hiểu khu vực nào có đội thi đấu hôm nay?", getn(opp), opp)
end

function wl_sure2go_seat(rolesignmap, name, flag)
	local str = ""
	local position = wl_getwatchmap( rolesignmap )
	if( not position ) then
		print("the signmap of role who the play want to watch is not exist!!!!mapid =="..rolesignmap)
		return
	end
	local num = random(1, 2)
	local watchmap = WL_TABWATCHMAPS[position][num]
	x,y,z = GetWorldPos();
	SetTask(WL_TASKID_FROMMAP, x);
	SetTask(WL_TASKID_FROM_X, y);
	SetTask(WL_TASKID_FROM_Y, z);
	if ( flag == 1 ) then
		str = "Bạn vừa tìm hiểu tên đội thi đấu là "..name..", xin hãy sử dụng quan chúng lệnh hoặc qua bên Quan viên tìm hiểu lại."
	else
		str = "Bạn vừa tìm hiểu tên tuyển thủ là "..name..", xin hãy sử dụng quan chúng lệnh hoặc qua bên Quan viên tìm hiểu lại."
	end
	NewWorld(watchmap, WL_MAPPOS_OUT[1], WL_MAPPOS_OUT[2])
	Msg2Player(str)
	Say(str, 0)
end

function wl_mapideqmapid( mapid1, mapid2 )
	local flag = 0
	for i = 1, getn( WL_TABWATCHMAPS ) do
		for j = 1, getn( WL_TABWATCHMAPS[i] ) do
			if ( WL_TABWATCHMAPS[i][j] == mapid1 ) then
				flag = i
				break
			end
		end
	end
	if ( flag == 0 ) then
		return
	end
	for i = 1, getn( WL_TABWATCHMAPS[ flag ] ) do
		if( WL_TABWATCHMAPS[ flag ][ i ] == mapid2 ) then
			return i
		end
	end
	return nil
end


OnAudience = {
"Có thể sử dụng 4 hình thức sau để tìm hiểu thi đấu đồng thời quan sát: 1, chỉ định tên nhân vật; 2, chỉ định tên đội thi đấu; 3, căn cứ theo sự phân chia khu vực tìm hiểu đội thi đấu; 4, tìm hiểu ngẫu nhiên về tuyển thủ đang thi đấu. Tìm hiểu nhân vật hoặc đội thi đấu cần phải là đội thi đấu ngày hôm đó đồng thời đội thi đấu đó đang tiến hành thi đấu.",
"Trong vai trò khán giả, nếu ta được phép tìm hiểu nhân vật hoặc được phép quan sát đội thi đấu, có nghĩa là tên nhân vật hoặc đội thi đấu đang tiến hành thi đấu. Khi nhân vật thi đấu rời mạng hoặc tử vong thì lập tức kết thúc",
"Trong mô thức quan sát, nếu ta muốn quan sát nhân vật hoặc đội thi đấu không có trên bản đồ hiện tại, hệ thống sẽ đưa bạn đến nơi quan sát tương ứng, sau đó người chơi tìm hiểu lại tên nhân vật hoặc đội thi đấu",
}
function wl_onaudiencehelp(count)
	if ( count >= getn( OnAudience ) ) then
		Say(OnAudience[getn( OnAudience )], 1, "Đóng/OnCancel")
	else
		local ncount = count + 1
		Say(OnAudience[count], 2, "Trang kế /#wl_onaudiencehelp("..ncount..")", "Đóng/OnCancel")
	end
end


function wl_getdeadline()
	local extpoint = GetExtPoint(1)
	if ( extpoint == 0 ) then
		Say("Sao ngươi lấy quan chúng lệnh của người khác sử dụng? ", 0)
		return 1
	end

	Say("Trong thời gian diễn ra đại hội võ lâm khán giả có thể vào hệ thống võ lâm đại hội, sẽ không bị hạn chế về thời gian sử dụng quan chúng lệnh.", 0)
end
function want2audience( matchtype )
	if ( matchtype == 9999 ) then
		Say("Buổi thi đấu hôm nay là đơn đấu môn phái, đấu trường và môn phái thi đấu tương ứng:", 6, "Đấu trường 1 (Thiếu Lâm, Thiên Vương) /#want2watchseat(1)", "Đấu trường 2 (Đường Môn, Ngũ Độc) /#want2watchseat(2)","Đấu trường 3 (Thúy Yên, Nga My) /#want2watchseat(3)","Đấu trường 4 (Cái Bang, Thiên Nhẫn) /#want2watchseat(4)","Đấu trường 5 (Võ Đang, Côn Lôn) /#want2watchseat(5)", "Không cần đâu/OnCancel")
	elseif( matchtype == 11 ) then
		Say("Buổi thi đấu hôm nay là song đấu, sau đây mở ra 3 đấu trường, bạn muốn đi:", 4, "Đấu trường 1/#want2watchseat(1)", "Đấu trường 2/#want2watchseat(2)","Đấu trường 3/#want2watchseat(3)", "Không cần đâu/OnCancel")
	elseif( matchtype == 12 ) then
		Say("Buổi thi đấu hôm nay là Ngũ hành đấu, sau đây mở ra 6 đấu trường, bạn muốn đi:", 7, "Đấu trường 1/#want2watchseat(1)", "Đấu trường 2/#want2watchseat(2)","Đấu trường 3/#want2watchseat(3)","Đấu trường 4 /#want2watchseat(4)","Đấu trường 5/#want2watchseat(5)", "Đấu trường 6/#want2watchseat(6)","Không cần đâu/OnCancel")
	elseif( matchtype == 13 or matchtype == 14 ) then
		Say("Buổi thi đấu hôm nay là thi đấu đội nhóm, sau đây mở ra 4 đấu trường, bạn muốn đi:", 5, "Đấu trường 1/#want2watchseat(1)", "Đấu trường 2/#want2watchseat(2)","Đấu trường 4 /#want2watchseat(4)","Đấu trường 5/#want2watchseat(5)","Không cần đâu/OnCancel")
	elseif( matchtype == 15 ) then
		Say("Buổi thi đấu hôm này là đấu khu vực, sau đây mở ra 6 đấu trường, bạn muốn đi:", 7, "Đấu trường 1/#want2watchseat(1)", "Đấu trường 2/#want2watchseat(2)","Đấu trường 3/#want2watchseat(3)","Đấu trường 4 /#want2watchseat(4)","Đấu trường 5/#want2watchseat(5)", "Đấu trường 6/#want2watchseat(6)","Không cần đâu/OnCancel")
	else
		Say("Đấu trường hiện đang sửa chữa, xin đợi giây lát quay lại sau.", 0)
	end
end
function want2watchseat(position)
	local watchmap = WL_TABWATCHMAPS[position][1]
	x,y,z = GetWorldPos();
	SetTask(WL_TASKID_FROMMAP, x);
	SetTask(WL_TASKID_FROM_X, y);
	SetTask(WL_TASKID_FROM_Y, z);
	NewWorld(watchmap, WL_MAPPOS_OUT[1], WL_MAPPOS_OUT[2])
	Msg2Player("Bạn đã đến đấu trường, xin hãy sử dụng quan chúng lệnh hoặc qua bên Quan viên Đấu trường tìm hiểu thi đấu")
end