-- 漠北草原 职能 药贩
-- By: li_xin(2005-01-18)

function main()
	Say("Ông chủ tiệm thuốc: Tuy nơi này là cực Bắc nhưng cũng có những loại dược quí hiếm do thiên nhiên ban tặng, lần này ta phải kiếm lại chút đỉnh, vị khách quan này anh muốn mua gì?", 2, "Giao dịch/yes", "Không giao dịch/no")
end;

function yes()
	Sale(100);  			--弹出交易框
end;

function no()
end;
