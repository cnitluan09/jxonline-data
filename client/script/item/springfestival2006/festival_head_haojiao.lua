--ITEMTYPE
--SKILLTYPE
--SKILLLEVEL2
--SKILLLEVEL3
--SKILLLEVEL41
--SKILLLEVEL42
--ITEMNAME
--ITEMDFFECT

Include([[\script\missions\springfestival\festival_head.lua]]);

function main()
	if (0 == itemuseplacecheck(ITEMTYPE)) then --公共道具检查
		return 1;
	end;
	local i;
	local nGroupId = GetTask(TK_FE_GROUPID);
	
	nGroupId = festival_getgroupid(nGroupId);
	if ("nil" == type(nGroupId)) then
	    Talk(1, "", "Đạo cụ sử dụng bị lỗi!");
	end;
	if (nGroupId < 1 or nGroupId > FE_SMALLMAPCOUNT * 2) then
	    Talk(1, "", "Đạo cụ sử dụng bị lỗi!");
	    return 1;
	end;
	
	local OldPlayer = PlayerIndex;
	local OldName = GetName();
	local idx = 0;
	local pidx;
	for i = 1, FE_MAXPLAYERCOUNT do
		idx, pidx = GetNextPlayer(FE_MISSIONID, idx, nGroupId);
		
		if (pidx > 0 and pidx ~= OldPlayer) then	--选择除玩家外的所有对手；
			PlayerIndex = pidx;
			AddSkillState(SKILLTYPE, SKILLLEVEL2, SKILLLEVEL3, SKILLLEVEL41 * SKILLLEVEL42);
			Msg2Player("<#><color=0xB5FDD7>"..OldName.."<color> sử dụng <color=0xB5FDD7>"..ITEMNAME.."<color>?"..ITEMDFFECT)
		end;
		
		if (0 == idx) then
			break;
		end;
	end;
	PlayerIndex = OldPlayer;
	Msg2Player("<#> Bạn đã sử dụng một <color=0xB5FDD7>"..ITEMNAME.."<color>?"..ITEMDFFECT);
end;