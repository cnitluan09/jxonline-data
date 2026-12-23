-- 临安　职能　马贩子甲
-- byÊºDan_Deng(2003-09-16)

function main()
	Say("Ngày trước Chu Mục Vương có 8 con tuấn mã vô địch thiên hạ. Đương thời xưng là 'Bát Câu'. Con ngựa này của ta là hậu thế của một trong 8 con thần mã đó! Có thể ngày đi nghìn dặm! Là một con 'thần mã' khó mà tìm thấy con thứ hai. Mọi người hãy đến xem đi! Giá cao cực kỳ! Muốn mua thì đừng tiếc tiền. Nếu không lúc hối hận sẽ không kịp!", 2, "Giao dịch/yes", "Không giao dịch/no")
end;

function yes()
	Sale(43);  				--弹出交易框
end;

function no()
end;
