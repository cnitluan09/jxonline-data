--中原南区 襄阳to宋金战场
--Trap ID：中原南区 49
Include("\\script\\battles\\battlehead.lua")
function main(sel)
	if ( GetLevel() < 40 ) then
		Talk( 1, "", "Chiến trường Tống Kim gian khổ khốc liệt, ngươi chưa đạt đến cấp 40 hãy về luyện thêm rồi hãy tính." );
	elseif ( GetLevel() >= 40 and GetLevel() < 80 ) then
		NewWorld( 323, 1541, 3178);
		SetFightState(0);
		Msg2Player( "Đến nơi báo danh Chiến Trường Tống Kim Sơ Cấp" );
	elseif ( GetLevel() >= 80 and GetLevel() < 120 ) then
		NewWorld( 324, 1541, 3178);
		SetFightState(0);
		Msg2Player( "Đến nơi báo danh Chiến Trường Tống Kim Trung Cấp" );
	else
		NewWorld( 325, 1541, 3178);
		SetFightState(0);
		Msg2Player( "Đến nơi báo danh Chiến Trường Tống Kim Cao Cấp" );
	end
end;