function main()
	Say("Ha ha! Thấy nhiều cao thủ tụ tập ở đây thật khiến người cảm động! Không giấu gì ngươi dược phẩm ở tiệm ta là rẻ nhất, muốn mua thứ gì?", 2, "Ta chỉ đến xem!/want2sale", "Không mua đâu/OnCancel")
end

function OnCancel()
end

function want2sale()
	Sale(53)
end