Include("\\script\\task\\newtask\\education\\jiaoyutasknpc.lua")
Include("\\script\\task\\newtask\\newtask_head.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\global\\pgaming\\npc\\hieuthuoc\\allhieuthuoc.lua")
function main()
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
		Say("Thạch Cổ Trấn tổ truyền, bảo đảm trị bá bệnh, Khách quan muốn mua gì?", 3, "Giao dịch/yes","Ta đến nhận nhiệm vụ Sơ nhập/yboss", "Không giao dịch/no")
end
end;

function yes()
	Sale(85);   		
end;

function no()
end;
