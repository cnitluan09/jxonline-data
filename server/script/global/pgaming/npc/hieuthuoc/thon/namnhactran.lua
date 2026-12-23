Include("\\script\\lib\\alonelib.lua");
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\global\\pgaming\\npc\\hieuthuoc\\allhieuthuoc.lua")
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
	Say("<color=green>Hiệu thuốc<color>: Thuốc của bổn tiệm toàn là thứ thượng hạng, có bệnh trị bệnh, không bệnh cường thân, có muốn mua một ít không?"..Note("hieuthuoc_namnhactran"), 2, "Giao dịch/yes", NOTTRADE);
end
end;

function yes()
	Sale(36);  			
end;

function no()
end;







