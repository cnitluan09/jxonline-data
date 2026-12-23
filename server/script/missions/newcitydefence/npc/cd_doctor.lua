function main()
	Say("Quân nhu quan thủ thành: Chỗ ta có nhiều loại dược phẩm quý, những vật phẩm sử dụng chiến trường. Ngươi có thể sử dụng <color=yellow>điểm thưởng Tống Kim<color> đến chỗ ta mua <color=yellow>vật phẩm Tống Kim<color>, nhưng <color=red>Binh sĩ hiệu giác và bồ câu<color> chỉ được sử dụng trong Chiến trường Tống Kim, muốn mua thứ gì?", 3, "Mua dược phẩm/salemedicine", "Mua Vật phẩm Tống Kim/sj_shop_sell", "Hủy bỏ /OnCancel")
end

function salemedicine()
	Sale(131, 1)
end

function sj_shop_sell()
	Sale(98, 4);			
end;

function OnCancel()
end
