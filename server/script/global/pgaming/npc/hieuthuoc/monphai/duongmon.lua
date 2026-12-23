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
	Uworld37 = GetByte(GetTask(37),1)
	if (GetFaction() == "tangmen") or (Uworld37 == 127) then
		Say(" thuật của Tuyệt Xuân Tẩu bổn môn có thể nói là độc bộ thiên hạ. Tuyệt Xuân Tẩu điều chế những dược hoàn này.", 2, "Giao dịch/yes", "Không giao dịch/no")
	else
		Talk(1,"","Môn chủ có lệnh, dược phẩm của bổn môn không thể bán cho người ngoài!")
	end
end
end;

function yes()
Sale(56)
end;

function no()
end;
