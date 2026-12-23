Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\global\\pgaming\\npc\\banngua\\allbanngua.lua")

function main(sel)
if TatNPCBanNguaAllThanh == 1 and ScriptBanNgua ~= 1 then
	Talk(1,"","Tính năng này hiện tại đang tạm đóng!")
	return 1
elseif TatNPCBanNguaAllThanh == 1 and ScriptBanNgua == 1 then
	local tbOpt = {
		{"Giao Dịch",scriptbannguaall},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn mua thuốc gì?<color>", tbOpt)
else
Say("Ngựa của ta cao lớn, cước lực lại tốt! Có thể chạy liền 1 ngày 1 đêm không nghỉ, chắc chắn là ngựa tốt! Mua 1 con đi! ", 2, "Giao dịch/yes", "Không giao dịch/no");
end
end

function yes()
Sale(45);  			
end;


function no()
end;



