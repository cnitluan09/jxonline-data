Include("\\script\\lib\\alonelib.lua");
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\global\\pgaming\\npc\\thoren\\allthoren.lua")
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
	Say("<color=green>Thợ rèn<color>: Người trong giang hồ sao không có cây kiếm bên mình được? ở đây chúng ta có đủ các loại binh khí tốt nhất, anh từ từ chọn."..Note("thoren_namnhactran"), 2, "Giao dịch/yes", NOTTRADE);
end
end;

function yes()
	Sale(34);  			
end






