Include([[\script\missions\libfestival\head.lua]]);
Include("\\script\\maps\\newworldscript_default.lua")

function OnNewWorld(szParam)
	if (GetGlbValue(GLB_CO_PHASE) ~= 1) then	--时间已过
		Say(CO_SIGNNPCNAME.."Xin lỗi! Bạn đã đến trễ. Hoạt động vừa mới bắt đầu. ", 0)
		NewWorld(GetTask(TK_CO_LEAVERMAPID), GetTask(TK_CO_LEAVERPOSX), GetTask(TK_CO_LEAVERPOSY));
		return
	end
	
	local nPlayerCount = GetMSPlayerCount(CO_PREPAREMISSIONID, 0);
	if (nPlayerCount >= CO_ALL_MAXPLAYERCOUNT) then
		Say(CO_SIGNNPCNAME.."Số người tham gia hoạt động này đã đủ, bạn hãy tham gia đợt sau!", 0);
		NewWorld(GetTask(TK_CO_LEAVERMAPID), GetTask(TK_CO_LEAVERPOSX), GetTask(TK_CO_LEAVERPOSY));
		return
	end;
	
	newworld_in_add();
	playergetinprepare();	--设置玩家进入游戏的状态
	AddMSPlayer(CO_PREPAREMISSIONID, 1);
	OnNewWorldDefault(szParam)
end

function OnLeaveWorld(szParam)
	newworld_out_add();
	playerleave();
	OnLeaveWorldDefault(szParam)
end
