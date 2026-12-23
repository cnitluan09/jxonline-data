-- [stripped post-SHXT] Include("\\script\\task\\150skilltask\\g_task.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\missions\\basemission\\lib.lua")
Include("\\script\\missions\\yuegedao\\yuegemigu\\yuegemiguworld.lua")
Include("\\script\\lib\\player.lua")

function main()
	local nNpcIndex = GetLastDiagNpc()
	local nCurDate = tonumber(GetLocalDate("%Y%m%d%H%M"))
	local szNpcName = GetNpcName(nNpcIndex)
	if NpcName2Replace then
		szNpcName = NpcName2Replace(szNpcName)
	end
	local tbDailog = DailogClass:new(szNpcName)
	if floor(GetTask(2885)/100) == 12 then
		tbDailog.szTitleMsg = "<#><npc>Ta là Nguyệt Ca Đảo Chủ"
		tbDailog:AddOptEntry("Bắt đầu quyết đấu", beginfight, {nNpcIndex})
	else
		tbDailog.szTitleMsg = "<#><npc>Ngươi đánh không thắng nỗi ta đâu, nhanh rời khỏi đây đi"
	end
	tbDailog:AddOptEntry("Ta muốn rời khỏi!", leavemigu)
	tbDailog:Show() 
end

function beginfight(nNpcIndex)
	local szPlayerName = GetName()
	local nRoomId = YueGeMiGuWorld.tbPlayer2RoomId[szPlayerName]
	if nRoomId == nil or nRoomId <= 0 then
		return
	end
	local tbRoom = YueGeMiGuWorld.tbRoomSet[nRoomId]
	if tbRoom == nil then
		return
	end
	local _, _, nMapIndex = GetPos()
	local nMapId = SubWorldIdx2ID(nMapIndex)
	if nMapId ~= 969 then
		return
	end
	tbRoom:ChangeNpc(nNpcIndex, 0)
end

function leavemigu()
	NewWorld(968, 1566, 2836)
end