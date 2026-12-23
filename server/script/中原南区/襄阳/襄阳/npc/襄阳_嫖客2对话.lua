--中原南区 襄阳府 嫖客2对话
-- [stripped post-SHXT] Include("\\script\\task\\150skilltask\\g_task.lua")
Include("\\script\\dailogsys\\g_dialog.lua")

function main(sel)
		local nNpcIndex = GetLastDiagNpc();
		local nCurDate = tonumber(GetLocalDate("%Y%m%d%H%M"))
		local szNpcName = GetNpcName(nNpcIndex)
		if NpcName2Replace then
			szNpcName = NpcName2Replace(szNpcName)
		end
		local tbDailog = DailogClass:new(szNpcName)
		tbDailog.szTitleMsg = "<npc>Thời cuộc bây giờ những con dân bá tánh ngay cơm cũng không có mà ăn cho đủ no, quan lại thì tác lạc khắp nơi."
		G_TASK:OnMessage("Thúy Yên", tbDailog, "DialogWithNpc")
		tbDailog:Show() 
end;


