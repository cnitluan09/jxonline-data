Include("\\script\\missions\\challengeoftime\\include.lua")
Include("\\script\\lib\\log.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\activitysys\\g_activity.lua")
Include("\\script\\activitysys\\playerfunlib.lua")



function want_playboat()
	OldSubWorld = SubWorld
	OldPlayer = PlayerIndex
	local totalboat = 0
	local freeboat = 0
	local startboat = 0
	local blevel = 0
	if (IsCaptain() ~= 1) then
		Say("Xin lỗi! Cần phải là Đội trưởng mới có tư cách báo danh tham gia 'Nhiệm vụ Thách thức thời gian'",0)
		return
	end
	if (GetTeamSize() < SoNguoiThapNhatThamGiaVuotAi) then
		Say("Xin lỗi! Đội tham gia 'Nhiệm vụ Thách thức thời gian' cần phải có ít nhất <color=red>"..SoNguoiThapNhatThamGiaVuotAi.."<color> người!",0)
		return
	end
	if(GetLevel() < 50) then
		Say("Xin lỗi! Đẳng cấp dưới 50 không thể tham gia 'Nhiệm vụ Thách thức thời gian'.",0);
		return
	end
	if (GetLevel() >= 90) then
		blevel = 1
	end
	
	for i = 1, GetTeamSize() do 
		PlayerIndex = GetTeamMember(i)
		local bmbrlevel = 0
		if(GetLevel() < 50) then
			Say("Xin lỗi! Đẳng cấp dưới 50 không thể tham gia 'Nhiệm vụ Thách thức thời gian'.",0);
			Msg2Team("Xin lỗi! Trong đội bạn có thành viên dưới cấp 50, không thể tham gia 'Nhiệm vụ Thách thức thời gian'.");
			return
		end
		if (GetLevel() >= 90) then
			bmbrlevel = 1
		end
		
		if (blevel ~= bmbrlevel) then
			if (blevel == 0) then
				Say(" Xin lỗi! Trong đội bạn có thành viên vượt <color=red>cấp 90<color>, xin kiểm tra lại rồi báo danh!",0)
				Msg2Team("Trong đội bạn có thành viên trên cấp 90, xin hãy kiểm tra lại rồi báo danh!");
				return
			else
				Say("Xin lỗi! Trong đội bạn có thành viên chưa đạt <color=red>cấp 90<color>, xin kiểm tra lại rồi báo danh!",0)
				Msg2Team("Trong đội bạn có thành viên chưa đạt cấp 90, xin kiểm tra lại rồi báo danh!");
				return
			end
		end
	end
	
	PlayerIndex = OldPlayer
	for i = 1, getn(map_map) do 
		sub = SubWorldID2Idx(map_map[i])
		if (sub >= 0) then
			--print("have "..map_map[i])
			totalboat = totalboat + 1
			SubWorld = sub
			local state = GetMissionV(VARV_STATE)
			if (state > 0) then
				startboat = 1
			end
			if ( state == 1 and GetMSPlayerCount(MISSION_MATCH, 1) == 0 and map_isadvanced[map_map[i]] == blevel) then
				freeboat = freeboat + 1
			end
		end
	end
	--print("total"..totalboat.."free"..freeboat)
	local strlevel ="";
	if (blevel == 0) then
		strlevel = "Nhiệm vụ Thách thức thời gian Sơ cấp"
	else
		strlevel = "Nhiệm vụ Thách thức thời gian cao cấp"
	end
	
	if (startboat == 1) then
		if (freeboat == 0) then
			Say("Khu vực này"..strlevel.."đã bắt đầu. Không còn chỗ nữa.",0)
			return
		else
			Say("Khu vực này"..strlevel.."giai đoạn báo danh đua thuyền rồng, vẫn còn <color=red>"..freeboat.."<color>Một bản đồ nhiệm vụ miễn phí, thời gian khiêu chiến cần phải giao <color=red>1 vạn<color> ngân lượng, ngươi muốn tham gia không?",2, "Phải! Ta muốn dẫn dắt đội của ta tham gia./dragon_join", "Không cần/onCancel")
			return
		end
	else
		Say("Xin lỗi! Khu vực này"..strlevel.."Hiện tại không có nhiệm vụ khiêu chiến thời gian để tham gia. Báo danh vào  <color=red>đúng mỗi tiếng đồng hỗ<color> bắt đầu, là" .. TIME_SIGNUP .."phút, xin hãy lưu ý thông báo của hệ thống.",0)
		return
	end
	
