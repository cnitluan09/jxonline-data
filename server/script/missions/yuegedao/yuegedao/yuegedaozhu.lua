-- [stripped post-SHXT] Include("\\script\\task\\150skilltask\\g_task.lua")
Include("\\script\\dailogsys\\g_dialog.lua")

function main()
	local TSK_LV150_SKILL = 2885
	local YUEGEDAO_150SKILL_TASKSTATE = 14
	local nNpcIndex = GetLastDiagNpc()
	local nCurDate = tonumber(GetLocalDate("%Y%m%d%H%M"))
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end
	local tbDailog = DailogClass:new(szNpcName)
	local nTaskStep = floor(GetTask(TSK_LV150_SKILL)/100)
	if nTaskStep < YUEGEDAO_150SKILL_TASKSTATE then
		tbDailog.szTitleMsg = "<npc>Nếu như đại hiệp không hề run sợ, thì hãy phân tài cao thấp với tại hạ đi, là để vang danh thiên hạ, luyện được tuyệt kỹ hay là sẽ bị giam cầm tại đây, thì do trrận chiến này quyết định."
	else
		tbDailog.szTitleMsg = "<npc>Nếu như hữu duyên thì vẫn có thể gặp lại, còn không duyên thì vẫn có cái để nhớ đến nhau, đại hiệp hãy rời đảo đi, con đường giang hồ từ nay về sau xin hãy bảo trọng."
	end
	G_TASK:OnMessage("Nguyệt Ca Đảo", tbDailog, "DialogWithNpc")
	tbDailog:Show() 
end