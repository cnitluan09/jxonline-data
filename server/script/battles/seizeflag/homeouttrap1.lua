--宋方后营外Trap点触发的脚本
IncludeLib("BATTLE");
Include("\\script\\battles\\battlehead.lua")
Include("\\script\\battles\\seizeflag\\head.lua")

function main()
	--如果处于报名阶段时,玩家不能走到对方的领地中去，所以会将玩家扔到大营内
		if(GetCurCamp() == 1) then
				if (BT_GetData(PL_PARAM1) > 0 and BT_GetData(PL_PARAM2) > 0) then
					Msg2Player("Bạn hiện đang giữ cờ, không thể đi vào hậu doanh!")--??ÃằểéếõẽợéÅẽÂ
				else
					SetPos(GetMissionV(MS_HOMEIN_X1), GetMissionV(MS_HOMEIN_Y1))
					SetFightState(0)
					BT_SetData( PL_LASTDEATHTIME, GetGameTime() )
				end
		elseif (GetCurCamp() == 2) then
			Msg2Player("Phía trước sơn cốc chập trùng, chắc chắn có phục binh! Bạn không nên tự tiện xông lên!")
			SetFightState(1)
		end;
end;