end

function dragon_join()
	local blevel = 0
	local havesword = 0
	local nNowDate = tonumber(GetLocalDate("%y%m%d"));
	if (GetLevel() >= 90) then
		blevel = 1
	end
	if(GetTask(1551) == nNowDate) then
		if (GetTask(1550) <= 0) then
			Say("Nhiếp Thí Trần: Hôm nay nhiệm vụ thách đấu đã làm hết rồi, đợi ngày mai hãy đến lại.",0);
			return
		end
	end
	if (IsCaptain() ~= 1) then
		Say("Xin lỗi! Cần phải là Đội trưởng mới có tư cách báo danh tham gia 'Nhiệm vụ Thách thức thời gian'",0)
		return
	end
	if(GetLevel() < 50) then
		Say("Xin lỗi! Đẳng cấp dưới 50 không thể tham gia 'Nhiệm vụ Thách thức thời gian'.",0);
		return
	end
	if (GetTeamSize() < SoNguoiThapNhatThamGiaVuotAi) then
		Say("Xin lỗi! Đội tham gia 'Nhiệm vụ Thách thức thời gian' cần phải có ít nhất <color=red>"..SoNguoiThapNhatThamGiaVuotAi.."<color> người!",0)
		return
	end
	
	if (GetCash() < 10000) then
		Say("Tham gia nhiệm vụ “Thách thức thời gian” cần <color=red>1vạn lượng<color>. Chuẩn bị đủ tiền rồi hãy quay lại!", 0)
		return
	end
	
	local OldPlayer = PlayerIndex
	
	for i = 1, GetTeamSize() do 
		PlayerIndex = GetTeamMember(i)
		local bmbrlevel = 0
		local MemberNowDate = tonumber(GetLocalDate("%y%m%d"));
		if(GetTask(1551) == MemberNowDate) then
			if(GetTask(1550) <= 0) then
				Say("Nhiệm vụ Thách thức thời gian mỗi ngày chỉ được tham gia 1 lần. Số lần tha gia của tổ bạn đã đủ! Ngày mai trở lại nhé!",0);
				Msg2Team("Nhiệm vụ Thách thức thời gian mỗi ngày chỉ được tham gia 1 lần. Số lần tha gia của tổ bạn đã đủ! Ngày mai trở lại nhé!");
				return
			end
		end
		if(GetLevel() < 50) then
			Say("Xin lỗi! Đẳng cấp dưới 50 không thể tham gia 'Nhiệm vụ Thách thức thời gian'.",0);
			Msg2Team("Xin lỗi! Trong đội bạn có thành viên dưới cấp 50, không thể tham gia 'Nhiệm vụ Thách thức thời gian'.");
			return
		end
		if (GetLevel() >= 90) then
			bmbrlevel = 1
		end
		
		if (blevel ~= bmbrlevel) then
			if (blevel == 0) then
				Say(" Xin lỗi! Trong đội bạn có thành viên vượt <color=red>cấp 90<color>, xin kiểm tra lại rồi báo danh!",0)
				Msg2Team("Trong đội bạn có thành viên trên cấp 90, xin hãy kiểm tra lại rồi báo danh!");
				return
			else
				Say("Xin lỗi! Trong đội bạn có thành viên chưa đạt <color=red>cấp 90<color>, xin kiểm tra lại rồi báo danh!",0)
				Msg2Team("Trong đội bạn có thành viên chưa đạt cấp 90, xin kiểm tra lại rồi báo danh!");
				return
			end
		end
		
		havesword = 0
		if (blevel == 0) then
			for i=20,80,10 do
				if(havesword > 1) then
					break
				else
					havesword = CalcEquiproomItemCount( 6, 1, 400, i ) + havesword
				end
			end	
		else
			havesword = CalcEquiproomItemCount( 6, 1, 400, 90 )
		end
		if (havesword < 1 and blevel == 0) then
			Say("Nhiếp Thí Thần: Xin lượng thứ, tham gia nhiệm vụ khiêu chiến thời gian sơ cấp mỗi thành viên cần phải có một Sát Thủ Giản ngũ hành bất kỳ cấp 90 trở xuống, xin hãy chuẩn bị rồi hãy đến đây gặp ta",0)
			Msg2Team("Trong tổ đội của ngươi có người không có Sát Thủ Giản ngũ hành bất kỳ cấp 90 trở xuống , xin  kiểm tra lại rồi hãy báo danh tham gia !")
			return
		elseif (havesword < 1 and blevel == 1) then
			Say("Nhiếp Thí Thần: Xin lượng thứ, tham gia nhiệm vụ khiêu chiến thời gian cao cấp mỗi thành viên cần phải có một Sát Thủ Giản ngũ hành bất kỳ cấp 90 , xin hãy chuẩn bị rồi hãy đến đây gặp ta",0)
			Msg2Team("Trong tổ đội của ngươi có người không có Sát Thủ Giản ngũ hành bất kỳ cấp 90, xin  kiểm tra lại rồi hãy báo danh tham gia !")
			return
		end
	end
	
	PlayerIndex = OldPlayer
	
	OldSubWorld = SubWorld
	
	for i = 1, getn(map_map) do 
		sub = SubWorldID2Idx(map_map[i])
		if (sub >= 0) then
			SubWorld = sub
			local state = GetMissionV(VARV_STATE)
			if ( state == 1 and GetMSPlayerCount(MISSION_MATCH, 1) == 0 and blevel == map_isadvanced[map_map[i]] ) then
				local tabplayer = {}
				for i = 1, GetTeamSize() do 
					tabplayer[i] = GetTeamMember(i)
					--print("plal"..tabplayer[i])
				end
				PlayerIndex = tabplayer[1]
				w,x,y = GetWorldPos()
				SetMissionV(VARV_SIGNUP_WORLD, w)
				SetMissionV(VARV_SIGNUP_POSX, x)
				SetMissionV(VARV_SIGNUP_POSY, y)
				SetMissionS(VARS_TEAM_NAME,GetName())
				SetMissionS(VARS_TEAMLEADER_FACTION,GetLastFactionNumber())
				SetMissionS(VARS_TEAMLEADER_GENDER,GetSex())
				
				-- DEBUG
				--print(format("%s从(%d,%d,%d)位置进入时间的挑战任务地图", GetName(), w, x, y));

				Pay(10000)
				

				for i = 1 , getn(tabplayer) do 
					PlayerIndex = tabplayer[i]
					if (blevel == 0) then
						for i=20,80,10 do
							if(CalcEquiproomItemCount( 6, 1, 400, i ) > 0) then
								ConsumeEquiproomItem( 1, 6, 1, 400, i)
								break
							end
						end
					else
						ConsumeEquiproomItem( 1, 6, 1, 400, 90)
					end
					
					w,x,y = GetWorldPos();
					if w==208 then
					else
						local MemberNowDate = tonumber(GetLocalDate("%y%m%d"));
						if(GetTask(1551) ~= MemberNowDate) then
							SetTask(1550,SoLanVuotAiTrongNgay);  
							SetTask(1551,MemberNowDate);					
						end
						SetTask(1550,GetTask(1550)-1);
						JoinMission(MISSION_MATCH, 1)
					end
					
					G_ACTIVITY:OnMessage("SignUpChuangguan", tabplayer[i], blevel + 1)
					--Ghi log các tính năng key - Modified By DinhHQ - 20120410
					PlayerFunLib:AddTaskDaily(3079, 1)
					if PlayerFunLib:GetTaskDailyCount(3079) > 1 then
						tbLog:PlayerActionLog("TinhNangKey","BaoDanhVuotAiThuPhi")
					else
						tbLog:PlayerActionLog("TinhNangKey","BaoDanhVuotAiMienPhi")
					end
				end
				
				local ndate = tonumber(GetLocalDate("%H"))
				if ndate <= 22 and ndate >= 10 and blevel == 1 then
					SetMissionV(VARV_BATCH_MODEL,1)
				else
					SetMissionV(VARV_BATCH_MODEL,0)
				end
				
				tbLog:PlayerActionLog("EventChienThang042011","BaoDanhVuotAi")				
				return
			end
		end
	end
	SubWorld = OldSubWorld
	PlayerIndex = OldPlayer
	local strlevel ="";
	if (blevel == 0) then
		strlevel = "Nhiệm vụ Thách thức thời gian Sơ cấp "
	else
		strlevel = " 'Nhiệm vụ Thách thức thời gian' Cao cấp "
	end
	Say("Xin lỗi! Hiện tại khu vực <color=red>"..strlevel.."<color>đã không còn chỗ. Xin đợi vòng sau!",0)
end