Include("\\script\\missions\\datusha\\datusha.lua")
Include("\\script\\misc\\eventsys\\type\\npc.lua")
Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\lib\\awardtemplet.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
Include("\\script\\lib\\log.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\global\\pgaming\\configserver\\phanthuonghoatdong.lua")
IncludeLib("SETTING")
COST_MONEY = 100000
MAX_AWARD_COUNT = 100

function DaTuShaClass:Join()
	local pDungeon = DungeonList[896]
	if pDungeon then
		local nMapId, nX, nY = GetWorldPos()
		pDungeon.tbPlayer[GetName()] = {tbSignUpPos={nMapId, nX, nY}}
		
		pDungeon:GotoDaTuSha();
	end
end

function about(nStep)
	
	local szTitle = ""
	local tbOpt = {}	
	if nStep == 0 then
		szTitle = "<npc>Thời gian hoạt động mỗi ngày vào lúc 16:00,  Tất cả người chơi cấp 90 trở lên có thể đến báo danh với ta, thời gian báo danh là 10 phút. Sau khi hoạt động bắt đầu có thể sử dụng kỹ năng của bản thân để tham chiến, thời gian loạn chiến là 30 phút, mỗi một người đều có 3 cơ hội phục sinh, sau khi hoạt động kết thúc căn cứ vào điểm tích lũy để nhận thưởng."
		tinsert(tbOpt, {"Cửu Châu Cốc là một nơi như thế nào", about, {1}})
		--tinsert(tbOpt, {"Có phần thưởng gì không", about, {2}})
	elseif nStep == 1 then
		szTitle = "<npc>Cửu Châu Cốc là một nơi bí mật mà mấy năm gần đây triều đình dùng để huấn luyện những đại nội cao thủ, trong Cốc căn cứ vào tên gọi của người xưa là Cửu Châu để chia thành 9 khu vực. Sau khi bắt đầu tỉ võ, bắt đầu từ thứ 3, cách nhau 3 phút, sẽ có 1 khu vực bị băng hàn ngàn năm bao bọc lại, nếu như không kịp thời chạy thoát khỏi nơi đó sẽ bị đóng băng mà chết. Đến phút thứ 30 nếu như không phân thắng bại tìm ra người cuối cùng, tất cả những người ở trong Cốc đều bị đóng băng. Trong Cốc quanh năm đày đặc sương mù và giá lạnh. Hỗn chiến ở trong giá lạnh đó vừa bị băng giá uy hiếp vừa nguy hiểm vô cùng."
		tinsert(tbOpt, {"Đối thoại trở lại tầng trước", about, {0}})	
	elseif nStep == 2 then
		szTitle = "<npc>Mỗi lượt hoạt động có thể căn cứ theo điểm tích lũy của lượt này để nhận thưởng; nếu như ngươi là người cuối cùng duy nhất trong lượt này “ Hạnh Tồn Giả”, cũng có thể nhận được phần thưởng vượt mức của “ Dũng Sỹ Cuối Cùng”. Mỗi ngày sẽ căn cứ vào điểm tích lũy mà ngươi nhận được trong ngày để tiến hành xếp hạng, sẽ thưởng phần thưởng dũng sỹ của bảng xếp hạng top 10."
		tinsert(tbOpt, {"Đối thoại trở lại tầng trước", about, {0}})
	end
	tinsert(tbOpt, {"Kết thúc đối thoại"})
	CreateNewSayEx(szTitle, tbOpt)	
end

function check_rank()
	
	local szMsg = format("Tổng điểm tích lũy của ngươi là <color=green>%d<color><enter>", GetPlayerTotalScores())
	
	local szName, nValue = Ladder_GetLadderInfo(LadderId, 1);
	
	if (szName == nil or szName == "" or nValue == nil) then
		return Talk(1, "", szMsg.."Tạm thời chưa có bảng xếp hạng top 10.")
	end
	
	szMsg = szMsg.."Bảng xếp hạng top 10: <enter>"	
	szMsg = szMsg..format("%s%s%s<enter>", strfill_center("Thứ hạng", 6, " "), strfill_center("Tên", 10, " "), strfill_center("Tổng tích lũy", 8, " "))
	for i=1, 10 do
		local szName, nValue = Ladder_GetLadderInfo(LadderId, i);
		if szName and szName ~= "" and nValue > 0 then
			szMsg = szMsg..format("%s%s%s<enter>", strfill_center(tostring(i), 6, " "), strfill_center(szName, 10, " "), strfill_center(tostring(nValue), 8, " "))
		end
	end
	local tbOpt = 
	{
		{"Trở lại", dialog_main},
		{"Kết thúc đối thoại"},
	}
	CreateNewSayEx("<npc>"..szMsg, tbOpt)
