-- 大理　职能 杂货店老板
-- By: Dan_Deng(2003-09-16)
Include("\\script\\global\\global_zahuodian.lua");

function main(sel)
	local Buttons = store_sel_extend();
	Say("Đồ ở chỗ ta vừa rẻ lại dễ bán, hôm qua vừa mua hàng mới về, vui quá! ", getn(Buttons), Buttons)
end;

function yes()
	Sale(17)
end;

function BuyChristmasCard()
	Sale(97);
end

function no()
end;
