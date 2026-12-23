--ITEMTYPE
--SKILLTYPE
--SKILLLEVEL
--SKILLNAME

Include([[\script\item\chrismas\chrismasitem.lua]]);

function main()
	tabidx = itemmapcheck(TAB_ACTION);
	if (0 == tabidx and race_ItemMapCheck() == 0) then
		Talk(1, "", "Đạo cụ này không dùng được ở khu vực này.");
		return 1;
	end;
	CastSkill(SKILLTYPE, SKILLLEVEL)
	Msg2Player("<#> Bạn đã bố trí một <color=0xB5FDD7>"..SKILLNAME.."<color>");
end;
