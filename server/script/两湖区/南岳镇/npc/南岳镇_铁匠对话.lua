--两湖区 南岳镇 铁匠对话

Include("\\script\\global\\紫色及黄金装备铸造.lua")
function main(sel)

Say("Người trong giang hồ sao không có cây kiếm bên mình được? ở đây chúng ta có đủ các loại binh khí tốt nhất, anh từ từ chọn. Còn muốn chế tạo trang bị Huyền Tinh hoặc trang bị Hoàng Kim thì cứ đến đây tìm ta nhất định giá cả phải chăng!", 3, "Giao dịch/yes", "chế tạo/onFoundry", "Nhân tiện ghé qua thôi/no");

end;


function yes()
Sale(34);  			--弹出交易框
end;


function no()
end;







