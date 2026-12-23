Include("\\script\\activitysys\\g_activity.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\missions\\tianchimijing\\floor_templet\\game.lua")
function main()
	local nNpcIndex = GetLastDiagNpc();
	local nCurDate = tonumber(GetLocalDate("%Y%m%d%H%M"))
	local nDate = tonumber(GetLocalDate("%y%m%d%H"));
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end
	
	local tbDailog = DailogClass:new(szNpcName)
	tbDailog.szTitleMsg = "<#><npc>Mỗi ngày Huàn Nhan Quảng Dương đều luyện công ở đây, ông ta cất giữ một số lương lớn kho báu, Dục Đồ Đông Sơn Tái Khởi, Tái Độ Công Tống, tiểu hiệp ngươi nhất định phải đánh bại hắn."
	G_ACTIVITY:OnMessage("ClickNpc", tbDailog)	
	
	tbDailog:AddOptEntry("Chỗ này đáng sợ quá, ta muốn rời khỏi nơi quỷ quái này", OnLeave)
	tbDailog:Show()
end

function OnLeave()
	Game:MoveTo(934, "\\settings\\maps\\tianchimijing\\common\\exit.txt")
end