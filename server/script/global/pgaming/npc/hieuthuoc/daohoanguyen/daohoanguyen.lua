Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\global\\pgaming\\npc\\hieuthuoc\\allhieuthuoc.lua")
Include("\\script\\lib\\alonelib.lua");

function main(sel)
if TatNPCHieuThuocAllThanh == 1 and ScriptMuaThuoc ~= 1 then
	Talk(1,"","Tính năng này hiện tại đang tạm đóng!")
	return 1
elseif TatNPCHieuThuocAllThanh == 1 and ScriptMuaThuoc == 1 then
	local tbOpt = {
		{"Giao Dịch",scripthieuthuocall},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn mua thuốc gì?<color>", tbOpt)
else
	Say("<color=green>Hiệu thuốc<color>: Mười dặm quanh đây chỉ có mỗi dược điếm của bổn tiệm thôi! Nhưng bảo đảm khách quan sẽ vừa ý!"..Note("hieuthuoc_daohoanguyen"), 2, "Giao dịch/yes", NOTTRADE);
end
end;


function yes()
	Sale(42);  			
end;


function no()
end;







