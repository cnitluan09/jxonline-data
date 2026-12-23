--coding by romandou 2004-12-22
--Oẵ?ÛàÄ±ăAỷàaNpcảễằ°ẵÅ±ắ

IncludeLib("BATTLE")
Include("\\script\\battles\\battlehead.lua")
Include("\\script\\battles\\battleinfo.lua")

Include("\\script\\battles\\vngbattlesign.lua")
Include("\\script\\battles\\check_ip_songjin.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")

function main()
	if ThamGiaTongKim ~= 1 then
		return Talk(1, "", "<color=Orange>Mộ Binh Quan: <color>Tống Kim đã tạm đóng, các hạ hãy quay lại sau")	
	end

	local nWorld, _, _ = GetWorldPos() --***
	local nOldSubWorld = SubWorld
	SubWorld = SubWorldID2Idx(nWorld)
	bt_setnormaltask2type()
	if (BT_GetGameData(GAME_BATTLEID) == 0 ) then
		Say("Đại quân của ta vẫn chưa xuất phát! Hãy tạm thời nghỉ ngơi đợi tin nhé",0)
		SubWorld = nOldSubWorld
		return
	end

	if (GetSkillState(314) > 0) then
		RemoveSkillState(314);
		Msg2Player("Đã xóa hiệu ứng <enter>           [<color=white>Hồi máu, hồi năng lượng<color>] <enter>           trên nhân vật.")
	end
	
-------------------------------------------------------------------	
	wid = SubWorldIdx2ID(SubWorld);
	local pl_level = GetLevel()
	local bt_level = 0;
	
	if (pl_level < 40 ) then
		Say("Chiến trường chỉ dành cho người từ cấp 40 trở lên, ngươi chưa đủ điều kiện. Cố gắng tập luyện thêm đi!",2, "Được!/bt_oncancel", "Ta muốn tìm hiểu thông tin chiến dịch./bt_onbattleinfo");
		SubWorld = nOldSubWorld
		return 
	elseif (pl_level < 80) then
		bt_level = 1
	elseif (pl_level < 120) then
		bt_level = 2
	else
		bt_level = 3
	end;
	SubWorld = SubWorldID2Idx(nWorld)
	if (tbGAME_SIGNMAP[bt_level] ~= wid) then
		 local maplevel = bt_map2battlelevel(wid)
		 if ( maplevel == 0) then
		 	print("Báo danh Tống Kim, ID có vấn đề, xin phận vận hành kiểm tra gấp!");
		 	SubWorld = nOldSubWorld
		 	return 	
		 end
		 Say("Khu vực này là <color=yellow>"..szGAME_GAMELEVEL[maplevel].."<color>, Đẳng cấp của ngươi hiện giờ chỉ có thể đi <color=green>"..szGAME_GAMELEVEL[bt_level].."<color> để báo danh!", 0)--Ê¿Ê¿AằểéãệàẩẳảàÄ`ỏấắéÅẽÂ		 
		 SubWorld = nOldSubWorld
		 return
	end

-------------------------------------------------------------------	
	SubWorld = SubWorldID2Idx(nWorld)
	battlemap = SubWorldID2Idx(BT_GetGameData(GAME_MAPID));
	if (battlemap < 0) then
		Say("Tiền phương có vấn đề, tạm thời không thể tiến hành tống kim đại chiến", 0 )
		SubWorld = nOldSubWorld
		return
	end

	tempSubWorld = SubWorld;
	SubWorld = battlemap
	state = GetMissionV(MS_STATE);
	if (state == 0) then
		Say("Xin lỗi! Đại chiến vẫn chưa bắt đầu! Lần sau quay lại nhé", 0 )
		SubWorld = tempSubWorld;		
		return
	elseif (state == 3) then
		Say("Xin lỗi! Đại chiến đã kết thúc! Lần sau quay lại nhé", 0)
		SubWorld = tempSubWorld;
		return
	else
		battlename = BT_GetBattleName();
	end;
	SubWorld = tempSubWorld;
	
	SubWorld = SubWorldID2Idx(nWorld)
if (BT_GetGameData(GAME_BATTLEID) ~= BT_GetData(PL_BATTLEID) or BT_GetGameData(GAME_BATTLESERIES) ~= BT_GetData(PL_BATTLESERIES)) then
	if (state ~= 1 and state ~= 2 ) then
		Say("Xin lỗi! Đại chiến đã kết thúc! Lần sau quay lại nhé", 0)
		SubWorld = nOldSubWorld
		return 
	end

	if (bt_ncamp == 1) then
		Say("["..battlename.."] Chiến dịch đã bắt đầu, mọi người hãy vì toàn dân đại tống, tục ngữ có câu: Thiên hổ hưng vong, thất phu hữu trách. Nay người kim xâm phạm bờ cõi chúng ta, đây là lúc báo hiếu đất nước, chỉ cần cấp 40 trở lên và cần 2 vạn lượng thì có thể báo đáp quốc gia rồi, nào người anh em còn chần chừ gì nữa!", 2, "Ta tham gia! (Điểm tích lũy trở về 0) /bt_joinsong", "Để ta suy nghĩ lại!/bt_oncancel");
	else
		Say("["..battlename.."] Chiến dịch đã bắt đầu, hỡi các vị dũng sỹ Kim quốc, thời khắc nhất thống thiên hạ và dẹp bọn Tống quốc nam man cản đường của chúng ta đã đến. Nay Kim quốc rất cần sự trợ lực của các ngươi, chỉ cần cấp 40 trở lên và cần 2 vạn lượng là có thể đền đáp quốc gia rồi, nào người anh em còn chần chờ gì nữa!", 2, "Ta tham gia! (Điểm tích lũy trở về 0) /bt_joinjin", "Để ta suy nghĩ lại!/bt_oncancel");
	end
	SubWorld = nOldSubWorld
	return	
end;
	SubWorld = SubWorldID2Idx(nWorld)
--if (BT_GetData(PL_BATTLECAMP) ~= bt_ncamp) then
if (BT_GetGameData(GAME_KEY) == BT_GetData(PL_KEYNUMBER) and BT_GetData(PL_BATTLECAMP) ~= bt_ncamp) then
	if (bt_ncamp == 1) then
		Say("Nhìn ngươi mắt la mày loét, nhất định là Kim quốc gian tế Người đâu! Bắt lấy hắn!",0)
		Msg2Player("Ngươi đã đầu quân cho Kim quốc, hãy đến gặp Mộ binh quan xin gia nhập chiến trường!")
	else
		Say("Tên Nam man kia, có gan thâm nhập vào lãnh địa đại Kim, rõ ràng là tới tìm cái chết!",0)
		Msg2Player("Ngươi đã đầu quân cho Kim quốc, hãy đến gặp Mộ binh quan xin nhập chiến trường!")	
	end;
	SubWorld = nOldSubWorld
	return 
end

----------------------------------------------------------------------
--Ouấẵ±ăAỷấ±àÄ`oẳ?ấầÊơ
--1ĂÂ?ẹắư±ăÁậ±ắ´ẻàÄOẵ?Û
--2ĂÂ?ẹắưấầ±ắãẵOẵ?ÛàÄOúểêÁậ
--3ĂÂểở±ắ´ẻOẵắệàÄOẵắệàẩẳảẽàãỷÁậ

