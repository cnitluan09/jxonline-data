Include([[\script\missions\springfestival\festival_head.lua]]);

ITEMNAME = "Hỗn Thuần Cổ ";
function main()
	if (0 == itemuseplacecheck(2)) then
		return 1;
	end;
	local i;
	local nGroupId = GetTask(TK_FE_GROUPID);
	nGroupId = festival_getgroupid(nGroupId);
	local OldPlayer = PlayerIndex;
	local nBeginMapID = GetMissionV(MS_FE_BEGINGMAPID);
	
	local tabPlayer = {};
	local szName = GetName();
	local idx = 0;
	local pidx;
	for i = 1, FE_MAXPLAYERCOUNT do
		idx, pidx = GetNextPlayer(FE_MISSIONID, idx, nGroupId);
		if (pidx > 0 and pidx ~= OldPlayer) then	--选择除玩家外的所有对手；
			tabPlayer[i] = pidx;
		end;
		
		if (0 == idx) then
			break;
		end;
	end;
	
	local nCount = getn(tabPlayer);
	for i = 1, nCount do 
	    if (tabPlayer[i] > 0) then
	        PlayerIndex = tabPlayer[i];
	        festival_go_back(nBeginMapID)
			Msg2Player("<#><color=0xB5FDD7>"..szName.."<color> sử dụng <color=0xB5FDD7>"..ITEMNAME.."<color>, khiến cho các đối thủ bị chuyển đi một khu vực bất kỳ khác.");
	    end;
	end;
	
	PlayerIndex = OldPlayer;
end;
