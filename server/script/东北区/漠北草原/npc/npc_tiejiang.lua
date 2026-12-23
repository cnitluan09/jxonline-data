-- 漠北草原 职能 铁匠
-- By: li_xin(2005-01-18)
--update:zhaowenyi(2005-02-20)增加紫色及黄金装备铸造

Include("\\script\\global\\紫色及黄金装备铸造.lua")
function main(sel)
	--Say("ở trăm dặm gần đây ai không biết đến đại danh ta, từ đao, kiếm, côn, thương, kích, mười tám món vũ khí ta đều có đủ, khách quan muốn mua món nào? Còn muốn chế tạo Trang bị Huyền Tinh hay trang bị Hoàng Kim đều phải đến tìm ta, nhất định giá cả phải chăng!", 3, "Giao dịch/yes", "chế tạo/onFoundry", "Nhân tiện ghé qua thôi/no")
	Say("ở trăm dặm gần đây ai không biết đến đại danh ta, từ đao, kiếm, côn, thương, kích, mười tám món vũ khí ta đều có đủ, khách quan muốn mua món nào? Còn muốn chế tạo Trang bị Huyền Tinh hay trang bị Hoàng Kim đều phải đến tìm ta, nhất định giá cả phải chăng!", 
			2, 
			"Giao dịch/yes", 
--			"chế tạo/onFoundry", 
			"Nhân tiện ghé qua thôi/no")
end;

function yes()
	Sale(13);  				
end;

function no()
end;
