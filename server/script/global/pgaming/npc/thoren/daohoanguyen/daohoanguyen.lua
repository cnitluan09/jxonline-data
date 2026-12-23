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
	-- Say("Xưa nay anh hùng phối mỹ tửu, danh kiếm phối hiệp sĩ, một cành liễu cũng có thể đả thương được người, nhưng người học võ ai lại không thích có một thanh bảo kiếm sắc bén chứ? Nếu muốn chế tạo trang bị Huyền Tinh hoặc trang bị Hoàng Kim thì có thể đến tìm ta giá cả phải chăng thôi!", 3, "Giao dịch/yes", "chế tạo/onFoundry", "Nhân tiện ghé qua thôi/no");
	Say("<color=green>Thợ rèn<color>: Xưa nay anh hùng phối mỹ tửu, danh kiếm phối hiệp sĩ, một cành liễu cũng có thể đả thương được người, nhưng người học võ ai lại không thích có một thanh bảo kiếm sắc bén chứ?"..Note("thoren_daohoanguyen"), 2, "Giao dịch/yes", NOTTRADE);
end
end;

function yes()
	Sale(40);  			--弹出交易框
end;

function no()
end;







