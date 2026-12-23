function main()
	local a = "Thuyền rồng nhỏ = 1 đầu rồng + 1 đuôi rồng + 1 thân rồng + 1sườn rồng + 4 mái chèo + 1 bánh lái + 1 trống";
	local b = "<enter>Thuyền rồng truyền thống = 1 Thuyền rồng nhỏ + 4 mái chèo";
	local c = "<enter>Mã đầu thuyền rồng = 1 Thuyền rồng nhỏ + 1 Thuyền rồng truyền thống + 1 đầu rồng";
	Say(a..b..c, 2, "Trang kế /nextpage", "Đóng/no");
	return 1;
end

function nextpage()
	local d = " Thuyền rồng đầu phụng = 1 Thuyền rồng đầu ngựa + 1 Thuyền rồng truyền thống + 1 đầu rồng";
	local e = "<enter>Thuyền rồng hình thú = 1 Thuyền rồng đầu phụng + 1 Thuyền rồng đầu ngựa + 1 đầu rồng";
	local f = "<enter>Thuyền rồng loại lớn = 1 Thuyền rồng hình thú + 1 Thuyền rồng đầu phụng + 1 Thuyền rồng đầu ngựa";
	Say(d..e..f, 2, "Trang trước/main", "Đóng/no");
end

function no()
end