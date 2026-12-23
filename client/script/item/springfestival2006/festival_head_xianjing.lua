--ITEMTYPE
--SKILLTYPE
--SKILLLEVEL
--SKILLNAME

Include([[\script\missions\springfestival\festival_head.lua]]);

function main()
	if (0 == itemuseplacecheck(ITEMTYPE)) then --公共道具
		return 1;
	end;
	CastSkill(SKILLTYPE, SKILLLEVEL)
	Msg2Player("<#> Bạn đã bố trí một <color=0xB5FDD7>"..SKILLNAME.."<color>");
end;
