Include("\\script\\battles\\battleinfo.lua")
Include("\\script\\global\\pgaming\\configserver\\configall.lua")
Include("\\script\\global\\pgaming\\npc\\hieuthuoc\\allhieuthuoc.lua")
--军需官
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
--Say("Hậu doanh do ta phụ trách! Ngươi có cần giúp đỡ gì không?",3,"Mua dược phẩm/salemedicine","Tìm hiểu quy tắc Tống Kim đại chiến/help_sjbattle","Không cần đâu! Cảm ơn!/cancel")
	Say("Hậu doanh do ta phụ trách! Ngươi có cần giúp đỡ gì không?",3,"Mua Ngũ Hoa Ngọc Lộ Hoàn Nhanh Full Rương/nguhoangoclohoannhanh","Mua dược phẩm/salemedicine","Không cần đâu! Cảm ơn!/cancel")
	-- Talk(1, "", "Hiện tại ta đang được bảo trì, các hạ hãy quay lại sau!")
end
end

function salemedicine(sel)
Sale(99, 1)
end