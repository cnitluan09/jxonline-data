----------------------------------------------------------------
--FileName:	cd_signnpc.lua
--Creater:	firefox
--Date:		2005-
--Comment:	周末活动：卫国战争之烽火连城
--			功能：报名点报名官
-----------------------------------------------------------------
Include("\\script\\missions\\newcitydefence\\head.lua")
CD_SIGNNPCNAME = "Tướng quân thủ thành"
function main()
	local signmap = SubWorldIdx2ID( SubWorld )
	if ( signmap == tbDEFENCE_SIGNMAP[1] ) then
		camp = 1
		cityname = "Phe Tống"
		defencemap = tbDEFENCE_MAPID[1]
		defencesidx = SubWorldID2Idx( defencemap )
	elseif ( signmap == tbDEFENCE_SIGNMAP[2] ) then
		camp = 2
		cityname = "Phe Kim"
		defencemap = tbDEFENCE_MAPID[2]
		defencesidx = SubWorldID2Idx( defencemap )
	else
		print("citydefence signmap error!!! mapid = "..signmap)
		return
	end
	local guanyuanname = cityname.."Tướng quân thủ thành"
	
	local level = GetLevel()
	if ( level < CD_LEVEL_LIMIT ) then
		Talk(1, "", CD_SIGNNPCNAME..": Tiểu quỷ từ đâu đến? Không muốn sống à? Đẳng cấp còn chưa đủ!"..CD_LEVEL_LIMIT.."cấp, chạy đến tiền tuyến, ngươi tưởng đây là đâu? Đừng có mà đi lung tung, nếu không ngươi có chết cũng không biết tại sao!")
		Msg2Plalyer("Đẳng cấp lớn hơn"..CD_LEVEL_LIMIT.."cấp mới có thể tham gia chiến tranh vệ quốc.")
		return
	end
	local oldSubWorld = SubWorld
	
	if ( defencesidx < 0 ) then
		Say(CD_SIGNNPCNAME..": Chiến trường phía trước xảy ra vấn đề, tạm thời không thể vào.", 0)
		print("citydefence defencemap error!!!! defencemap = "..defencemap)
		return
	end

	SubWorld = defencesidx;
	local state = GetMissionV(MS_STATE)
	if ( state ~= 1 and state ~= 2 ) then
		Say(CD_SIGNNPCNAME..":Không có gì bẩm cáo đừng đến quấy rầy ta!", 0)
		Msg2Player("Vệ quốc Phong Hỏa liên thành"..cityname.."Hoạt động thủ thành vẫn chưa bắt đầu.")
		SubWorld = oldSubWorld
		return
	end
	
	local randkey = GetMissionV( MS_RANDKEY );
	local memcount = GetMSPlayerCount(MISSIONID, 0)
	local nday = tonumber(date("%m%d"));
	local time = GetMissionV(MS_SMALL_TIME)
	SubWorld = oldSubWorld
	
	if (time >= CALLBOSS_ZHUSHUAI) then
		Say(CD_SIGNNPCNAME..": quân viện trợ của ta đã bị địch quân chia cắt, khôg thể đến đây được!", 2, "Điểm tập kết/OnCancel", "Luận công ban thưởng/cd_awardforpayout")
		return
	end
	
	if ( memcount >= MAX_MEMBERCOUNT ) then
		Talk(2, "", CD_SIGNNPCNAME..": Ngươi là ai?", CD_SIGNNPCNAME..": à! Ngươi muốn giúp ta chống lại kẻ địch? Ngươi quả là yêu nước! Binh lực quân ta rất đầy đủ, ngươi có lòng là tốt, nhưng xin ngươi hãy về đi!")
		Msg2Player("Số người tham gia chiến tranh vệ quốc đã đầy<color=yellow>"..MAX_MEMBERCOUNT.."<color>người, không thể vào chiến trường.")
		return
	end
	
--	if ( GetTask( TASKID_FIRE_DAY ) == nday and GetTask( TASKID_FIRE_KEY ) ~= randkey ) then	--不允许报名
--		Say(CD_SIGNNPCNAME.."：卫国战争之烽火连城活动一天只能参加一场，你还是好好养精蓄锐，下次再来吧。", 0)
--	elseif ( nday ~= GetTask( TASKID_FIRE_DAY ) ) then	--允许报名
	if ( GetTask( TASKID_FIRE_KEY ) ~= randkey or  GetTask( TASKID_FIRE_DAY ) ~= nday) then	--允许报名
		Say(CD_SIGNNPCNAME..": Lý Nhị! Tên tiểu tử nhà ngươi mau đi kêu Tín Sử lại đây, quân địch lại đánh đến rồi! Ơ? Ngươi là ai? Bây giờ là lúc nào? Có người đang tấn công thành của ta, ngươi còn kéo dài quân cơ sẽ bị chém đầu biết không?", 3, "Tướng quân! Ta đến giúp thủ thành!/#want2joincd1("..defencemap..")", "Luận công ban thưởng/cd_awardforpayout", " (Bạn không nói lời gì, chỉ cười nhạt một tiếng rồi đi ) /laughtoleave")
		cd_clear_lastsumexp();		--清除上次计算的累计经验值
	else
		Say(CD_SIGNNPCNAME..": Ơ? Chẳng phải ngươi đã vào chiến trường sao? Hay là ta bi hoa mắt? enter> Thôi được rồi! Ngươi chẩun bị vào trong đó đi!", 3, "Ta muốn gia nhập/#sure2joincd("..defencemap..")", "Luận công ban thưởng/cd_awardforpayout", "Ta chỉ ghé qua xem/OnCancel")
	end
