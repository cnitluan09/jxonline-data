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
	Uworld37 = GetByte(GetTask(37),2)
	if (GetFaction() == "wudu") or (Uworld37 == 127) then
		Say("Công phu của bổn phái mặc dù là lấy độc làm chủ. Nhưng mà hảo dược 'diệu thủ hồi xuân' cũng không thiếu. Có muốn xem thử không", 2, "Giao dịch/yes", "Không giao dịch/no")
	else
		Talk(1,"","Giáo chủ có lệnh: thuốc của bản phái không được bán cho người ngoài")
	end
end
end

function yes()
Sale(80)
end;

function no()
end;
