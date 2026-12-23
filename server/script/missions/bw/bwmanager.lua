Include("\\script\\task\\newtask\\branch\\branch_bwsj.lua")
Include("\\script\\missions\\bw\\bwhead.lua");


szCaptainName = {};
function main()
--do Talk(1, "", "Lôi đài tạm thời chưa mở.") return end
	--设址返回点
	x,y,z = GetWorldPos();
	SetTask(BW_SIGNPOSWORLD, x);
	SetTask(BW_SIGNPOSX, y);
	SetTask(BW_SIGNPOSY, z);
	szCaptainName = bw_getcaptains(); --获取附队队长的符字；

	idx = SubWorldID2Idx(BW_COMPETEMAP[1]);
	if (idx == -1) then
		ErrorMsg(3) 
		return
	end;
	
	OldSubWorld = SubWorld;
	SubWorld = idx;
	local MemberCount =GetMissionV(MS_MAXMEMBERCOUNT)
	ms_state = GetMissionV(MS_STATE);
	if (ms_state == 0) then 
		Say("Đây là đấu trường thi đấu lôi đài, nơi các nhân sĩ trên giang hồ đơn đấu hoặc tổ chức thi đấu đội. Hiện tại chưa có ai báo danh thi đấu, các hạ có muốn báo danh không<color=yellow>Hiện tại mở miễn phí lôi đài<color>", 3, "Được thôi/OnRegister", "Quy tắc thi đấu ra sao?/OnHelp", "Để suy nghĩ cái đã!/OnCancel");
	elseif (ms_state == 1) then
		Say("Đây là diện võ trường, Đội<color=yellow>"..szCaptainName[1].."<color>cùng đội<color=yellow>"..szCaptainName[2].."<color> tranh tài<color=yellow>"..MemberCount.." vs "..MemberCount.."<color>, Ngươi có yêu cầu gì?",4,"Ta là tuyển thủ, muốn thượng lôi đài./OnEnterMatch", "Ta là khán giả, muốn vào xem thi đấu./OnShowKey", "Ta muốn xem thi đấu./OnLook", "Ta không có hứng thú./OnCancel")
	elseif (ms_state == 2) then 
		OnFighting();
	else
		ErrorMsg(2)
	end;
	SubWorld = OldSubWorld;
end;

function OnRegister()
	--报符
	if (GetTeamSize()  ~= 2) then
		Say("Muốn ghi danh phải là<color=yellow>Đội trưởng<color> Đội của các hạ không đủ<color=yellow>2<color>người.", 0);
		return
	end;

	if (IsCaptain() ~= 1) then 
		ErrorMsg(5)
		return
	end;

	Say("Các hạ muốn đấu lôi đài, số người nhiều nhất mỗi bên là bao nhiêu", 9, "Rời khỏi!/OnCancel", "1 vs 1/#SignUpFinal(1)", "2 vs 2/#SignUpFinal( 2 )", "3 vs 3/#SignUpFinal( 3 )","4 vs 4/#SignUpFinal( 4 )","5 vs 5/#SignUpFinal( 5 )","6 vs 6/#SignUpFinal( 6 )","7 vs 7/#SignUpFinal( 7 )","8 vs 8/#SignUpFinal( 8 )");
end;

