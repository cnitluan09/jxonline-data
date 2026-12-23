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
	Say("Ha ha! Thấy nhiều cao thủ tụ tập ở đây thật khiến người cảm động! Không giấu gì ngươi dược phẩm ở tiệm ta là rẻ nhất, muốn mua thứ gì?", 2, "Ta chỉ đến xem!/want2sale", "Không mua đâu/OnCancel")
end
end

function OnCancel()
end

function want2sale()
	Sale(53)
end