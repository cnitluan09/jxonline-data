-- 文件名　：dailog.lua
-- 创建者　：zhongchaolong
-- 创建时间：2008-04-17 11:00:21
--报名的对话
Include("\\script\\task\\system\\task_string.lua");
Include("\\script\\missions\\racegame\\ready\\ready.lua")
function racegame_SignUp_main(nStep)
	jiefang_0804_ResetTask()
	local tbSay = {}
	if nStep == 1 then
		tbSay = 
		{
			"<dec><npc> Trong thời gian từ 11-06-2008 đến 24:00 13-07-2008, Võ lâm minh chủ sẽ tổ chức Cuộc đua 4 mùa ở các thành thị. 30 người đầu tiên chạy về đích và nói chuyện với Ông chủ trường đua sẽ nhận được phần thưởng hậu hỉ, ngươi có muốn tham gia hoạt động này không?",
			"Ta sẽ không bỏ qua ngàn năm có một này!/#racegame_SignUp_main(2)",
			"Tìm hiểu thông tin hoạt động/#racegame_SignUp_main(3)",
			"Thật ngại quá, ta sẽ quay lại sau./OnCancel",	
		}
	elseif nStep == 2 then
		local nReadyMissionState = gb_GetTask(racegame_tbMission.G_TSK_NAME, racegame_tbMission.ReadyMissionState)
		local nMissionState = gb_GetTask(racegame_tbMission.G_TSK_NAME, racegame_tbMission.MissionState)
		--local nPlayerCount	= racegame_tbReadyMission:GetMSPlayerCount()
		
--		if nPlayerCount >= racegame_tbReadyMission.nPlayerCountLimit then
--			Say("这场活动人数已经达到上限，你参加下一场吧！",0)
--			return 
--		end
		
		if GetLevel() < racegame_tbReadyMission.nLevelLimit then
			Say(format("Đẳng cấp không đủ %s, không thể tham gia hoạt động.", racegame_tbReadyMission.nLevelLimit), 0 )
			return 
		end
		
		
		if nReadyMissionState == 1 then
			
			local w = GetWorldPos()
			SetTask(jiefang_0804_TSK_MapId, w)			
			local nRandId = random(1, getn(racegame_tbReadyMission.tbWaitPos) )
			return NewWorld(racegame_tbReadyMission.nMapId, racegame_tbReadyMission.tbWaitPos[nRandId][1], racegame_tbReadyMission.tbWaitPos[nRandId][2])
		elseif (nReadyMissionState == 0 and nMissionState ~= 0) or nReadyMissionState == 3 then
			tbSay = 
			{
				"Đại hiệp đã trễ mất rồi, cuộc đua đã bắt đầu. Thời gian thi đấu mỗi tuần: <enter>Thứ 2 đến thứ 6, sáng 10:00 đến 11:00, chiều 22:00 đến 23:00<enter>Thứ 7; ngày 30 tháng 4 và 01 tháng 5, rạng sáng 02:00 đến 03:00, sáng 10:00 đến 11:00, chiều 14:00 đến 15:00, tối 22:00 đến 23:00<enter>Chủ nhật, sáng 10:00 đến 11:00, trưa 14:00 đến 15:00, tối 22:00 đến 23:00.",
				"Thật ngại quá, ta sẽ quay lại sau./OnCancel",	
			}
			tbSay[1] = "<dec><npc>"..tbSay[1]
		elseif nReadyMissionState == 0 and nMissionState == 0 then
			tbSay = 
			{
				"Cuộc đua vẫn chưa bắt đầu. Thời gian thi đấu mỗi tuần:<enter>Thứ 2 đến thứ 6, sáng 10:00 đến 11:00, chiều 22:00 đến 23:00<enter>Thứ 7; ngày 30 tháng 4 và 01 tháng 5, rạng sáng 02:00 đến 03:00, sáng 10:00 đến 11:00, chiều 14:00 đến 15:00, tối 22:00 đến 23:00<enter>Chủ nhật, sáng 10:00 đến 11:00, trưa 14:00 đến 15:00, tối 22:00 đến 23:00.",
				"Thật ngại quá, ta sẽ quay lại sau./OnCancel",
			}
			tbSay[1] = "<dec><npc>"..tbSay[1]
		end
	elseif nStep == 3 then
		tbSay = 
		{
			"<dec><npc>Mỗi cuộc đua diễn ra trong 15 phút, trong đó có 1 phút để chuẩn bị. Sau khi báo danh tham gia, người chơi sẽ được đưa đến khu vực chuẩn bị. Sau khi cuộc tranh tài bắt đầu, các tuyển thủ phải ra sức chạy thật nhanh về đích. Trong quá trình đua, trên đường đua sẽ xuất hiện các đạo cụ hỗ trợ, sử dụng đạo cụ này có thể giúp tăng tốc độ chạy của bản thân hoặc làm giảm tốc độ của người khác. 30 người đầu tiên về đích và nói chuyện với Ông chủ đường đua sẽ nhận được phần thưởng có giá trị.",
			"Thật ngại quá, ta sẽ quay lại sau./OnCancel",	
		}
		
	end
	CreateTaskSay(tbSay)
end



function racegame_Award_main()
	jiefang_0804_ResetTask()
	local nAwardState = GetTask(jiefang_0804_TSK_AwardState)
	local nPlayerMapId = GetTask(jiefang_0804_TSK_MapId)
	if nPlayerMapId == 0 then
		nPlayerMapId = 520
	end
	if nAwardState == 1 then
		return NewWorld(nPlayerMapId, racegame_tbMission.tbSignUpPos[1], racegame_tbMission.tbSignUpPos[2])
	end
	local nRankCount = racegame_tbMission:GetMissionV(racegame_tbMission.tbMissionV.RANK_COUNTER)
	nRankCount = nRankCount + 1
	racegame_tbMission:SetMissionV(racegame_tbMission.tbMissionV.RANK_COUNTER, nRankCount)
	local szMsg = format("Ha ha, đại hiệp trong cuộc đua này được xếp hạng <color=yellow>%d<color>.",  nRankCount)
	
	Msg2MSAll(racegame_tbMission.nMissionId, format("<color=yellow>%s<color> trong cuộc đua này được xếp hạng <color=yellow>%d<color>.",GetName(),  nRankCount))
	Msg2Player(szMsg)
	if nRankCount >= 1 and nRankCount <= 10 then
		AddOwnExp(2000000)
		if random(1,100) <=50 then
			AddItem(4, 239, 1, 1, 0, 0)
			Msg2Player("Nhận được 1 Tử Thủy Tinh")
		end
	elseif nRankCount >= 11 and nRankCount <= 20 then
		AddOwnExp(1000000)
	elseif nRankCount >= 21 and nRankCount <= 30 then
		AddOwnExp(500000)
	end 
	
	SetTask(jiefang_0804_TSK_AwardState, 1)
	if nRankCount >= 30 then
		racegame_tbMission:CloseGame();
	end
	
	NewWorld(nPlayerMapId, racegame_tbMission.tbSignUpPos[1], racegame_tbMission.tbSignUpPos[2])
end

function OnCancel()
end