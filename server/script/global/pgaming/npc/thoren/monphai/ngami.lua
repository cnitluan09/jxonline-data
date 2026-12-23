Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\global\\pgaming\\npc\\thoren\\allthoren.lua")

function main(sel)
if TatNPCThoRenAllThanh == 1 and ScriptMuaTBThoRen ~= 1 then
	Talk(1,"","Tính năng này hiện tại đang tạm đóng!")
	return 1
elseif TatNPCThoRenAllThanh == 1 and ScriptMuaTBThoRen == 1 then
	local tbOpt = {
		{"Giao Dịch",scriptthorenall},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn mua gì?<color>", tbOpt)
else
	Uworld36 = GetByte(GetTask(36),1)
	if (GetFaction() == "emei") or (Uworld36 == 127) then
		Say("đệ tử bổn phái đều là nữ nhi mềm yếu, vì thế đa số các loại binh đao đều nhẹ nhàng linh hoạt", 2, "Giao dịch/yes", "Không giao dịch/no")
	else
		Talk(1,"","Chưởng môn có lệnh: binh khí môn phái chỉ bán cho tỷ muội đồng môn!")
	end
end
end;

function yes()
Sale(51)
end;

function no()
end;
