Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\global\\pgaming\\npc\\banngua\\allbanngua.lua")

function main()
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
	Say("Ngày trước Chu Mục Vương có 8 con tuấn mã vô địch thiên hạ. Đương thời xưng là 'Bát Câu'. Con ngựa này của ta là hậu thế của một trong 8 con thần mã đó! Có thể ngày đi nghìn dặm! Là một con 'thần mã' khó mà tìm thấy con thứ hai. Mọi người hãy đến xem đi! Giá cao cực kỳ! Muốn mua thì đừng tiếc tiền. Nếu không lúc hối hận sẽ không kịp!", 2, "Giao dịch/yes", "Không giao dịch/no")
end
end;

function yes()
	Sale(43);  				--弹出交易框
end;

function no()
end;
