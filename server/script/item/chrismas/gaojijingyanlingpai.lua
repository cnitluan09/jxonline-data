Include([[\script\item\chrismas\chrismasitem.lua]]);

function main()
	local tabidx = itemmapcheck(TAB_ACTION);
	if (0 == tabidx) then
		return 1;
	end;
	if (TAB_ACTION[tabidx][7][1] ~= 0 and TAB_ACTION[tabidx][7][2] ~= 0) then
		SetTask(TAB_ACTION[tabidx][7][1], 4)
		SetTask(TAB_ACTION[tabidx][7][2], GetCurServerTime() + 30)
	end;
	
	Msg2Player("<#> Bạn sử dụng 1 <color=0xB5FDD7>Lệnh bài điểm kinh nghiệm cao cấp<color>, trong 30 giây điểm kinh nghiệm nhận được gấp 4 lần.")
end;