end

function sure2joincd(defencemap)
	local oldSubWorld = SubWorld;
	local signmap = SubWorldIdx2ID( SubWorld )
	local defencesidx = SubWorldID2Idx( defencemap )
	if ( defencesidx < 0 ) then
		Say(CD_SIGNNPCNAME..": Chiến trường phía trước xảy ra vấn đề, tạm thời không thể vào.", 0)
		print("citydefence defencemap error!!!! defencemap = "..defencemap)
		return
	end
	SubWorld = defencesidx
	local state = GetMissionV( MS_STATE )
	local time = GetMissionV(MS_SMALL_TIME)
	local memcount = GetMSPlayerCount(MISSIONID, 0)
	if ( state ~= 1 and state ~= 2 ) then
		SubWorld = oldSubWorld
		return
	end
	if (time >= CALLBOSS_ZHUSHUAI) then
		SubWorld = oldSubWorld
		return
	end
	if (memcount >= MAX_MEMBERCOUNT) then
		SubWorld = oldSubWorld
		return
	end
	local randkey = GetMissionV( MS_RANDKEY )
	local nday = tonumber(date("%m%d"))
	if ( GetTask( TASKID_FIRE_KEY ) ~= randkey or  GetTask( TASKID_FIRE_DAY ) ~= nday) then
		if (Pay(FIRE_JOINUP_FEE) == 1) then
			SetTask( TASKID_FIRE_DAY,  nday)
			SetTask( TASKID_FIRE_KEY,  randkey)
		else
			Say(CD_SIGNNPCNAME..": Sao thế, ngươi không mang theo"..floor(FIRE_JOINUP_FEE / 10000).." vạn lượng, ta không thể cho ngươi vào. Hãy chuẩn bị tiền rồi hãy đến tìm ta!", 0);
			return -1;
		end;
	end;
	cd_setsign_levelexp();
	JoinMission(MISSIONID, GetMissionV( MS_CITYCAMP ))
	SubWorld = oldSubWorld
end

function want2joincd1(defencemap)
	Say(CD_SIGNNPCNAME..": à! Ngươi muốn giúp chúng ta chống lại kẻ địch? ái chà! Mấy tên này không giống binh sĩ tầm thường, bọn chúng võ nghệ cao cường, cưỡi ngựa rất tài, lại còn biết phóng ám khí.", 1, "Tướng quân! Ông không sao chứ?/#want2joincd2("..defencemap..")")
end

function want2joincd2(defencemap)
	local signmap = SubWorldIdx2ID( SubWorld )
	local defencesidx = SubWorldID2Idx( defencemap )
	oldSubWorld = SubWorld
	SubWorld = defencesidx
	local cd_membercount = GetMSPlayerCount(MISSIONID, 0)
	SetTask(TSKID_PLAYER_ZHANGONG,0) --清空战功值
	SubWorld = oldSubWorld
	Say(CD_SIGNNPCNAME..": Được rồi! Không cần nói nhiều, nói chung ta cảm thấy lai lịch của bọn họ rất khả nghi, trong lúc chiến đấu nếu ngươi nhặt được thư hàm thì hãy đem đến ta xem, ta sẽ trọng thưởng! Số người tham gia thủ thành là<color=yellow>"..cd_membercount.."<color> người. Trước tiên phải nộp 10 vạn lệ phí báo danh, chuẩn bị sẵn sàng chưa?", 2, "Đúng vậy!/#sure2joincd("..defencemap..")", "Để ta chuẩn bị đã!/OnCancel")
end

function laughtoleave()
	Talk(1, "", CD_SIGNNPCNAME.."Ta chẳng sợ bọn du mục này! Phải cho chúng biết tài nghệ của nhân sĩ Trung nguyên")
end

function cd_awardforpayout()
	if (camp == 1) then
		Talk(1, "", format("%s: Hãy nghe đây, mọi người hãy dốc hết toàn lực cho cuộc chiến này.", CD_SIGNNPCNAME))
	else
		Talk(1, "", format("%s: Quân Nam Man vẫn chưa nhục chí, chúng quyết tâm giành lại chiến lợi phẩm mà binh sỹ ta phải bao phen đổ máu mới có được. Các dũng sỹ hãy quyết đấu trận này!", CD_SIGNNPCNAME))
	end;
end;

function OnCancel()
end