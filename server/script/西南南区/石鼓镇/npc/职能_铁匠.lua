-- 石鼓镇 职能 铁匠
-- By: Dan_Deng(2003-09-16)
Include("\\script\\global\\global_tiejiang.lua")

TIEJIANG_DIALOG = "<dec><npc>Các loại đao thương binh khí đây! Đây là nơi mua vũ khí tốt nhất ở Thạch Cổ Trấn!"

function main(sel)
	tiejiang_village();
end;

function yes()
Sale(25);  				--临时定为25
end;
