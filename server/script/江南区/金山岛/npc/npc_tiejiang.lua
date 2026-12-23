-- 西山屿 职能 铁匠
-- By: li_xin(2005-01-27)
--update:zhaowenyi(2005-02-20)增加紫色及黄金装备铸造

Include("\\script\\global\\紫色及黄金装备铸造.lua")
function main(sel)
	--Say("Muốn sống được trên Tây Sơn Tự àh, không có binh khí lợi hại của ta e rằng ngươi chịu nhiều thiệt thòi đó. Ngươi có muốn mua gì không? Còn muốn chế tạo Trang bị Huyền Tinh hoặc trang bị Hoàng Kim thì cứ đến tìm ta giá cả phải chăng thôi!", 3, "Giao dịch/yes", "chế tạo/onFoundry", "Nhân tiện ghé qua thôi/no")
	Say("Muốn sống được trên Tây Sơn Tự àh, không có binh khí lợi hại của ta e rằng ngươi chịu nhiều thiệt thòi đó. Ngươi có muốn mua gì không? Còn muốn chế tạo Trang bị Huyền Tinh hoặc trang bị Hoàng Kim thì cứ đến tìm ta giá cả phải chăng thôi!", 
			2, "Giao dịch/yes", 			
			"Nhân tiện ghé qua thôi/no")
end;

function yes()
	Sale(13);  				
end;

function no()
end;