function SignUpFinal(MemberCount)
	if (GetTeamSize()  ~= 2) then
		Say("Muốn ghi danh phải là <color=yellow>Đội trưởng<color> Đội của các hạ không đủ<color=yellow>2<color> người.", 0);
		return
	end;
	
	if (MemberCount <= 0 or MemberCount > 8) then
		return
	end
	
	local OldSubWorld = SubWorld;
	SubWorld = SubWorldID2Idx(BW_COMPETEMAP[1]);
	ms_state = GetMissionV(MS_STATE);

	if (ms_state ~= 0) then 
		ErrorMsg(8)
		return
	end
	OpenMission(BW_MISSIONID);
	local x = GetTask(BW_SIGNPOSWORLD);
	if x == 80 then
		SetMissionS(CITYID,"扬州")
	elseif x == 78 then
		SetMissionS(CITYID,"襄阳")
	else
		SetMissionS(CITYID,"成都")
	end;
	
	local key = {};
	key = bw_getkey();
	SetMissionV(MS_TEAMKEY[1], key[1]);
	SetMissionV(MS_TEAMKEY[2], key[2]);
	
	OldPlayerIndex = PlayerIndex;
	for i = 1, 2 do 
		PlayerIndex = GetTeamMember(i);
		SetMissionS(i, GetName());
		szCaptainName = bw_getcaptains(); --获取附队队长的符字；
		if (MemberCount > 1) then
			Msg2Player("Các hạ muốn thi đấu với đội hình: <color=yellow> ["..key[i].."]<color>, số thành viên. Thành viên được Công Bình Tử đưa vào Diện võ trường là sẽ được thi đấu.");			
			local szMsg = format("Công bình tử: ở đây %s cùng %s ghi danh tranh tài , nhanh vào Diện võ trường , trận đấu %d phút sau chính thức bắt đầu . Trận thi đấu số :",MemberCount, MemberCount, floor(GO_TIME/3),key[i])
			Say(szMsg,0)
			
		end
		branchTask_BW1()	--狠任务系关，参加杆比赛进行计数
	end;
	
	PlayerIndex = OldPlayerIndex;
	SetMissionV(MS_MAXMEMBERCOUNT, MemberCount)
	SubWorld = OldSubWorld;
	str = "<#> Bây giờ"..GetMissionS(CITYID)..szCaptainName[1].."Đội<#> tranh tài cùng"..szCaptainName[2].."Đội<#>, Lôi đài chuẩn bị bắt đầu, hai đội trưởng là"..szCaptainName[1].."<#>cùng"..szCaptainName[2].."<#>. Lôi đài mở cửa miễn phí, xin mời các vị hảo hửu đến xem.";
	--AddGlobalNews(str);
	local szMsg = format("Các thành viên đã ghi danh ở %s cùng %s tranh tài , nhanh chóng vào lôi đài , %d phút sau tranh tài chính thức bắt đầu.",MemberCount, MemberCount, floor(GO_TIME/3))
	Msg2Team(szMsg);
end;

function bw_getkey()
	local key = {};
	key[1] = random(1, 9999)
	key[2] = random(1, 9999)
	
	--保证key1 key2>0, key1 ~= key2
	if (key[2] == key[1]) then
		if (key[1] < 9996) then
			key[2] = key[1] + 3
		else
			key[2] = key[1] - 3;
		end
	end
	return key;
end;



function OnHelp()
	Talk(5, "",	"Lôi đài là nơi để học hỏi kinh nghiệm lẫn nhau.",	"Muốn tham gia lôi đài, trước hết phải đến chỗ ta ghi danh.",	"ghi danh tham gia lôi đài tranh tài liền hoàn thành , bởi vì cuộc so tài có giới hạn , đang có người thi đấu, các hạ không thể ghi danh!",	format("Ghi danh sau thành công, có thể đến chuẩn bị khu , chuẩn bị thời gian là <color=yellow>%d<color> ãệ, ìẳ±áấ±ẳọẵỏấứºúÊơ±ẩẩỹẵôếýấẵ¿êấẳ!", floor(GO_TIME/3)) , 	format("公平司: 比赛时间是<color=yellow>%d<color> 分, 如果泽 %d分钟还坊有确定赢的队，比赛为狠局.", floor(TIMER_2/(60*FRAME2TIME))-floor(GO_TIME/3), floor(TIMER_2/(60*FRAME2TIME))-floor(GO_TIME/3) ));
end;

function OnEnterMatch()
	local OldSubWorld = SubWorld;
	SubWorld = SubWorldID2Idx(BW_COMPETEMAP[1]);
	if (SubWorld < 0) then
		return
	end;
	
	if ((GetName() == szCaptainName[1]) or (GetName() == szCaptainName[2])) then 
		OnJoin(0)	--这碉号㈦什反都可以 the only param stand for the group ID;
	else
		Say("Xin mời nhập số lần thi đấu",2, "Hãy khoan,cho ta lên/OnEnterKey", "Ta không nhớ, chờ một chút để ta hỏi Đội trưởng/OnCancel")
	end;
	SubWorld = OldSubWorld;
end

function OnEnterKey()
	AskClientForNumber("OnEnterKey1", 0, 10000, "Xin mời nhập số thứ tự:");
end

