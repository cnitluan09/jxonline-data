Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\global\\pgaming\\npc\\taphoa\\alltaphoa.lua")

function main(sel)
if TatNPCTapHoaAllThanh == 1 and ScriptMuaTBTapHoa ~= 1 then
	Talk(1,"","Tính năng này hiện tại đang tạm đóng!")
	return 1
elseif TatNPCTapHoaAllThanh == 1 and ScriptMuaTBTapHoa == 1 then
	local tbOpt = {
		{"Giao Dịch",scripttaphoaall},
		{"Kết Thúc Đối Thoại",No},
	}
	CreateNewSayEx("<color=green>Ngươi muốn mua gì?<color>", tbOpt)
else
	Uworld38 = GetByte(GetTask(38),2)
	if (GetFaction() == "shaolin") or (Uworld38 == 127) then
		Say("Người xuất gia không thể xa hoa, các loại áo mũ này đều do các sư huynh đệ tự làm lấy.", 2, "Giao dịch/yes", "Không giao dịch/no")
	else
		Talk(1,"","Chưởng môn có lệnh, trang bị của bổn phái chỉ bán cho đồng môn")
	end
end
end;

function yes()
Sale(70)
end;

function no()
end;
