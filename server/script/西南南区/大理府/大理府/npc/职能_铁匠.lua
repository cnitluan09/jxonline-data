-- 大理 职能 铁匠
-- By: Dan_Deng(2003-09-16)

Include("\\script\\global\\global_tiejiang.lua")

TIEJIANG_DIALOG = "<dec><npc>Tiệm thợ rèn của ta do nhờ học võ chế tạo vũ khí lập nên, đao kiếm côn thương kích, mười tám loại binh khí đủ cả, đại hiệp muốn mua loại nào?"

function main(sel)
	tiejiang_city(TIEJIANG_DIALOG);
end;

function yes()
	Sale(16);  				--临时定为25
end;

