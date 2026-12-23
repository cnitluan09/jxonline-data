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
	Uworld30 = GetByte(GetTask(30),2)
	if (GetFaction() == "gaibang") or (Uworld30 == 127) then
		Say("Tất cả các dược phẩm ổ đây đều do huynh đệ cái bang tự bào chế cả ", 2, "Giao dịch/yes", "Không giao dịch/no")
	else
		Talk(1,"","Bang chủ có lệnh: Dược phẩm của bổn môn không được bán cho người ngoài")
	end
end
end;

function yes()
	Sale(74)
end;

function no()
end;
