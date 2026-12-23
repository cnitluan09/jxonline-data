Include([[\script\missions\springfestival\festival_head.lua]]);

function main()
    if (0 == itemuseplacecheck(2)) then
		return 1;
	end;
    local subworld, x, y;
    subworld, x, y = GetWorldPos();
    subworld = SubWorldID2Idx(FE_MAPID[2]);
    nItemIdx = DropItem(subworld, x * 32, y * 32, -1, 6, 1, 1050, 1, 0, 0, 0);
    if (nItemIdx >= 0) then
        SetSpecItemParam(nItemIdx, 1, 2); --1表示真的，2表示假的
        SetSpecItemParam(nItemIdx, 2, 1); --只让一个玩家拣
    end;
end;