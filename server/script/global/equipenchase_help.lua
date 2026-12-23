-- 职能　铁匠
-- byÊºLi_Xin(2004-08-18)


function help()
	str = 
	{
		"<#> Quá trình khảm nạm: đặt trang bị vào giao diện chính giữa, sau đó đem vật phẩm khảm nạm đặt vào chỗ tương ứng. Vật phẩm khảm nạm tăng và giảm đẳng cấp đặt vào thanh đẳng cấp; thay đổi thuộc tính ma pháp đặt vào thanh linh lực; thay đổi thuộc tính ngũ hành đặt vào thanh ngũ hành. Nhấn 'Khảm nạm' để hoàn thành. Mặt nạ không thể khảm nạm.",
		"<#> Liên quan khảm nạm thủy tinh/crystalhelp",
		"<#> Liên quan khảm nạm vũ khí /weaponhelp",
		"<#> Liên quan khảm nạm y phục/armorhelp",
		"<#> Liên quan khảm nạm nón/helmhelp",
		"<#> Ta đã biết rồi /no",
	};
	Say(str[1], 5, str[2], str[3], str[4], str[5],str[6])
   	-- Say(str[1], 3,str[2], str[3], str[4])
end

function crystalhelp()
	Talk(1,"","Muốn khảm những vật này không đơn giản chút nào, tiền công rất cao, làm xong cũng chưa chắc là đã vừa ý, thế nào có nuốn khảm không? Đồng ý? Vậy khảm những thứ gì? ")
end

function weaponhelp()
	str = {
		"<#> Gần đây giang hồ xuất hiện đồ phổ có thể tăng đẳng cấp vũ khí. Ngươi có muốn nghe không?",
		"<#> Quá trình thăng cấp đồ phổ vũ khí /onweaponhelp",
		"<#> Lăng Vương Thượng Đoạn Tạo Tàn Biên/onweaponhelp",
		"<#> Huyền Vũ Chùy Chi Đúc Tạo Thuật/onweaponhelp",
		"<#> Long Ngâm Kiếm Đoạn Tạo Đồ/onweaponhelp",
		"<#> Gia Cát Cơ Quát Mật Yếu/onweaponhelp",
		"<#> Liễu Diệp Toái Phong Đao. Tụy Thú Biên/onweaponhelp",
		"<#> Huyền Nguyệt đao Tử Kinh bảo lục/onweaponhelp",
		"<#> Thiên Cơ Côn đồ phổ /onweaponhelp",
		"<#> ám Khí Tổng phổ. Quyển 1/onweaponhelp",
		"<#> Uyên Ương đao. Khai Quang biên/onweaponhelp",
		"<#> Không quan tâm!/no",
	};
    Say(str[1],11,str[2], str[3], str[4], str[5],str[6], str[7], str[8], str[9],str[10], str[11], str[12])
end

function onweaponhelp(nSel)
	strHelp = 
	{
		"<#> Đặt vũ khí cần thăng cấp giữa giao diện khảm nạm, đồ phổ đặt vào thanh đẳng cấp. Nếu phù hợp điều kiện sẽ thăng đẳng cấp",
		"<#> Lăng Vương Thượng Đoạn Tạo Tàn Biên là đồ phổ dùng để tăng đẳng cấp thương. Nghe nói đang trong tay của Thần Bí Thương Nhân ở Dương Châu và Lâm An.",
		"<#> Huyền Võ Chùy Chi Đúc Tạo Thuật là đồ phổ dùng để tăng đẳng cấp chùy. Nghe nói đang ở trong tay Thần Bí Thương Nhân ở Dương Châu và Lâm An.",
		"<#> Long Ngâm Kiếm Đoạn Tạo Đồ là đồ phổ dùng để tăng đẳng cấp kiếm. Nghe nói đang ở trong tay Thần Bí Thương Nhân ở Dương Châu và Lâm An.",
		"<#> Gia Cát Cơ Quát Mật Yếu là đồ phổ dùng để tăng đẳng cấp nỏ. Nghe nói đang ở trong tay Thần Bí Thương Nhân ở Dương Châu và Lâm An.",
		"<#> Liễu Diệp Toái Phong Đao. Tụy Thú Biên là đồ phổ dùng để tăng đẳng cấp phi đao. Nghe nói đang trong tay của Thần Bí Thương Nhân ở Dương Châu và Lâm An.",
		"<#> Huyền Nguyệt Đao Tử Kinh Bảo Lục là đồ phổ dùng để tăng đẳng cấp đao. Nghe nói đang ở trong tay Thần Bí Thương Nhân ở Dương Châu và Lâm An.",
		"<#> Thiên Cơ Côn đồ phổ là đồ phổ dùng để tăng đẳng cấp côn. Nghe nói đang trong tay của Thần Bí Thương Nhân ở Dương Châu và Lâm An.",
		"<#> ám Khí Tổng phổ. Quyển 1 là đồ phổ dùng để tăng đẳng cấp phi tiêu. Nghe nói đang trong tay của Thần Bí Thương Nhân ở Dương Châu và Lâm An.",
		"<#> Uyên Ương đao. Khai Quang biên là đồ phổ vũ khí loại song đao, sử dụng có thể tăng cấp song đao. Nghe nói đang trong tay của Thần Bí Thương Nhân ở Dương Châu và Lâm An.",
	};
	Talk(1,"",strHelp[nSel + 1]);   
end

function armorhelp()
	Talk(1,"","Ta giải thích phương pháp khảm nạm y phục. Dựa vào Băng Tàm Vô Cực Tơ của Thiên sơn Tuyết Linh phối hợp với phương pháp bí truyền của ta qua bao lần đúc luyện sẽ thành công thăng cấp được đẳng cấp y phục. Dựa vào Nam Minh Chi Tinh của Tam Miêu Hoang Nguyên kết hợp với phương pháp bí truyền của ta qua các giai đoạn đúc luyện sẽ thành công giảm được đẳng cấp y phục.")
end

function helmhelp()
	Talk(1,"","Những thứ còn lại này sẽ giúp ngươi tăng được đẳng cấp mũ, nhưng ngươi phải thực hiện đúng theo các bước trình tự của nó, nếu không thì số điểm của ngươi sẽ lại bị giảm xuống ")
end