--Ouấẵ¿ẫ?ễ±ăAỷÁậ

	--Storm ẳểẩở`ụOẵ
	say_index = 1
	storm_ask2start(1)
end;

--Ou³ÊàÄậẻẵd´úOẵảễằ°
function storm_goon_start()
	local nWorld,_,_ = GetWorldPos(); --***
	local nOldSubWorld = SubWorld
	SubWorld = SubWorldID2Idx(nWorld)
	say_index = 1
	local mem_song, mem_jin = bt_checkmemcount_balance()
	if (mem_song == nil or mem_jin == nil) then
		return
	end
	
	local tb_words = {
		"Trống trận đã rền vang! Sao ngươi chưa tham gia chiến?",
		"Chúc mừng bạn đã chính thức trở thành tướng sỹ của đại Tống! Hãy chứng tỏ bản lĩnh của mình đi!",
		"Chúc mừng bạn đã chính thức trở thành tướng sỹ của đại Kim! Hãy chứng tỏ bản lĩnh của mình đi!"
	}
	local szMsg = "Hiện thời quân sỹ 2 bên là <enter><enter><color=yellow>Quân số bên Tống là <color><color=green>"..mem_song.." <color><color=yellow>người <enter>Quân số bên Kim là <color><color=green>"..mem_jin.." <color><color=yellow>người<color>"
	Say(szMsg, 2, "Hãy cho ta tham gia/bt_enterbattle", "Để ta suy nghĩ lại!/bt_oncancel");
	if (bt_getgn_awardtimes() ~= 1) then
		Msg2Player("Chiến dịch lần này là <color=yellor>Cuối Tuần <color>, phần thưởng gấp đôi so với bình thường! Cơ hội không nên bỏ qua!")
	end
	SubWorld = nOldSubWorld
end

function bt_enterbattle()
	if battlesSongJinCheck:FuncCheckIP(bt_ncamp) then return end ---chặn trùng ip
	local nWorld,_,_ = GetWorldPos(); --***
	local nOldSubWorld = SubWorld
	SubWorld = SubWorldID2Idx(nWorld)
	local nWeekDay = tonumber(GetLocalDate("%w"))
	
	if nWeekDay == 2 or nWeekDay == 4 or nWeekDay == 6 then
		local nHour = tonumber(GetLocalDate("%H%M"))
		if( nHour >= 2045 and nHour < 2300)then
			local nNpcIndex = GetLastDiagNpc()
			local szNpcName = GetNpcName(nNpcIndex)
			local szTong = GetTong()
			if szTong ~= nil and szTong ~= "" then
				if 2 == bt_ncamp then
					if GetCityOwner(4) ~= szTong and GetCityOwner(7) == szTong then--4ấầaờắâÊơ7ấầÁÙ°², 2ấầẵdãẵ
						Msg2Player("Bang hội chiếm thành Lâm An chỉ được báo danh bên Tống!")
						SubWorld = nOldSubWorld
						return
					end
				elseif 1 == bt_ncamp then
					if GetCityOwner(4) == szTong and GetCityOwner(7) ~= szTong then--4ấầaờắâÊơ7ấầÁÙ°²Êơ1ấầậẻãẵ
						Msg2Player("Bang hội chiếm thành Biện Kinh chỉ được báo danh bên Kim!")
						SubWorld = nOldSubWorld
						return
					end
				else
					SubWorld = nOldSubWorld
					return
				end
			end
		end
	end
	
	local mem_song, mem_jin = bt_checkmemcount_balance()
	if (mem_song == nil or mem_jin == nil) then
		SubWorld = nOldSubWorld
		return
	end
	
	if	bt_checkmem_for_guozan() == 0 then
		SubWorld = nOldSubWorld
		return
	end
	
	MapId = BT_GetGameData(GAME_MAPID);
	
	if (MapId > 0) then
		idx = SubWorldID2Idx(MapId);
		
		if (idx < 0) then
			Say("Xin lỗi,tiền tuyến có vấn đề, tạm thời không thể tiến vào chiến trường.",0)
			SignMapId = SubWorldIdx2ID(SubWorld);
			BattleId = BT_GetGameData(GAME_BATTLEID);
			print("ERROR !!!Battle[%d]Level[%d]'s BattleMap[%d] and SignMap[%d] Must In Same Server!", BattleId, BT_GetGameData(GAME_LEVEL),MapId, SignMapId); 
			SubWorld = nOldSubWorld
			return
		end
		--tinhpn20100804: IPBonus
		if (GetTask(TASKID_COUNT_X2TONGKIM) == 1) then
			SetTask(TASKID_COUNT_X2TONGKIM, 0)
			SetTask(TASKID_RECIEVE_BONUS_TK, 1)
		else
			SetTask(TASKID_RECIEVE_BONUS_TK, 0)
		end
		
		--By: NgaVN
		--Kiem tra nguoi choi truoc khi join vao mission
		local nRet = tbVNG2011_ChangeSign:CheckChangeSign();
		local nTimeNow = tbVNG2011_ChangeSign:GetTimeNow()
		if ( nRet ~= 1 ) then
			Say(format("Chiến trường còn <color=red>%d <color=red>phút nữa có thể báo danh", nTimeNow));
			SubWorld = nOldSubWorld
			return
		end

		SubWorld = idx;
		BT_SetData(PL_SERIESKILL, 0)
		SetTask(TV_SERIESKILL_REALY,0)
		BT_SetData(PL_BATTLECAMP, bt_ncamp)
		JoinMission(BT_GetGameData(GAME_RULEID), bt_ncamp)
		local SubWorld = OldSubWorld;
		SubWorld = nOldSubWorld
		return
	else
		Say("Xin lỗi! Tiền phương có vấn đề, tạm thời không thể tiến vào chiến trường", 0);
	end
	SubWorld = nOldSubWorld
end;

function bt_wantjin()
		Say("Ngươi xác định đầu quân cho Kim quốc? Nếu đã gia nhập, nội trong 1 tuần ngươi sẽ là người của chúng ta. Muốn thay đổi, phải đợi tuần sau!",2, "Ta nhất định gia nhập Kim quốc/bt_joinjin", "Để ta suy nghĩ lại đã!/bt_oncancel");
end;

function bt_wantsong()
		Say("Ngươi xác định đầu quân cho Tống quốc? Nếu đã gia nhập, nội trong 1 tuần ngươi sẽ là người của chúng ta. Muốn thay đổi, phải đợi tuần sau!",2, "Ta nhất định gia nhập Tống quốc/bt_joinsong", "Để ta suy nghĩ lại đã!/bt_oncancel");
end;

function bt_joinsong()
	local nWorld,_,_ = GetWorldPos(); --***
	local nOldSubWorld = SubWorld
	SubWorld = SubWorldID2Idx(nWorld)	
	BT_SetData(PL_BATTLEID, BT_GetGameData(GAME_BATTLEID))
	BT_SetData(PL_BATTLESERIES, BT_GetGameData(GAME_BATTLESERIES))
	BT_SetData(PL_ROUND,BT_GetGameData(GAME_ROUND))
	BT_SetData(PL_KEYNUMBER, 0)
	BT_SetData(PL_BATTLEPOINT, 0)
	SetTask(1017, 0)
	SetTask(TV_SERIESKILL_REALY,0)
	BT_SetData(PL_BATTLECAMP, 0)
	Msg2Player("Công cáo:đã bắt đầu chiến dịch mới, điểm tích lũy hiện giờ sẽ là 0!")
	Msg2Player("Hoan nghênh! Hoan nghênh! Người Tống luôn là anh hùng!")

	--Storm ẳểẩở`ụOẵ
	say_index = 2
	storm_ask2start(1)
	SubWorld = nOldSubWorld
