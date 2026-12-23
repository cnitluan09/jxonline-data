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
Say("Người hành tẩu giang hồ đều cần phải có một con ngựa tốt, con ngựa của ta tuy không phải là danh câu nhưng sức chịu đựng của nó thật kinh người, tính nó lại ôn hoà, mà giá tiền cũng không đắt lắm.", 2, "Giao dịch/yes", "Không giao dịch/no");
end
end;


function yes()
Sale(49);  			
end;


function no()
end;