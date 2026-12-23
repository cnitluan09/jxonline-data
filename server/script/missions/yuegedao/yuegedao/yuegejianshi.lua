-- [stripped post-SHXT] Include("\\script\\task\\150skilltask\\g_task.lua")
Include("\\script\\dailogsys\\g_dialog.lua")

function main()
	local nNpcIndex = GetLastDiagNpc()
	local nCurDate = tonumber(GetLocalDate("%Y%m%d%H%M"))
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end
	local tbDailog = DailogClass:new(szNpcName)
	tbDailog.szTitleMsg = "<npc>Thị phi thành bại chuyển đầu không, biết bao nhiêu võ lâm cao thủ đã bị chôn vùi tại chốn này, đáng tiếc là khi luận kiếm, chỉ vì muốn đạt được bí kíp tuyệt võ học, không ít hiệp sĩ vẫn không ngại hiểm nguy. Đại hiệp tuổi hẵng còn trẻ, xin hãy thận trọng mà hành xử."
	G_TASK:OnMessage("Nguyệt Ca Đảo", tbDailog, "DialogWithNpc")
	tbDailog:Show() 
end