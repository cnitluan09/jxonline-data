-- 临安　路人　卖油货的
-- byÊºDan_Deng(2003-09-16)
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
	tbDailog.szTitleMsg = "<npc>Thông bao cối! Du tạc cối! Cương khởi oa đích đắc du tạc cối."
	G_TASK:OnMessage("Thiên Nhẫn", tbDailog, "DialogWithNpc")
	tbDailog:Show()
end;
