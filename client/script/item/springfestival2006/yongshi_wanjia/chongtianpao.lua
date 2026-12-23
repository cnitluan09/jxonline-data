ITEMTYPE = 3; --玩家专用道具
        --CastSkill(669,15)
SKILLTYPE = 700;
SKILLLEVEL = 5;
SKILLNAME = "Pháo Trung Thiên";

Include([[\script\missions\springfestival\festival_head.lua]]);

function main()
	if (0 == itemuseplacecheck(ITEMTYPE)) then --公共道具
		return 1;
	end;
	if (0 == festival_checkinterver()) then
        return 1;
    end;
	CastSkill(SKILLTYPE, SKILLLEVEL)
	Msg2Player("<#> Bạn đã sử dụng một <color=0xB5FDD7>"..SKILLNAME.."<color>");
end;
