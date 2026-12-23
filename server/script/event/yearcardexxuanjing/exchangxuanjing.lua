function onYearCardGift()
	Say( " ", 2, "Ta muốn nhận lãnh/year_GetCardGift", "Lát nữa quay lại/onCancel" )
end

function year_GetCardGift()
	local nCurEPValue = GetExtPoint( 3 );
	if( nCurEPValue >= 1 ) then
		if( nCurEPValue > 32767 ) then
			Say( "Dữ liệu có chút sai sót, xin hãy liên lạc với GM để được giải quyết! Cảm ơn quý khách đã tham gia hoạt động!", 0 );
		else
			Say("Ngươi xác định nhận quà thẻ đầu năm chứ? (Sau khi xác định xin đừng rời mạng!) ", 2, "Xác nhận/year_getgiftok", "Hủy bỏ /no");
		end
	else
		Talk( 1, "", "Trong thời gian diễn ra hoạt động bạn chưa nạp thẻ đầu năm (hoặc đã lãnh qua) , khi nạp thẻ đầu năm sẽ nhận được quà, đừng bỏ lỡ cơ hội <color=yellow>5 viên <color> <color=red>Huyền Tinh Khoáng Thạch cấp 6<color> và <color=yellow>5 viên <color> <color=red> Huyền Tinh Khoáng Thạch cấp 7<color> đấy nhé!" );
	end
end

function year_getgiftok()
	PayExtPoint( 3, 1);
	Msg2Player("Đang lấy quà thẻ đầu năm cho bạn! Trong thời gian này xin đừng rời mạng!")
end

function no()
end