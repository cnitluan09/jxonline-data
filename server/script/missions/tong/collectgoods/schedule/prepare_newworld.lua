Include([[\script\missions\tong\collectgoods\head.lua]]);
Include("\\script\\maps\\newworldscript_default.lua")

function OnNewWorld(szParam)
	if (GetGlbValue(GLB_COLLG_PHASE) ~= 1) then	--时间已过
		Say("<color=yellow>Tổng quản Hoạt động phường<color>: Thật ngại quá, người dẫn đường vừa đưa một số hiệp khách đi rồi, một lúc sau mới quay về, hãy đợi đợt sau vậy.", 0)
		Msg2Player("Hoạt động đang diễn ra, hãy chờ đợi đợt hoạt động sau.");
		NewWorld(GetTask(TK_LEAVERMAPID), GetTask(TK_LEAVERPOSX), GetTask(TK_LEAVERPOSY))
		return
	end
	
	local nPlayerCount = GetMSPlayerCount(COLLG_PREPAREMISSIONID, 0);
	if (nPlayerCount >= COLLG_ALL_MAXPLAYERCOUNT) then
		Talk(1, "", "<color=yellow>Tổng quản Hoạt động phường<color>: Đã đủ nhân số tham gia hoạt động, ngươi hãy đợi đợt sau!");
		NewWorld(GetTask(TK_LEAVERMAPID), GetTask(TK_LEAVERPOSX), GetTask(TK_LEAVERPOSY))
		return
	end;
	
	collg_setplayerreadystate();	--设置玩家进入游戏的状态
	AddMSPlayer(COLLG_PREPAREMISSIONID, 1);
	OnNewWorldDefault(szParam)
end

function OnLeaveWorld(szParam)
	collg_setplayerleaverstate();
	OnLeaveWorldDefault(szParam)
end