end

function round_award()
	local pDungeon = DungeonList[MAP_ID]
	if pDungeon then
		return Talk(1, "", "Đang trong thời gian tỷ võ không thể nhận thưởng")
	end
	if not DaTuShaClass.Rank then
		return
	end
	local szCurName = GetName()
	if DaTuShaClass.Scores[szCurName] == nil or DaTuShaClass.Scores[szCurName] == 0 then
		return Talk(1, "", "Ngươi vẫn chưa tham gia thí luyện Cửu Châu Cốc")
	end
	
	if DaTuShaClass.Scores[szCurName] < 0 then
		return Talk(1, "", "Đại hiệp đã nhận phần thưởng này rồi.")
	end
	local nCount = getn(DaTuShaClass.Rank)
	if nCount > MAX_AWARD_COUNT then
		nCount = MAX_AWARD_COUNT
	end
	local nRank = nil
	for i=1, nCount do
		local szName = DaTuShaClass.Rank[i][1]
		if (szCurName == szName) then
			nRank = i
			break
		end
	end
	if nRank then
		Msg2Player(format("Xếp hạng trận này của ngươi là %d, đây là phần thưởng tặng cho ngươi xin hãy nhận lấy.", nRank))
		local nAwardCount = getn(PhanThuongMoiTranLoanChien)
		local nExp = PhanThuongMoiTranLoanChien[nRank]
		if nRank > nAwardCount then
			local nRuong = CalcFreeItemCellCount() 
			if nRuong < SoLuongRuongTrongNhanThuong then
				Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
				return 1
			else
			nExp = PhanThuongMoiTranLoanChien[nAwardCount]
			end			
		end
		if nExp then
			tbAwardTemplet:Give({nExp_tl = nExp}, 1, {"Loạn Chiến Cửu Châu Cốc","Phần thưởng cố định"})
			DaTuShaClass.Scores[szCurName] = -1
		end
	else
		 Talk(1, "", format("Xếp hạng của ngươi trong trận này không nằm trong %d danh sách", MAX_AWARD_COUNT))
	end	
end

function last_man_award()
	local LastMan = DaTuShaClass.LastMan
	if LastMan and LastMan.szName and LastMan.szName == GetName() and LastMan.bFlag == nil then
		if CalcFreeItemCellCount() < 1 then
			return Talk(1, "",  format("Hành trang cần <color=yellow>%d<color> ô trống.", 1))
		end
		local nRuong = CalcFreeItemCellCount() 
		if nRuong < SoLuongRuongTrongNhanThuong then
			Talk(1,"","Không Đủ "..SoLuongRuongTrongNhanThuong.." rương chứa đồ, không thể nhận thưởng")
			return 1
		else
		tbAwardTemplet:Give(PhanThuongNguoiCuoiCungLoanChien, 1, {"Loạn Chiến Cửu Châu Cốc","Phần thưởng của dũng sỹ cuối cùng"})
		end
		
		LastMan.bFlag = 1
	else
		Talk(1, "", "Ngươi không phù hợp với điều kiện nhận thưởng hoặc là đã nhận thưởng rồi.")
	end
end

function final_award()
	local nHour = tonumber(GetLocalDate("%H"))
	local nDate = tonumber(GetLocalDate("%Y%m%d"))
	
	if not(nHour > 21 and nHour < 24) then
		return Talk(1, "", "Hiện tại không phải là thời gian nhận thưởng tổng xếp hạng.")
	end
	if GetTask(TSK_FINAL_AWARD) == nDate then
		return Talk(1, "", "Đại hiệp đã nhận phần thưởng này rồi.")
	end
	
	if CalcFreeItemCellCount() < 1 then
		return Talk(1, "",  format("Hành trang cần <color=yellow>%d<color> ô trống.", 1))
	end
	
	local nRank = nil
	for i=1, 10 do
		local szName, nValue = Ladder_GetLadderInfo(LadderId, i);
		if szName == GetName() and nValue > 0 then
			nRank = i
			break
		end
	end
	if nRank and PhanThuongTongTichLuyLoanChien[nRank] then
		tbAwardTemplet:Give(PhanThuongTongTichLuyLoanChien[nRank], 1, {"Loạn Chiến Cửu Châu Cốc","Phần thưởng của dũng sỹ cuối cùng"})
		SetTask(TSK_FINAL_AWARD, nDate)
	else
		return Talk(1, "", "Ngươi không nằm trong top 10 bảng xếp hạng.")
	end
