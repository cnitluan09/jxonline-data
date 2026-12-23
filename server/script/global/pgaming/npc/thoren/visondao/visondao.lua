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
	--Say("Muốn sống được trên Tây Sơn Tự àh, không có binh khí lợi hại của ta e rằng ngươi chịu nhiều thiệt thòi đó. Ngươi có muốn mua gì không? Còn muốn chế tạo Trang bị Huyền Tinh hoặc trang bị Hoàng Kim thì cứ đến tìm ta giá cả phải chăng thôi!", 3, "Giao dịch/yes", "chế tạo/onFoundry", "Nhân tiện ghé qua thôi/no")
	Say("<color=green>Thợ rèn<color>: Muốn sống được trên Vi Sơn đảo àh, không có binh khí lợi hại của ta e rằng ngươi chịu nhiều thiệt thòi đó. Ngươi có muốn mua gì không?"..Note("thoren_visondao"), 2, "Giao dịch/yes", NOTTRADE);
end
end

function yes()
	Sale(13);  				
end;
