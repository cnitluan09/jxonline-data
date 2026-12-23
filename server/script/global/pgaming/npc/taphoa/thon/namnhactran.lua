Include("\\script\\lib\\alonelib.lua");
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\global\\pgaming\\npc\\taphoa\\alltaphoa.lua")

function main(sel)
if TatNPCTapHoaAllThanh == 1 and ScriptMuaTBTapHoa ~= 1 then
	Talk(1,"","Tính năng này hiện tại đang tạm đóng!")
	return 1
elseif TatNPCTapHoaAllThanh == 1 and ScriptMuaTBTapHoa == 1 then
	local tbOpt = {
		{"Giao Dịch",scripttaphoaall},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn mua gì?<color>", tbOpt)
else
	Say("<color=green>Tạp hóa<color>: Bổn tiệm tuy nhỏ nhưng thứ gì cũng có. Khách quan muốn mua gì?"..Note("taphoa_namnhactran"), 2, "Giao dịch/yes", NOTTRADE);
end
end;

function yes()
	Sale(35);  			
end;

function no()
end;







