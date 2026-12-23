--两湖区 桃花源 铁匠对话
Include("\\script\\global\\紫色及黄金装备铸造.lua")

function main(sel)

Say("Xưa nay anh hùng phối mỹ tửu, danh kiếm phối hiệp sĩ, một cành liễu cũng có thể đả thương được người, nhưng người học võ ai lại không thích có một thanh bảo kiếm sắc bén chứ? Nếu muốn chế tạo trang bị Huyền Tinh hoặc trang bị Hoàng Kim thì có thể đến tìm ta giá cả phải chăng thôi!", 3, "Giao dịch/yes", "chế tạo/onFoundry", "Nhân tiện ghé qua thôi/no");

end;


function yes()
Sale(40);  			--弹出交易框
end;


function no()
end;