end

function give_award()
	local szTitle = "<npc>Mỗi lượt hoạt động có thể căn cứ theo điểm tích lũy của lượt này để nhận thưởng; nếu như ngươi là người cuối cùng duy nhất trong lượt này “ Hạnh Tồn Giả”, cũng có thể nhận được phần thưởng vượt mức của “ Dũng Sỹ Cuối Cùng”."
	local tbOpt = 
	{
		
		{"Ta đến nhận thưởng của mỗi trận", round_award},
		{"Ta đến nhận thưởngphần thưởng của [dũng sỹ cuối cùng]" ,last_man_award},
		--{"Ta đến nhận phần thưởng tổng tích lũy", final_award},
		{"Kết thúc đối thoại"},
	}
	
	CreateNewSayEx(szTitle, tbOpt)
end

function join_datusha()
	local pDungeon = DungeonList[MAP_ID]
	if pDungeon then
		if pDungeon.nState ~= 1 then
			return
		end
	else
		return
	end
	if (ST_GetTransLifeCount() <= 0 and GetLevel() < 90) then
		return Msg2Player(format("Cấp phải đạt đến <color=yellow>%d<color>.", 90))
	end
	--Change request July 13, 2011 - Modified by DinhHQ - 20110713
--	if Pay(COST_MONEY) ~= 1 then
--		return Talk(1, "", format("Cần phải giao nộp %d lượng phí báo danh", COST_MONEY))
--	end
	if PlayerFunLib:GetTaskDailyCount(2710) >= 1 then
		if (CalcItemCount(-1, 6, 1, 30117, -1) < 1 or ConsumeEquiproomItem(1, 6, 1, 30117, 1) ~= 1) then
			Talk(1, "", "Ngươi đã tham gia một lần miễn phí rồi, lần này tham gia cần phải có 1 Cửu Châu Lệnh")
			return
		else
			tbLog:PlayerActionLog("LoanChienCuuChauCoc","TruThanhCong1CuuChauLenh")
		end
	end
	PlayerFunLib:AddTaskDaily(2710, 1)
	pDungeon.tbPlayer[GetName()] = {}
	local nMapId, nX, nY = GetWorldPos()
	pDungeon.tbPlayer[GetName()].tbSignUpPos = {nMapId, nX, nY}
	DynamicExecuteByPlayer(PlayerIndex, "\\script\\huoyuedu\\huoyuedu.lua", "tbHuoYueDu:AddHuoYueDu", "luanzhanjiuzhou")
	pDungeon:GotoDaTuSha()
	--Ghi log tính năng key - Modified By DinhHQ -20120410
	if PlayerFunLib:GetTaskDailyCount(2710) == 1 then
		tbLog:PlayerActionLog("TinhNangKey","BaoDanhLoanChienCuuChauCocMienPhi")
	else
		tbLog:PlayerActionLog("TinhNangKey","BaoDanhLoanChienCuuChauCocThuPhi")
	end
end

function dialog_main()
	local szTitle = "<npc>Để chọn ra những nhân tài cho quân đội, triều đình đã quyết định tuyển chọn trong dân chúng những cao thủ trí dũng song toàn. Hoan nghênh các chư vị đến tham gia báo danh."
	local tbOpt = 
	{
		{"Liên quan đến Loạn Chiến Cửu Châu Cốc", about, {0}},
		--{"Ta muốn kiểm tra xem tổng tích lũy và top 10 của ta", check_rank},
		{"Ta đến để nhận thưởng", give_award},
		{"Ta chỉ qua đường mà thôi"},
	}
	local pDungeon = DungeonList[MAP_ID]
	if pDungeon then
		if pDungeon.nState == 1 then
			tinsert(tbOpt, 1, {"Báo danh tham gia Loạn Chiến Cửu Châu Cốc", join_datusha, {}})
		end
	end
	
	
	CreateNewSayEx(szTitle, tbOpt)	
end
if LoanChienCuuChauCoc == 1 then
EventSys:GetType("AddNpcOption"):Reg("Chưởng Đăng Cung Nữ", "Loạn Chiến Cửu Châu Cốc", dialog_main)
end