--中原南区 襄阳府 码头船夫2对话
--suyu
--200306015

CurWharf = 4;
Include("\\script\\global\\station.lua")
---------------------------------------------------------------
function main(sel)

	--Say("Sinh kế cả nhà ta chỉ dựa vào chiếc thuyền cá này, có khách qua sông thì chở, không có khách thì đi bắt cá! Tính như vậy cũng chỉ có thể đắp đổi qua ngày!", 2, "Ngồi thuyền/WharfFun", "Không ngồi/OnCancel");

end;

---------------------------------------------------------------
function  OnCancel()

	Say("Chiếc thuyền này nuôi cả nhà ta, sao có thể đưa ngươi qua sông miễn phí được!",0)

end;

---------------------------------------------------------------