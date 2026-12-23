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
Say("Cho dù là Thiên Lý Mã cũng cần phải chọn lựa mới được. Tiếc rằng đời có nhiều kẻ nhìn bề ngoài mà chọn lựa. Thật giả bất phân, thị phi bất minh, thật đáng buồn cười!", 2, "Giao dịch/yes", "Không giao dịch/no");
end
end;


function yes()
Sale(46);  			--弹出交易框
end;


function no()
end;

