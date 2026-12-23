Include([[\script\missions\tong\tong_disciple\head.lua]]);
Include("\\script\\maps\\newworldscript_default.lua")

function OnNewWorld(szParam)
	if (GetGlbValue(GLB_DIS_PHASE) ~= 1) then	--时间已过
		Say("<color=yellow>Tổng quản Hoạt động phường<color>: Thật đáng tiếc, ngươi đến muộn mất rồi, đợi đợt hoạt động sau vậy!", 0)
		NewWorld(GetTask(TK_LEAVERMAPID), GetTask(TK_LEAVERPOSX), GetTask(TK_LEAVERPOSY))
		return
	end
	
	local nPlayerCount = GetMSPlayerCount(DIS_PREPAREMISSIONID, 0);
	if (nPlayerCount >= DIS_ALL_MAXPLAYERCOUNT) then
		Talk(1, "", "<color=yellow>Tổng quản Hoạt động phường<color>: Đã đủ nhân số tham gia hoạt động, ngươi hãy đợi đợt sau!");
		NewWorld(GetTask(TK_LEAVERMAPID), GetTask(TK_LEAVERPOSX), GetTask(TK_LEAVERPOSY))
		return
	end;
	
	setplayerreadystate();	--设置玩家进入游戏的状态
	
	AddMSPlayer(DIS_PREPAREMISSIONID, 1);
	OnNewWorldDefault(szParam)
end

function OnLeaveWorld(szParam)
	setplayerleaverstate();
	OnLeaveWorldDefault(szParam)
end
