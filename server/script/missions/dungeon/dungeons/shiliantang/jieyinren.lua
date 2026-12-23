Include("\\script\\activitysys\\g_activity.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\activitysys\\playerfunlib.lua")
Include("\\script\\missions\\dungeon\\npcdialog.lua")
Include("\\script\\missions\\dungeon\\dungeonmanager.lua")

function main()	
	local nNpcIndex = GetLastDiagNpc();
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end

	local tbDailog = DailogClass:new(szNpcName)
	tbDailog.szTitleMsg = "<#><npc>Xin chào vị đại hiệp, ngươi có thể tham gia thí luyện, đã có thí luyện thiếp của bổn minh chưa?"
	
	G_ACTIVITY:OnMessage("ClickNpc", tbDailog, nNpcIndex)
	
	tbDailog:AddOptEntry("Chính xác, xin đại nhân hãy dẫn ta vào.",enter_shiliantang)
	
	--弹出对话框
	tbDailog:Show()
end

function enter_shiliantang_callback(nPlayerIndex, tbDungeonData, bSaved)
	local nOldPlayer = PlayerIndex;
	PlayerIndex = nPlayerIndex;
	if (tbDungeonData == nil) then
		if (PlayerFunLib:CheckItemInBag("return {tbProp={6,1,2317,-1,-1,0},}", 1, "Lần tuyển chọn này cực kỳ quan trọng, xin hãy xuất trình thí luyện thiếp mới có thể tham gia") ~= 1) then
			return
		end
	end
	
	tbDungeonManager:OpenDungeon("Thí Luyện Đường");
			
	PlayerIndex = nOldPlayer;
end
function enter_shiliantang()
	local tbDungeon = tbDungeonManager:GetMineDungeon("Thí Luyện Đường", 1);
	if (tbDungeon == nil) then
		RemoteExc("\\script\\mission\\dungeon\\datamanager.lua", "tbDDManager:CheckExist", {925, GetName()},
			"\\script\\missions\\dungeon\\dungeons\\shiliantang\\jieyinren.lua", "enter_shiliantang_callback", {PlayerIndex});
	else
		tbDungeonManager:EnterDungeon(tbDungeon.nDungeonId, PlayerIndex);
	end
end