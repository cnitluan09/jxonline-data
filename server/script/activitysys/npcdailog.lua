
Include("\\script\\activitysys\\g_activity.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
Include("\\script\\activitysys\\answer.lua")
Include("\\script\\activitysys\\npcfunlib.lua")
--tinhpn 20100706: Vo Lam Minh Chu
-- [stripped post-SHXT] Include("\\script\\bonusvlmc\\fucmain.lua")
Include("\\script\\lib\\objbuffer_head.lua")
Include("\\script\\misc\\eventsys\\type\\npc.lua")
function main()
	local nNpcIndex = GetLastDiagNpc();
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end

	local tbDailog = DailogClass:new(szNpcName)
	EventSys:GetType("AddNpcOption"):OnEvent(szNpcName, tbDailog, nNpcIndex)
	G_ACTIVITY:OnMessage("ClickNpc", tbDailog, nNpcIndex)

	if (szNpcName == "Minh Chủ - ThẩmThăngY") then 
		tbDailog.szTitleMsg = "Dĩ võ học chấn nhiếp thiên hạ!"
		tbDailog:AddOptEntry("Phúc lợi Võ Lâm Minh Chủ", VLMC_main)
	end
	--弹出对话框
	tbDailog:Show()
end