
IncludeLib("RELAYLADDER");

function OnDeath(nNpcIndex)
	local nPlayerIndex	= NpcIdx2PIdx(nNpcIndex);
	if nPlayerIndex > 0 then
		local szDeadName	= GetName()
		local szKiller		= doFunByPlayer(nPlayerIndex, GetName)
		local nCount		= doFunByPlayer(nPlayerIndex, GetTask, tbMissionClass.TSK_Kills)
		local szMsg			= format("<color=yellow>%s<color> đánh bại <color=yellow>%s<color>", szKiller, szDeadName)
		doFunByPlayer(nPlayerIndex, SetTask, tbMissionClass.TSK_Kills, nCount + 1)
		doFunByPlayer(nPlayerIndex, Msg2Player, format("Số người đã đánh bại: %d", nCount + 1))
		doFunByPlayer(nPlayerIndex, SetTask, 5980, doFunByPlayer(nPlayerIndex, GetTask, 5980) + 1)
		doFunByPlayer(nPlayerIndex, Ladder_NewLadder, 10231, szKiller, doFunByPlayer(nPlayerIndex, GetTask, 5980), 1)
		doFunByPlayer(nPlayerIndex, Msg2Player, szMsg)
		Msg2Player(szMsg)
	end
	local bilCountKill = GetTask(tbMissionClass.TSK_Kills)
	Msg2Player("Bạn đã gạ gục được <color=yellow>"..bilCountKill.."<color> đối thủ, nhận được <color=yellow>"..(bilCountKill * 500000).."<color> điểm kinh nghiệm!")
	AddOwnExp(bilCountKill*500000)
	Msg2Player("Bạn đã bị trọng thương.")
	tbMissionClass:GotoSignUpPlace()
	local nPlayerCount = tbMissionClass:GetMSPlayerCount(0)
	
	if nPlayerCount == 1 then
		tbMissionClass:OnClose()
	end
end