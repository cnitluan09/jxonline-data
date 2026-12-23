Include("\\script\\battles\\battleinfo.lua")
--军需官
function main(sel)
Say("Hậu doanh do ta phụ trách! Ngươi có cần giúp đỡ gì không?",3,"Mua dược phẩm/salemedicine","Tìm hiểu quy tắc Tống Kim đại chiến/help_sjbattle","Không cần đâu! Cảm ơn!/cancel")
end;

function salemedicine(sel)
Sale(99, 1)
end