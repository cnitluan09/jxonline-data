-- ====================== 文件信息 ======================

-- 剑侠情缘网络版大陆版 - 擂台美女
-- 文件名　：npc_beauty.lua
-- 创建者　：子非魚
-- 创建时间：2011-05-03 10:26:19

-- ======================================================
Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\dailogsys\\g_dialog.lua")
Include("\\script\\activitysys\\playerfunlib.lua")

function main(nNpcIndex)
	local szName = GetName();
	
	local nNpcIndex = GetLastDiagNpc()
	local szNpcName = GetNpcName(nNpcIndex)
	local nParam1 = GetNpcParam(nNpcIndex, 1);
	local tbDailog = DailogClass:new(szNpcName)
	tbDailog.szTitleMsg = "<npc>Họ nói rằng hễ mà nghe ta dạo xong khúc nhạc này đều cảm thấy khảng khái tinh thần, khi tu luyện cũng làm tăng một phần công lực, ngươi nghe thử xem quả thật có chuyện kỳ lạ như vậy sao?"
	G_ACTIVITY:OnMessage("ClickNpc", tbDailog, nNpcIndex)
	
	tinsert(tbDailog, {"Lợi hại đến như vậy sao, vậy thì ta nghe thử xem.", onBeautyState, {szName, nParam1}});
	tinsert(tbDailog, {"Thôi thôi, ta không có thú với mấy cái trò này đâu."})
	CreateNewSayEx(tbDailog.szTitleMsg, tbDailog)
	
end

function onBeautyState(szName, nParam1)
	DynamicExecuteByPlayer(PlayerIndex, "\\script\\missions\\bairenleitai\\hundred_arena.lua", "HundredArena:AddDoubleState", szName, nParam1);
end

function OnTimer(nNpcIndex)
	DelNpc(nNpcIndex);
end
