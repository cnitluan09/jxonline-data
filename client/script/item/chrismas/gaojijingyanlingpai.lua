Include([[\script\missions\springfestival\festival_head.lua]]);

function main()
	if (0 == itemuseplacecheck()) then
		return 1;
	end;
	local gametime = GetGameTime()
	SetTask(TK_FE_EXP_BEISHU, 4)
	SetTask(TK_FE_EXP_TIME, gametime)
	Msg2Player("<#> Bạn sử dụng 1 <color=0xB5FDD7>Lệnh bài điểm kinh nghiệm cao cấp<color>, trong 30 giây điểm kinh nghiệm nhận được gấp 4 lần.")
end;