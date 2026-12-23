Include("\\script\\global\\global_zahuodian.lua");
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
	local Buttons = store_sel_extend();
	Say("Khách quan cần gì? Hiện giờ thế đạo hỗn loạn sống được qua ngày thật không dễ, tiệm ta thứ gì cũng rẻ, muốn mua thứ gì?", getn(Buttons), Buttons);
end
end;


function yes()
Sale(8);  			
end;

function BuyChristmasCard()
	Sale(97);
end


function no()
end;


