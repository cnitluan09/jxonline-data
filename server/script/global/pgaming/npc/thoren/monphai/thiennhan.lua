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
	Uworld30 = GetByte(GetTask(30),1)
	if (GetFaction() == "tianren") or (Uworld30 == 127) then
		Say("Loại vũ khí này đều do thợ rèn giỏi nhất Kim quốc làm ra, đều là hàng tốt.", 2, "Giao dịch/yes", "Không giao dịch/no");
	else
		Talk(1,"","Giáo chủ có lệnh, vũ khí của bổn giáo chỉ bán cho các đệ tử trung thành.")
	end
end
end;

function yes()
Sale(60)
end;

function no()
end;
