Include([[\script\missions\chrismas\ch_head.lua]]);
Include("\\script\\maps\\newworldscript_default.lua")

function OnNewWorld(szParam)
	if (GetGlbValue(GLB_CH_PHASE) ~= 1) then	--时间已过
		Say("<color=yellow>Ông già Noel<color>: Xin lỗi! Bạn đến trễ rồi. Hoạt động vừa bắt đầu. Để ta tiễn ngươi về nhé!", 0)
		NewWorld(GetTask(TK_LEAVERMAPID), GetTask(TK_LEAVERPOSX), GetTask(TK_LEAVERPOSY))
		return
	end
	
	local nPlayerCount = GetMSPlayerCount(CH_PREPAREMISSIONID, 0);
	if (nPlayerCount >= CH_ALL_MAXPLAYERCOUNT) then
		Talk(1, "", "<color=yellow>Ông già Noel<color>: Số người tham gia hoạt động đã quá nhiều, vui lòng đợi lần sau!");
		NewWorld(GetTask(TK_LEAVERMAPID), GetTask(TK_LEAVERPOSX), GetTask(TK_LEAVERPOSY))
		return
	end;
	
	setplayerreadystate();	--设置玩家进入游戏的状态
	
	AddMSPlayer(CH_PREPAREMISSIONID, 1);
	OnNewWorldDefault(szParam)
end

function OnLeaveWorld(szParam)
	setplayerleaverstate();
	OnLeaveWorldDefault(szParam)
end
