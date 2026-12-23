Include([[\script\missions\springfestival\festival_head.lua]]);

function main()
	if (0 == itemuseplacecheck()) then
		return 1;
	end;
	local i;
	local nGroupId = GetTask(TK_FE_GROUPID);
	nGroupId = festival_getgroupid(nGroupId);
	local OldPlayer = PlayerIndex;
	local tabPlayer = {};
	
	local szName;
	local idx = 0;
	local pidx;
	local j = 1;
	for i = 1, FE_MAXPLAYERCOUNT do
		idx, pidx = GetNextPlayer(FE_MISSIONID, idx, nGroupId);
		if (pidx > 0 and pidx ~= OldPlayer) then	--选择除玩家外的所有对手；
			PlayerIndex = pidx;
			szName = GetName();
			tabPlayer[j] = festival_make_option("useqk");
			j = j + 1;
		end;
		
		if (0 == idx) then
			break;
		end;
	end;
	
	PlayerIndex = OldPlayer;
	tabPlayer[ getn(tabPlayer) + 1 ] = "Hủy bỏ /giveback_yu"
	Say("Bạn muốn sử dụng dụng cụ <color=0xB5FDD7>Càn Khôn Na Di Phù<color> với đối thủ nào?", getn(tabPlayer), tabPlayer);
end;

function useqk(szName)
	local pidx = festival_check_pl(szName)
	if (not pidx) then
		giveback_yu()
		return
	end
	
	local OldName = GetName()
	local OldPlayer = PlayerIndex;
	PlayerIndex = pidx;
	
	local nBeginMapID = GetMissionV(MS_FE_BEGINGMAPID);
	local nGroupId = GetTask(TK_FE_GROUPID);
	
	local nMapId = nBeginMapID + nGroupId - 1;
	nMapId = mod(nMapId, FE_SMALLMAPCOUNT) + 1;
	local szFile = [[\settings\maps\]]..FE_MAPPOINTFLORDER..[[\player.txt]];
	local PosX, PosY = getadatabetween(szFile, 8 + 8 * nMapId, 15 + 8 * nMapId);
	PlayerIndex = pidx;
	SetPos(floor(PosX / 32), floor(PosY / 32));
	
	Msg2Player("<#><color=0xB5FDD7>"..OldName.."<color> sử dụng 1 <color=0xB5FDD7>Càn Khôn Na Di Phù<color> với bạn, đảo lộn vị trí của bạn.");
	PlayerIndex = OldPlayer;
	Msg2Player("<#> Bạn<color=0xB5FDD7>"..szName.."<color>sử dụng 1 <color=0xB5FDD7>Càn Khôn Na Di Phù<color> cho đối thủ, đảo lộn vị trí của bạn.");
end;

function giveback_yu()
	AddItem(6,1,985,1,0,0,0)
end
