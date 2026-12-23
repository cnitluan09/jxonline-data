Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\global\\pgaming\\npc\\thoren\\allthoren.lua")
Include("\\script\\lib\\alonelib.lua");
Include("\\script\\global\\equip_system.lua");

function main(sel)
if TatNPCThoRenAllThanh == 1 and ScriptMuaTBThoRen ~= 1 then
	Talk(1,"","Tính năng này hiện tại đang tạm đóng!")
	return 1
elseif TatNPCThoRenAllThanh == 1 and ScriptMuaTBThoRen == 1 then
	local tbOpt = {
		{"Giao Dịch",scriptthorenall},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn mua gì?<color>", tbOpt)
else
	-- Say("<color=green>Thợ rèn<color>: Cả trăm dặm gần đây ai không biết đến đại danh của ta, từ đao, kiếm, côn, thương, kích, mười tám món vũ khí ta đều có đủ, khách quan muốn mua món nào? Còn muốn chế tạo Trang bị Huyền Tinh hay trang bị Hoàng Kim đều phải đến tìm ta, nhất định giá cả phải chăng!"..Note("thoren_macbacthaonguyen"), 3, "Giao dịch/yes", "Chế tạo/OnFoundry", "Nhân tiện ghé qua thôi/no");
	Say("<color=green>Thợ rèn<color>: Cả trăm dặm gần đây ai không biết đến đại danh của ta, từ đao, kiếm, côn, thương, kích, mười tám món vũ khí ta đều có đủ, khách quan muốn mua món nào?"..Note("thoren_macbacthaonguyen"), 2, "Giao dịch/yes", NOTTRADE);
end
end

function yes()
	Sale(13);  				
end;
