----------------------------------------------------------------
--FileName:	cd_signnpc.lua
--Creater:	firefox
--Date:		2005-
--Comment:	周末活动：卫国战争之烽火连城
--			功能：报名点报名官
-----------------------------------------------------------------
Include("\\script\\missions\\citydefence\\headinfo.lua")
CD_SIGNNPCNAME = "Tướng quân thủ thành"
function main()
	local signmap = SubWorldIdx2ID( SubWorld )
	if ( signmap == tbDEFENCE_SIGNMAP[1] ) then
		camp = 1
		cityname = "Phe Tống"
	elseif ( signmap == tbDEFENCE_SIGNMAP[2] ) then
		camp = 2
		cityname = "Phe Kim"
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
	signmap = SubWorldIdx2ID( SubWorld )
	defencemap = signmap - 2
	defencesidx = SubWorldID2Idx( defencemap )
	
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
	SubWorld = oldSubWorld
	
	if ( memcount >= MAX_MEMBERCOUNT ) then
		Talk(2, "", CD_SIGNNPCNAME..": Ngươi là ai?", CD_SIGNNPCNAME..": à! Ngươi muốn giúp ta chống lại kẻ địch? Ngươi quả là yêu nước! Binh lực quân ta rất đầy đủ, ngươi có lòng là tốt, nhưng xin ngươi hãy về đi!")
		Msg2Player("Hiện nay số người tham gia chiến tranh vệ quốc liên thành đã đầy"..MAX_MEMBERCOUNT.."người, không thể vào chiến trường.")
		return
	end
	
	if ( GetTask( TASKID_FIRE_DAY ) == nday and GetTask( TASKID_FIRE_KEY ) ~= randkey ) then	--不允许报名
		Say(CD_SIGNNPCNAME..": Hoạt động chiến tranh vệ quốc liên thành 1 ngày chỉ có thể tham gia 1 trận, lần sau hãy quay lại!", 0)
	elseif ( nday ~= GetTask( TASKID_FIRE_DAY ) ) then	--允许报名
		Say(CD_SIGNNPCNAME..": Lý Nhị! Tên tiểu tử nhà ngươi mau đi kêu Tín Sử lại đây, quân địch lại đánh đến rồi! Ơ? Ngươi là ai? Bây giờ là lúc nào? Có người đang tấn công thành của ta, ngươi còn kéo dài quân cơ sẽ bị chém đầu biết không?", 2, "Tướng quân! Ta đến giúp thủ thành!/want2joincd1", " (Bạn không nói lời gì, chỉ cười nhạt một tiếng rồi đi ) /laughtoleave")
	else
		Say(CD_SIGNNPCNAME..": Ơ? Chẳng phải ngươi đã vào chiến trường sao? Hay là ta bi hoa mắt? enter> Thôi được rồi! Ngươi chẩun bị vào trong đó đi!", 2, "Ta muốn gia nhập/sure2joincd", "Ta chỉ ghé qua xem/OnCancel")
	end
end

function sure2joincd()
	local oldSubWorld = SubWorld;
	local signmap = SubWorldIdx2ID( SubWorld )
	local defencemap = signmap - 2
	local defencesidx = SubWorldID2Idx( defencemap )
	if ( defencesidx < 0 ) then
		Say(CD_SIGNNPCNAME..": Chiến trường phía trước xảy ra vấn đề, tạm thời không thể vào.", 0)
		print("citydefence defencemap error!!!! defencemap = "..defencemap)
		return
	end
	SubWorld = defencesidx
	local state = GetMissionV( MS_STATE )
	if ( state ~= 1 and state ~= 2 ) then
		SubWorld = oldSubWorld
		return
	end
	SetTask( TASKID_FIRE_DAY, tonumber(date("%m%d")) )
	SetTask( TASKID_FIRE_KEY, GetMissionV( MS_RANDKEY ) )
	JoinMission(MISSIONID, GetMissionV( MS_CITYCAMP ))
	SubWorld = oldSubWorld
end

function want2joincd1()
	Say(CD_SIGNNPCNAME..": à! Ngươi muốn giúp chúng ta chống lại kẻ địch? ái chà! Mấy tên này không giống binh sĩ tầm thường, bọn chúng võ nghệ cao cường, cưỡi ngựa rất tài, lại còn biết phóng ám khí.", 1, "Tướng quân! Ông không sao chứ?/want2joincd2")
end

function want2joincd2()
	local signmap = SubWorldIdx2ID( SubWorld )
	local defencemap = signmap - 2
	local defencesidx = SubWorldID2Idx( defencemap )
	oldSubWorld = SubWorld
	SubWorld = defencesidx
	local cd_membercount = GetMSPlayerCount(MISSIONID, 0)
	SubWorld = oldSubWorld
	Say(CD_SIGNNPCNAME..": Được rồi! Không cần nói nhiều, nói chung ta cảm thấy lai lịch của bọn họ rất khả nghi, trong lúc chiến đấu nếu ngươi nhặt được thư hàm thì hãy đem đến ta xem, ta sẽ trọng thưởng! Số người tham gia thủ thành là<color=yellow>"..cd_membercount.."<color>người. Bạn đã sẵn sàng vào chiến trường chưa?", 2, "Đúng vậy!/sure2joincd", "Để ta chuẩn bị đã!/OnCancel")
end

function laughtoleave()
	Talk(1, "", CD_SIGNNPCNAME..": (Sợ đến toát mồ hôi trán")
end

function OnCancel()
end