Include([[\script\missions\springfestival\festival_head.lua]]);

function main()
	if (0 == itemuseplacecheck(1)) then
		return 1;
	end;
	local OldSubWorld = SubWorld;
	SubWorld = SubWorldID2Idx(FE_MAPID[2]);
	local nBeginMapID = GetMissionV(MS_FE_BEGINGMAPID);
	local nGroupId = GetTask(TK_FE_GROUPID);
	
	local nMapId = nBeginMapID + nGroupId - 1;
	nMapId = mod(nMapId, FE_SMALLMAPCOUNT) + 1;
	local szFile = [[\settings\maps\]]..FE_MAPPOINTFLORDER..[[\elf_]]..nMapId..[[.txt]];
	local PosX, PosY = getadata(szFile);
	SetPos(floor(PosX / 32), floor(PosY / 32));
	Msg2Player("<#> Bạn sử dụng 1 <color=0xB5FDD7>Độn Địa Phù<color>, nhảy đến vị trí khác trong bản đồ.");
	SubWorld = OldSubWorld;
end;