function OnEnterKey1(Key)
	local OldSubWorld = SubWorld;
	SubWorld = SubWorldID2Idx(BW_COMPETEMAP[1]);
	if (SubWorld < 0) then
		SubWorld = OldSubWorld;
		return
	end;
	if (Key == GetMissionV(MS_TEAMKEY[1])) then
		OnJoin(1)
	elseif (Key == GetMissionV(MS_TEAMKEY[2])) then
		OnJoin(2)
	else
		Say("Các hạ đã nhập sai, hoặc hỏi Đội trưởng để xác định lại, xin cám ơn!",0)
	end
	SubWorld = OldSubWorld;
end

function OnLook()
	idx = SubWorldID2Idx(BW_COMPETEMAP[1]);
	OldSubWorld = SubWorld;
	SubWorld = idx;
	local str = szCaptainName[1].."Đội<#> ºí "..szCaptainName[2].."Đội <#> Đã sẵn sàng thi đấu, ai sẽ là người chiến thắng cuối cùng không?";
	local str1 = "Ta muốn vào lôi đài<#> xem/onwatch";
	Say(str, 2, str1, "Không phải lượt của ta,ta không vào/OnCancel");
	SubWorld = OldSubWorld;
end;

function onwatch()
	OldSubWorld = SubWorld;
	local idx = SubWorldID2Idx(BW_COMPETEMAP[1]);
	if (idx == -1) then
		return
	end;
	SubWorld = idx;
	if (GetName() == szCaptainName[1]) or (GetName() == szCaptainName[2]) then 
		SubWorld = OldSubWorld
		OnJoin(0)	--队长不能进行观战
	else
		OnJoin(3);	--加入到观煮的
	end;
end

--to join in a fight group	group --组
function OnJoin(group)
	idx = SubWorldID2Idx(BW_COMPETEMAP[1]);
	if (idx < 0) then
		return
	end;
	OldSubWorld = SubWorld;
	SubWorld = idx;
	if (GetName() == szCaptainName[1]) then 
		JoinCamp(1)
	elseif (GetName() == szCaptainName[2]) then 
		JoinCamp(2)
	elseif (group == 1 or group == 2) then
		local masteridx = SearchPlayer(GetMissionS(group))
		local masternum = 0
		if (masteridx > 0) then
			if (PIdx2MSDIdx(BW_MISSIONID, masteridx) > 0) then
				masternum = 1
			end
		end
		if (GetMSPlayerCount(BW_MISSIONID, group) - masternum < GetMissionV(MS_MAXMEMBERCOUNT) - 1) then
			JoinCamp(group)
		else
			ErrorMsg(10)
		end;
	elseif (group == 3) then
		JoinCamp(3);
	else
		ErrorMsg(4)
	end;
	SubWorld=OldSubWorld;
end;

function OnFighting()
	str = "<#> Hiện thời"..szCaptainName[1].."Đội<#> và"..szCaptainName[2].."Đội<#> đang thi đấu. ";
	Say(str, 1, "Quay lại sau. /OnCancel");
end;

function OnCancel()
end;

function ErrorMsg(ErrorId)
	if (ErrorId == 1) then 
		Say("Muốn báo danh phải họp thành đội sau đó mới có thể báo danh",0)
	elseif (ErrorId == 2) then 
		Say("Tham gia thi đấu phải mang đủ ngân lượng",0)
	elseif (ErrorId == 3) then 
		Say("Báo danh bị lỗi, xin mời liên hệ GM!",0);
	elseif (ErrorId == 4) then 
		Say("Các hạ không phải là tuyển thủ đã báo danh vì vậy không thể vào lôi đài, xin hãy đứng ngoài xem", 0);
	elseif (ErrorId == 5) then 
		Say("Người báo danh phải là Đội trưởng",0);
	elseif (ErrorId == 6) then 
		Say("Ngươi mang không đủ ngân lượng",0);
	elseif (ErrorId == 7) then 
		Say("Không được, các hạ còn đang tham gia tranh tài!",0);
	elseif (ErrorId == 8) then
		Say("²Không được, đã có người ghi danh thi đấu!",0);
	elseif (ErrorId == 9) then 
		Say("Không được, lôi đài đã bắt đầu, các hạ không thể đóng phí!",0);
	elseif (ErrorId == 10) then 
		Say("Số người thi đấu đã đủ!",0);
	else
		
	end;
	return
end;
