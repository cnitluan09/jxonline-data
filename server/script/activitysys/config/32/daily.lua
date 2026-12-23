Include("\\script\\activitysys\\config\\32\\head.lua")
Include("\\script\\activitysys\\config\\32\\variables.lua")
Include("\\script\\activitysys\\config\\32\\killdailytask.lua")
Include("\\script\\activitysys\\config\\32\\gatherdailytask.lua")
Include("\\script\\activitysys\\config\\32\\talkdailytask.lua")
Include("\\script\\lib\\log.lua")
--Phong vân lệnh bài - ghi nhận số lần hoàn thành nhiệm vụ Võ lâm minh chủ - Modified by DinhHQ - 20110920
Include("\\script\\activitysys\\g_activity.lua")

function pActivity:IsOpen()
	return 1;
end

function pActivity:Init()
	%tbKillDailyTask:Init();
	%tbGatherDailyTask:Init();
	%tbTalkDailyTask:Init();
end

function pActivity:AcceptKillTask()
	%tbLog:PlayerActionLog("TinhNangKey","NhanNhiemVuThamThangY")
	%tbKillDailyTask:AcceptTask();
end

function pActivity:AcceptTalkTask()
	%tbLog:PlayerActionLog("TinhNangKey","NhanNhiemVuThamThangY")
	%tbTalkDailyTask:AcceptTask();
end

function pActivity:AcceptGatherTask()
	%tbLog:PlayerActionLog("TinhNangKey","NhanNhiemVuThamThangY")
	%tbGatherDailyTask:AcceptTask();
end

function pActivity:CompletKillTask()
	if (PlayerFunLib:CheckFreeBagCell(1,"default") ~= 1) then
		return
	end
	
	if (%tbKillDailyTask:CompleteTask() == 1) then
		--Phong vân lệnh bài - ghi nhận số lần hoàn thành nhiệm vụ Võ lâm minh chủ - Modified by DinhHQ - 20110920
		G_ACTIVITY:OnMessage("FinishVLMC_VNG", "KillTask");
		--Thay đổi phần thưởng nhiệm vụ giết quái hàng ngày - Modified By DinhHQ - 20110810
		tbAwardTemplet:GiveAwardByList({nExp = 1500000}, format("Hoàn thành nhiệm vụ hàng ngày(%s) nhận được %d cái %s", "Nhiệm vụ Sát quái ", 15000000, "kinh nghiệm "));
		Talk(1,"",format("%s, Ngươi quả là một vị đại hiệp. Đây là món quà nhỏ ta tặng cho ngươi, mong hãy nhận lấy. Ngày mai gặp lại nhé.", GetSex() == 1 and "Chị " or "Ca Ca"));
		
	end
end

function pActivity:CompletTalkTask()
	if (PlayerFunLib:CheckFreeBagCell(1,"default") ~= 1) then
		return
	end
	
	if (%tbTalkDailyTask:CompleteTask() == 1) then
		--Phong vân lệnh bài - ghi nhận số lần hoàn thành nhiệm vụ Võ lâm minh chủ - Modified by DinhHQ - 20110920
		G_ACTIVITY:OnMessage("FinishVLMC_VNG", "TalkTask");
		--Thay đổi phần thưởng nhiệm vụ đối thoại hàng ngày - Modified By DinhHQ - 20110810
		tbAwardTemplet:GiveAwardByList({nExp = 1500000}, format("Hoàn thành nhiệm vụ hàng ngày(%s) nhận được %d cái %s", "Nhiệm vụ Đối thoại ", 15000000, "kinh nghiệm "));
		Talk(1,"",format("%s, Ngươi quả là một vị đại hiệp. Đây là món quà nhỏ ta tặng cho ngươi, mong hãy nhận lấy. Ngày mai gặp lại nhé.", GetSex() == 1 and "Chị " or "Ca Ca"));
		
	end
end

function pActivity:CompletGatherTask()
	if (PlayerFunLib:CheckFreeBagCell(1,"default") ~= 1) then
		return
	end
	
	if (%tbGatherDailyTask:CompleteTask() == 1) then
		--Phong vân lệnh bài - ghi nhận số lần hoàn thành nhiệm vụ Võ lâm minh chủ - Modified by DinhHQ - 20110920
		G_ACTIVITY:OnMessage("FinishVLMC_VNG", "GatherTask");
		--Thay đổi phần thưởng nhiệm vụ thu thập hàng ngày - Modified By DinhHQ - 20110810
		tbAwardTemplet:GiveAwardByList({nExp = 1000000}, format("Hoàn thành nhiệm vụ hàng ngày(%s) nhận được %d cái %s", "Nhiệm vụ thu thập", 10000000, "kinh nghiệm "));
		Talk(1,"",format("%s, Ngươi quả là một vị đại hiệp. Đây là món quà nhỏ ta tặng cho ngươi, mong hãy nhận lấy. Ngày mai gặp lại nhé.", GetSex() == 1 and "Chị " or "Ca Ca"));
		
	end
end

function pActivity:TalkToNpc()
	%tbTalkDailyTask:TalkToNpc();
end