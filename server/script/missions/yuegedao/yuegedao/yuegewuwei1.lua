-- [stripped post-SHXT] Include("\\script\\task\\150skilltask\\g_task.lua")
Include("\\script\\dailogsys\\g_dialog.lua")

function main()
	local nNpcIndex = GetLastDiagNpc();
	local nCurDate = tonumber(GetLocalDate("%Y%m%d%H%M"))
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end
	local tbDailog = DailogClass:new(szNpcName)
	tbDailog.szTitleMsg = "<npc>Đã nhiều năm qua, ta chỉ thấy toàn là những người lên đảo, nhưng chưa thấy một ai luận kiếm thành công để rời đảo, đại hiệp ngươi thật là hữu tình rồi."
	G_TASK:OnMessage("Nguyệt Ca Đảo", tbDailog, "DialogWithNpc")
	tbDailog:Show() 
end