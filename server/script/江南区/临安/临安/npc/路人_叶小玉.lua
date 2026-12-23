-- 临安　路人　叶小玉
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
	if (GetSex() == 0) then
		tbDailog.szTitleMsg = "<npc>Công tử, tiểu nữ là người chưa xuất các, người cứ theo ta hoài như vậy, rốt cuộc là có ý gì? Nếu như để cho mẫu nương ta biết được, thì rất phiền phức."
	else
		tbDailog.szTitleMsg = "<npc>Tiểu muội, muội có chuyện gì sao?"
	end
	G_TASK:OnMessage("Thiên Nhẫn", tbDailog, "DialogWithNpc")
	tbDailog:Show()
end;