end;

function bt_joinjin()
	local nWorld,_,_ = GetWorldPos(); --***
	local nOldSubWorld = SubWorld
	SubWorld = SubWorldID2Idx(nWorld)	
	BT_SetData(PL_BATTLEID, BT_GetGameData(GAME_BATTLEID))
	BT_SetData(PL_BATTLESERIES, BT_GetGameData(GAME_BATTLESERIES))
	BT_SetData(PL_ROUND,BT_GetGameData(GAME_ROUND))
	BT_SetData(PL_KEYNUMBER, 0)
	BT_SetData(PL_BATTLEPOINT, 0)
	SetTask(1017, 0)
	SetTask(TV_SERIESKILL_REALY,0)
	BT_SetData(PL_BATTLECAMP, 0)
	Msg2Player("Công cáo:đã bắt đầu chiến dịch mới, điểm tích lũy hiện giờ sẽ là 0!")
	Msg2Player("Hoan nghênh! Hoan nghênh! Kim quốc không thiếu anh tài!")

	--Storm ẳểẩở`ụOẵ
	say_index = 3
	storm_ask2start(1)
	SubWorld = nOldSubWorld
end;

function bt_oncancel()

end

function bt_checkmemcount_balance()
	local mapid = BT_GetGameData(GAME_MAPID);
	if (mapid > 0) then
		if (SubWorldID2Idx(mapid) >= 0) then
			oldSubWorld = SubWorld
			SubWorld = SubWorldID2Idx(mapid)
			local mem_song = GetMSPlayerCount(BT_GetGameData(GAME_RULEID), 1)
			local mem_jin = GetMSPlayerCount(BT_GetGameData(GAME_RULEID), 2)
			SubWorld = oldSubWorld
			
			-- 国O剿谓d `厥獾娜耸u平衡处理		
			if BT_GetGameData(GAME_BATTLEID) == 2 then
				if (bt_ncamp == 1 and mem_song >= BALANCE_GUOZHAN_MAXCOUNT) or (bt_ncamp == 2 and mem_jin >= BALANCE_GUOZHAN_MAXCOUNT) then
					 -- ẩậấu³ơạu100ẩậẽ~ệặÊơẳ`éứÍựẽÂệ´ééÊơẽ~ệặẩậấu²ợ5ẩậ
				else
					 -- ẩậấuẻ´³ơạuẽ~ệặÊơºửÂễ5ẩậ²ợảợÊơệ±ẵểễấéớẵứẩở
					return mem_song, mem_jin
				end
			end
			
			if (bt_ncamp == 1 and (mem_song - mem_jin) >= BALANCE_MAMCOUNT ) then
				Say("Hiện tại binh lực phe ta là <color=yellow>"..mem_song.." người<color>, địch phương là <color=yellow>"..mem_jin.." người<color>, cách biệt <color=red>"..BALANCE_MAMCOUNT.." người<color>. Quân lực của ta hiện giờ đã dư sức tiêu diệt Kim binh! Tráng sỹ xin đợi trận sau nhé", 0)
				return
			elseif (bt_ncamp == 2 and (mem_jin - mem_song) >= BALANCE_MAMCOUNT ) then
				Say("Hiện tại binh lực phe ta là <color=yellow>"..mem_jin.." người<color>, địch phương là <color=yellow>"..mem_song.." người<color>, cách biệt <color=red>"..BALANCE_MAMCOUNT.." người<color>. Quân lực của ta hiện giờ đã dư sức tiêu diệt Tống quân. Tráng sỹ xin đợi trận sau nhé", 0)
				return
			else
				return mem_song, mem_jin
			end
		end
	end
	Say("Xin lỗi! Tiền phương có vấn đề, Tạm thời không thể tiến vào chiến trường", 0);
	return nil
end

-- ạỳOẵậẻẵdảễẵứẩởàÄÍổẳ?ìửẵứ?ằ²ẵàÄẳ´²ộ 1:ãÅéé 0:²ằẩAẵứẩở
function bt_checkmem_for_guozan()
	
	-- 非国O剿谓d直接放行
	if BT_GetGameData(GAME_BATTLEID) ~= 2 then
		return 1;
	end
	
	-- ệđầ°?ẹắưÍăạuẳ´²ộÊơ²ẻẳểÁậOẵ?ÛÊơ²ằ±ỉễÙẳ´²ộÁậ
--	if (BT_GetGameData(GAME_KEY) == BT_GetData(PL_KEYNUMBER) and BT_GetData(PL_BATTLECAMP) == bt_ncamp) then
--		return 1;
--	end
	
	local szCityOwner_LinAn		= GetCityOwner(7);	-- ÁÙ°²àÄOẳÁ´°ùằỏ
	local szCityOwner_Bianjin	= GetCityOwner(4);	-- aờắâàÄOẳÁ´°ùằỏ
	local szMyTong				= GetTongName();	-- 自己的帮会
	
	-- Oẳ³ầ°ùằỏấuắU´ớẻú
	if szCityOwner_LinAn == "" or szCityOwner_Bianjin == "" or szCityOwner_LinAn == szCityOwner_Bianjin then
		Say("Lần quốc chiến Tống Kim này không được phép mở", 0);
		return 0;
	end
	
	-- Íăạu°ùằỏàÄẫớãUẵứẩở
	if (szMyTong == szCityOwner_LinAn and bt_ncamp == 1) or (szMyTong == szCityOwner_Bianjin and bt_ncamp == 2) then
		return 1;
	end

	-- 奸细
	if (szMyTong == szCityOwner_LinAn and bt_ncamp == 2) or (szMyTong == szCityOwner_Bianjin and bt_ncamp == 1) then
		Say("Gian tế của địch đã chui vào đại doanh rồi, hãy mau mau bắt!", 0);
		return 0;
	end
	
	-- 即查身上的令牌
	local nCount_song = CalcItemCount(3, 6, 1, 2057, -1);
	local nCount_jin  = CalcItemCount(3, 6, 1, 2058, -1);
	
	if nCount_song == 0 and nCount_jin == 0 then
		Say("Hai quốc giao tranh, cần phải có quốc chiến lệnh bài của mỗi bên mới được tiến vào.", 0);
		return 0;
	end
	
	-- ẫớẫẽểé±dạỳàÄÁợÅặ
	if (nCount_jin ~= 0 and bt_ncamp == 1) or (nCount_song ~= 0 and bt_ncamp == 2) then
		Say("Gian tếcủa địch đã chui vào đại doanh rồi, hãy mau mau bắt!", 0);
		return 0;
	end
	
	-- ẳ´²ộẵdầđ

	
	-- ¿Û³uÁợÅặ
	local bPay = 0;
	
	if bt_ncamp == 1 then
		bPay = ConsumeItem(3, 1, 6, 1, 2057, -1); 
	elseif bt_ncamp == 2 then
		bPay = ConsumeItem(3, 1, 6, 1, 2058, -1); 
	end
	
	if bPay ~= 1 then
		Msg2Player("Khấu trừ lệnh bài thất bại");
		return 0;
	end
	
	-- ễấéớÍăạu
	return 1;
end