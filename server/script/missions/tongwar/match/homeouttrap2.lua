Include("\\script\\missions\\tongwar\\match\\head.lua")


function main()
	--如果处于报名阶段时,玩家不能走到对方的领地中去，所以会将玩家扔到大营内
		if(GetCurCamp() == 2) then
				SetPos(GetMissionV(MS_HOMEIN_X2), GetMissionV(MS_HOMEIN_Y2))
				SetFightState(0)
				tongwar_setdata( TONGWAR_RLTASK_LASTDTIME, GetGameTime() )
		elseif (GetCurCamp() == 1) then
			Msg2Player("Phía trước sơn cốc chập trùng, chắc chắn có phục binh! Bạn không nên tự tiện xông lên!")
			SetFightState(1)
		end;
end;


