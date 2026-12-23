Include("\\script\\missions\\tong\\tong_springfestival\\head.lua");
Include("\\script\\maps\\newworldscript_default.lua")

function OnNewWorld(szParam)
	if (GetGlbValue(GLB_SF_PHASE) ~= 1) then	--时间已过
		Say("Tổng quản Hoạt động phường".."Thật đáng tiếc, ngươi đến muộn mất rồi, đợi đợt hoạt động sau vậy!", 0)
		NewWorld(GetTask(TK_LEAVERMAPID), GetTask(TK_LEAVERPOSX), GetTask(TK_LEAVERPOSY));
		return
	end
	
	local nPlayerCount = GetMSPlayerCount(SF_PREPAREMISSIONID, 0);
	if (nPlayerCount >= SF_ALL_MAXPLAYERCOUNT) then
		Say("Tổng quản Hoạt động phường".."Số người tham gia hoạt động này đã đủ, bạn hãy tham gia đợt sau!", 0);
		NewWorld(GetTask(TK_LEAVERMAPID), GetTask(TK_LEAVERPOSX), GetTask(TK_LEAVERPOSY));
		return
	end;
	
	festival_setplayertoprepare();	--设置玩家进入游戏的状态
	
	AddMSPlayer(SF_PREPAREMISSIONID, 1);
	OnNewWorldDefault(szParam)
end

function OnLeaveWorld(szParam)
	festival_setplayerleaverstate();
	OnLeaveWorldDefault(szParam)
end
